using System;
using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 战斗UI管理器
/// </summary>
public partial class BattleUIManager : MonoBehaviour
{
    // 基座
    public PedestalUIManager pedestalUIManager;
    
    // 对象数据(怪, 子弹等)
    [HideInInspector]
    public Dictionary<int, GameObject> objDict = new Dictionary<int, GameObject>();
    
    [Header("伤害瓢字")]
    // 伤害瓢字预制体
    [Tooltip("伤害瓢字预制体")]
    public GameObject popupTextPrefab;
    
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
    
    // 战斗状态
    public int battleState = BattleState.none;
    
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

        battleState = BattleState.battleing;
        DYBattleData.shareData().battle2SceneAction = handleBattleEvent;
    }

    private void Update()
    {
        if (battleState == BattleState.battleing)
        {
            onUpdate(Time.deltaTime);    
        }
        
        checkMouseClick();
    }

    public void onUpdate(float delay)
    {
        BattleManager.instance.onUpdate(delay);
    }
}