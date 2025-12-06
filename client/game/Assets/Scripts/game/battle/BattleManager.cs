using System.Collections.Generic;
using ShineEngine;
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

    // 站台
    public BattlePlatformManager platformManager;

    // 站台
    public BattleTrainStationManager stationManager;
    
    // 伤害
    public BattleDamageManager damageManager;
    
    // 惊吓气泡
    public BattleMonsterRageTextManager  rageTextManager;

    // 伤害发射器
    public DamageEmiterManager damageEmiterManager;
    
    // 战斗处理
    public BattleHandle battleHandle;

    // 战斗单位
    public BaseUnitPoolMgr unitPoolMgr;
    
    // 是否显示日志
    public bool isShowLog = true;
    
    public static BattleManager _instance = new BattleManager();
    public static BattleManager instance => _instance;

    public float screenLeft;
    public float screenRight;
    public float screenTop;
    public float screenBottom;
    public BattleManager()
    {
        heroUnitManager = new BattleHeroUnitManager();
        monsterUnitManager = new BattleMonsterUnitManager();
        battleDataManager = new BattleDataManager();
        monsterSpawnManager = new BattleMonsterSpawnManager();
        emiterItemManager = new BattleEmiterItemManager();
        platformManager = new BattlePlatformManager();
        stationManager = new BattleTrainStationManager();
        damageManager = new BattleDamageManager();
        rageTextManager = new BattleMonsterRageTextManager();
        unitPoolMgr = new BaseUnitPoolMgr();
        damageEmiterManager = new DamageEmiterManager();
        
        // 接受UI事件
        DYBattleData.shareData().ui2BattleAction = handleUI2Battle;
        
        TimeDriver.instance.setInterval(onUpdate, 16);

        initScreenData();
    }

    /// <summary>
    /// 初始化
    /// </summary>
    public void init()
    {
    }

    /// <summary>
    /// 初始化屏幕数据
    /// </summary>
    public void initScreenData()
    {
        screenLeft = Camera.main.ScreenToWorldPoint(Vector3.zero).x;
        screenRight = Camera.main.ScreenToWorldPoint(new Vector3(Screen.width, 0, 0)).x;
        screenTop = Camera.main.ScreenToWorldPoint(new Vector3(0, Screen.height, 0)).y;
        screenBottom = Camera.main.ScreenToWorldPoint(Vector3.zero).y;
    }
    
    /// <summary>
    /// update
    /// </summary>
    /// <param name="dt"></param>
    public void onUpdate(int dt)
    {
        var delay = dt / 1000f;

        if (battleHandle != null)
        {
            battleHandle.stateHelper.update(dt);
        }
        
        if (battleHandle != null && battleHandle.stateHelper != null)
        {
            if (dt >= 3000) return;

            if (isBattle())
            {
                heroUnitManager?.onUpdate(delay);
                monsterUnitManager?.onUpdate(delay);
                battleDataManager?.onUpdate(delay);    
                monsterSpawnManager?.onUpdate(delay);
                emiterItemManager?.onUpdate(delay);
                platformManager?.onUpdate(delay);
                stationManager?.onUpdate(delay);
                damageManager?.onUpdate(delay);
                rageTextManager?.onUpdate(delay);
                // 特效
                effectUpdate(delay);    
            }
            else if (isStartStationView())
            {
                rageTextManager?.onUpdate(delay);
            }
            else if (isMain())
            {
                rageTextManager?.onUpdate(delay);
            }
        }
    }

    public bool isBattle()
    {
        return battleHandle.stateHelper.isBattleing();    
    }

    public bool isStartStationView()
    {
        return battleHandle.stateHelper.isStartStationView();
    }

    /// <summary>
    /// 是否主界面
    /// </summary>
    /// <returns></returns>
    public bool isMain()
    {
        return battleHandle.stateHelper.isMain();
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
    /// <param name="pathNum"></param>
    /// <param name="prePosIndex"></param>
    /// <returns></returns>
    public PathPosParam getStartPosParam(int pathNum, int prePosIndex = -1)
    {
        return battleDataManager.getStartPosParam(pathNum, prePosIndex);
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
    /// 所有怪单位
    /// </summary>
    /// <returns></returns>
    public Dictionary<int, BaseUnit> getAllMonsterUnit()
    {
        return monsterUnitManager.unitMap;
    }
    
    /// <summary>
    /// 获取怪单位
    /// </summary>
    /// <param name="serialId"></param>
    /// <returns></returns>
    public BaseUnit getMonsterUnitBySerialId(int serialId)
    {
        return monsterUnitManager.getUnitBySerialId(serialId);
    }

    /// <summary>
    /// 获取怪物数量
    /// </summary>
    /// <returns></returns>
    public int getMonsterCount()
    {
        int count = 0;
        foreach (var kv in getAllMonsterUnit())
        {
            if (kv.Value.isMonsterCanSelect())
            {
                count += 1;
            }
        }
        return count;
    }
    
    /// <summary>
    /// 销毁战斗
    /// </summary>
    public void destoryBattle()
    {
        if (battleHandle != null)
        {
            battleHandle.dispose();
            battleHandle = null;
        }
        effectDestoryBattle();
        
        // 英雄单位
        heroUnitManager.clear();
        // 怪物单位
        monsterUnitManager.clear();
        // 销毁战斗数据
        battleDataManager.destroy();
        // 发射物
        emiterItemManager.emitDestroy();
        // 生成怪物
        monsterSpawnManager.destroyBattle();
    }
}