using UnityEngine;

public class BattleManager : MonoBehaviour
{
    // 单位唯一标识
    public static int unitSerialId = 100000;

    // 英雄单位
    [HideInInspector]
    public BattleHeroUnitManager heroUnitManager;
    
    // 怪物单位
    [HideInInspector]
    public BattleMonsterUnitManager monsterUnitManager;
    
    // 怪物生成
    [HideInInspector]
    public BattleMonsterSpawnManager monsterSpawnManager;
    
    // 地图路径
    public MapPathPos mapPathPos;

    // 战斗是否开始
    public bool isBattleStart;
    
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
    }

    public void Start()
    {
        
    }

    public void Update()
    {
        update(Time.deltaTime);

        monsterUnitManager.setAllUnitIsBattleing(isBattleStart);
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
    public int getAndIncrUnitSerialId()
    {
        return ++unitSerialId;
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