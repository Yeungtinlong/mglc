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
        
        // initBattleEvent();
    }

    public void Start()
    {
        
    }

    public void Update()
    {
        checkMouseClick();
        
        update(Time.deltaTime);

        monsterUnitManager.setAllUnitIsBattleing(isBattleStart);
        heroUnitManager.setAllUnitIsBattleing(isBattleStart);
    }

    /// <summary>
    /// update
    /// </summary>
    /// <param name="delay"></param>
    public void update(float delay)
    {
        heroUnitManager.onUpdate(delay);
        monsterUnitManager.onUpdate(delay);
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
}