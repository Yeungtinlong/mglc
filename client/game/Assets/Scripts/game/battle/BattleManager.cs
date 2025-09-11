using ShineEngine;
using UnityEngine;

public partial class BattleManager : MonoBehaviour
{
    // 单位唯一标识
    public static int battleSerialId = 100000;

    // 基座
    public PedestalManager pedestalManager;
    
    // 英雄单位
    [HideInInspector]
    public BattleHeroUnitManager heroUnitManager;
    
    // 怪物单位
    [HideInInspector]
    public BattleMonsterUnitManager monsterUnitManager;
    
    // 怪物生成
    [HideInInspector]
    public BattleMonsterSpawnManager monsterSpawnManager;
    
    // 战斗数据
    [HideInInspector]
    public BattleDataManager battleDataManager;
    
    // 地图路径
    public MapPathPos mapPathPos;

    // 战斗是否开始
    public bool isBattleStart;

    // 子弹预制体(测试使用)
    public GameObject bulletPrefab;

    // 战斗状态
    [HideInInspector]
    public int battleState = BattleState.none;
    
    [Header("炮台")]
    [Tooltip("炮台--基座")]
    public GameObject pedestalPrefab;
    [Tooltip("炮台--枪")]
    public GameObject turretGunPrefab;
    
    [Header("伤害瓢字")]
    // 伤害瓢字预制体
    [Tooltip("伤害瓢字预制体")]
    public GameObject popupTextPrefab;
    
    // 是否调试模式
    [Header("调试")]
    // 是否显示日志
    public bool isShowLog = true;
    // 是否只有战斗
    public bool isBattleOnly = true;
    // 怪物预制体
    [Tooltip("怪物预制体")]
    public GameObject[] monsterPrefab;
    
    public static BattleManager instance
    {
        get;
        private set;
    }

    public void Awake()
    {
        instance = this;

        heroUnitManager = new BattleHeroUnitManager();
        monsterUnitManager = new BattleMonsterUnitManager();
        battleDataManager = new BattleDataManager();
        monsterSpawnManager = new BattleMonsterSpawnManager();
        
        initBattleUI();
        initBattleSceneEventAction();
        battleState = BattleState.battleing;

        isBattleOnly = GameC.data == null;
        
        if (isBattleOnly)
        {
            AssemblyControl.init();
            ThreadControl.init();
            AssetControl.init();
            GameC.factory = new GGameFactoryControl();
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
    }

    public void Start()
    {
        
    }

    public void Update()
    {
        checkMouseClick();
        
        update(Time.deltaTime);

        monsterUnitManager?.setAllUnitIsBattleing(isBattleStart);
        heroUnitManager?.setAllUnitIsBattleing(isBattleStart);
    }

    /// <summary>
    /// update
    /// </summary>
    /// <param name="delay"></param>
    public void update(float delay)
    {
        if (battleState == BattleState.battleing)
        {
            heroUnitManager?.onUpdate(delay);
            monsterUnitManager?.onUpdate(delay);
            battleDataManager?.onUpdate(delay);    
            monsterSpawnManager?.onUpdate(delay);
        }
    }

    /// <summary>
    /// 获取角色唯一标识
    /// </summary>
    /// <returns></returns>
    public int getAndIncrSerialId()
    {
        return ++battleSerialId;
    }
    
    /// <summary>
    /// 获取起始位置点
    /// </summary>
    /// <param name="startIndex"></param>
    /// <returns></returns>
    public PathPosParam getStartPosParam(int startIndex)
    {
        return mapPathPos.getStartPosParam(startIndex);
    }
    
    /// <summary>
    /// 获取下一个位置点
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public PathPosParam getNextPosParam(PathPosParam param)
    {
        return mapPathPos.getNextPosParam(param);
    }

    /// <summary>
    /// 设置战斗暂停
    /// </summary>
    public void setBattlePause()
    {
        heroUnitManager.setAllUnitIsBattleing(false);
    }

    public void setBattleStart()
    {
        heroUnitManager.setAllUnitIsBattleing(true);
    }

    /// <summary>
    /// 退出战斗
    /// </summary>
    public void exitBattle()
    {
        // 英雄单位
        heroUnitManager.clear();
        // 怪物单位
        monsterUnitManager.clear();
        // 销毁战斗数据
        battleDataManager.destroy();
        // 销毁对象池对象
        BattleObjectPool.instance.destroy();
    }
}

class BattleState
{
    // 
    public const int none = 0;
    
    // 战斗中
    public const int battleing = 1;
    
    // 暂停
    public const int pause = 2;
}