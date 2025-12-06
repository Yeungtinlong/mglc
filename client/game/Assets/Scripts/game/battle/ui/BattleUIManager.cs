using System.Collections.Generic;
using ShineEngine;
using UnityEngine;
using UnityEngine.Serialization;
using UnityEngine.UI;

/// <summary>
/// 战斗UI管理器
/// </summary>
public partial class BattleUIManager : MonoBehaviour, IStateTargetObject
{
    // 基座
    [Tooltip("UGUI基座")]
    public UguiUIPedestal uguiUIPedestal;
    
    // 战斗UI
    [Tooltip("战斗界面")]
    public UguiUIBattle uguiUIBattle;
    
    // 炮台信息
    [Tooltip("UGUI炮台信息")]
    public UguiUITurretInfo uguiUITurretInfo;
    
    // 基座
    public PedestalUIManager pedestalUIManager;

    // 英雄
    [HideInInspector]
    public UnitUIManager unitUIManager;

    [Header("基座加成图片")] 
    public Image speedImg;
    public Image rangeImg;
    public Image atkImg;

    [Header("英雄大招立绘")]
    public HeroDzLhUI heroDzLhUI;
    
    [Header("预制体")]
    // 伤害瓢字预制体
    [Tooltip("伤害瓢字预制体")]
    public GameObject popupTextPrefab;
    // 血条预制体
    [Tooltip("血条预制体")]
    public GameObject hpBarPrefab;
    
    // 调试
    [Header("调试")]
    // 怪物预制体
    [Tooltip("怪物预制体")]
    public GameObject[] monsterPrefab;
    [Tooltip("炮台--基座")]
    public GameObject pedestalPrefab;
    [Tooltip("炮台--枪")]
    public GameObject turretGunPrefab;
    [Tooltip("炮台--双管机枪")]
    public GameObject turretGunPrefab2;
    // 子弹预制体(测试使用)
    public GameObject bulletPrefab;
    public GameObject posCirclePrefab;
    
    // 数据部分
    // 对象数据(怪, 子弹等)
    [HideInInspector]
    public Dictionary<int, GameObject> objDict = new Dictionary<int, GameObject>();

    [HideInInspector]
    public Dictionary<int, GameObject> monsterDict = new Dictionary<int, GameObject>();
    
    // 特效对象
    public Dictionary<int, GameObject> effectObjDict = new ();
    
    // buff
    public Dictionary<int, GameObject> buffObjDict = new ();
    
    // 状态机
    private SceneBattleStateHelper _stateHelper;
    public SceneBattleStateHelper stateHelper => _stateHelper;

    // 关卡对象
    public GameObject levelObj;

    // 背景移动组件
    [HideInInspector]
    public BgMoveUI bgMoveUIComp;

    // 火车
    [HideInInspector]
    public TrainUIManager trainUIManager;

    // 火车移动时相机视口大小调整
    [HideInInspector] 
    public CameraMoveUI cameraMoveUI;
    
    public static BattleUIManager instance
    {
        get;
        private set;
    }

    private void Awake()
    {
        instance = this;
        
        if (GameC.data == null)
        {
            AssemblyControl.init();
            ThreadControl.init();
            AssetControl.init();
            GameC.factory = new GGameFactoryControl();
            GameC.data = GameC.factory.createDataControl();
            GameC.data.init();
            GameC.config = GameC.factory.createConfigControl();
            GameC.config.preInit();
            GameC.config.load(() =>
            {
                Ctrl.log("[GameMainControl] stepLoadConfig... finish");
                AttributePackageTools.initConfig();
            }, () =>
            {
                Ctrl.errorLog("加载配置出错");
                Ctrl.log("[GameMainControl] stepLoadConfig... finish");
            });
        }

        TimeDriver.instance.setInterval(onUpdate, 16);
        
        DYBattleData.shareData().battle2SceneAction = handleBattleEvent;
        DYBattleData.shareData().ui2SceneAction = handleUIEvent;
        
        DYBattleData.shareData().updateBattleStateAction = onUpdateBattleState;
    }

    public bool isVield()
    {
        return true;
    }

    public void onUpdate(int delay)
    {
        var tmpDelay = delay / 1000F;

        if (_stateHelper == null)
        {
            return;
        }
        
        _stateHelper.update(delay);

        bullet2401Update(tmpDelay);
        
        checkMouseClick();
    }

    /// <summary>
    /// 销毁战斗
    /// </summary>
    public void destroyBattle()
    {
        // 状态机
        if (_stateHelper != null)
        {
            _stateHelper.dispose();
        }
        _stateHelper = null;
        
        // 销毁对象池对象
        BattleObjectPool.instance.destroy();
        
        // 对象数据
        if (objDict != null)
        {
            foreach (var kv in objDict)
            {
                if (kv.Value)
                {
                    Object.Destroy(kv.Value);
                }
            }

            objDict.Clear();
        }
        
        // 怪物
        destoryMonster();
        
        effectObjDict.Clear();
        
        buffObjDict.Clear();
        
        destory2401Bullet();
        
        // 关卡对象
        if (levelObj != null)
        {
            Object.Destroy(levelObj);
        }
        levelObj = null;

        // 资源数据
        assetDestroyBattle();
            
        // 对象池资源
        poolDestroyBattle();
            
        // 预制体
        prefabDestroyBattle();
        
        // 炮台
        if (pedestalUIManager != null)
        {
            pedestalUIManager.destroyBattle();    
        }

        // 相机移动
        if (cameraMoveUI != null)
        {
            cameraMoveUI.destoryBattle();
        }
        
        // 动态数据
        DYBattleData.shareData().destroyBattle();

        // 销毁战斗
        uguiUIPedestal.destoryBattle();
        uguiUIBattle.destoryBattle();
        
        trainUIManager.destoryBattle();
        
        unitUIManager.destoryBattle();
    }

    public void destoryMonster()
    {
        if (monsterDict != null)
        {
            foreach (var kv in monsterDict)
            {
                if (kv.Value)
                {
                    Object.Destroy(kv.Value);
                }
            }

            monsterDict.Clear();
        }
    }

    /// <summary>
    /// 设置怪物缩放比例
    /// </summary>
    public void setBattleMonsterScaleRate()
    {
        foreach (var kv in monsterDict)
        {
            var monsterComp = kv.Value.GetComponent<Monster>();
            var unit = BattleManager.instance.monsterUnitManager.getUnitBySerialId(monsterComp.unitSerialId);
            if (unit != null)
            {
                var monsterConfig = GMonsterConfig.getG(monsterComp.unitId);
                kv.Value.transform.localScale = new Vector3(monsterConfig.scale, monsterConfig.scale, monsterConfig.scale);
            }
        }
    }
}