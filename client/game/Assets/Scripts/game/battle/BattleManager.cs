using UnityEngine;

public partial class BattleManager
{
    // 单位唯一标识
    public static int battleSerialId = 100000;
    
    // 英雄单位
    public BattleHeroUnitManager heroUnitManager;
    
    // 怪物单位
    public BattleMonsterUnitManager monsterUnitManager;
    
    // 怪物生成
    public BattleMonsterSpawnManager monsterSpawnManager;
    
    // 战斗数据
    public BattleDataManager battleDataManager;

    // 发射物
    public BattleEmiterItemManager emiterItemManager;
    
    // 战斗是否开始
    public bool isBattleStart;

    // 战斗状态
    public int battleState = BattleState.battleing;

    // 是否显示日志
    public bool isShowLog = true;
    
    public static BattleManager _instance = new BattleManager();
    public static BattleManager instance => _instance;
    
    public BattleManager()
    {
        heroUnitManager = new BattleHeroUnitManager();
        monsterUnitManager = new BattleMonsterUnitManager();
        battleDataManager = new BattleDataManager();
        monsterSpawnManager = new BattleMonsterSpawnManager();
        emiterItemManager = new BattleEmiterItemManager();
    }

    /// <summary>
    /// update
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        if (battleState == BattleState.battleing)
        {
            heroUnitManager?.onUpdate(delay);
            monsterUnitManager?.onUpdate(delay);
            battleDataManager?.onUpdate(delay);    
            monsterSpawnManager?.onUpdate(delay);
            emiterItemManager?.onUpdate(delay);
        }

        heroUnitManager?.setAllUnitIsBattleing(true);
        monsterUnitManager?.setAllUnitIsBattleing(true);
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
        return battleDataManager.getStartPosParam(startIndex);
    }
    
    /// <summary>
    /// 获取下一个位置点
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public PathPosParam getNextPosParam(PathPosParam param)
    {
        return battleDataManager.getNextPosParam(param);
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
        // 发射物
        emiterItemManager.emitDestroy();
        // 销毁对象池对象
        BattleObjectPool.instance.destroy();
    }
}