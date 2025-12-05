using ShineEngine;

/// <summary>
/// UI2战斗逻辑的交互
/// </summary>
public partial class BattleManager
{
    /// <summary>
    /// 处理UI2战斗
    /// </summary>
    /// <param name="param"></param>
    public void handleUI2Battle(UI2BattleParam param)
    {
        if (param.type == UI2BattleType.alterHelperState)
        {
            handleHelperState(param);
        }
        else if (param.type == UI2BattleType.selectCardUse)
        {
        }
        else if (param.type == UI2BattleType.updateTurretCardAdd)
        {
            handleUpdateTurretCardAdd(param);
        }
        else if (param.type == UI2BattleType.bxgTuAniOver)
        {
            handleBxgTuAniOver(param);
        }
    }
    
    /// <summary>
    /// 切换状态机状态
    /// </summary>
    /// <param name="param"></param>
    public void handleHelperState(UI2BattleParam param)
    {
        if (battleHandle == null || battleHandle.stateHelper == null)
        {
            return;
        }

        if (param.isRelive)
        {
            handleRelive();
        }
        
        battleHandle.stateHelper.alterState(param.helperState);
    }
    
    /// <summary>
    /// 复活逻辑
    /// </summary>
    public void handleRelive()
    {
        // 1. 先杀怪
        var monsterAliveNum = 0;
        foreach (var kv in getAllMonsterUnit())
        {
            if (kv.Value.isMonsterCanSelect() && !kv.Value.monsterData.isBoss)
            {
                monsterAliveNum += 1;
            }
        }

        var killMonsterNum = (int)(monsterAliveNum * GConstant.ResurrectKill / 100F);
        if (killMonsterNum <= 0)
        {
            return;
        }

        var unitList = new SList<BaseUnit>();
        foreach (var kv in getAllMonsterUnit())
        {
            var unit = kv.Value;
            if (unit.isMonsterCanSelect() && !unit.monsterData.isBoss)
            {
                damageManager.handleReliveKillMonster(unit);
                
                // 命中特效
                var bulletId = 100;
                var bulletConfig = GBattleBulletConfig.getG(bulletId);
                if (bulletConfig.effectid2 > 0)
                {
                    DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                    {
                        type = Battle2SceneType.bulletHitEffect,
                        bulletId = bulletId,
                        pos = unit.posVec,
                        serialId = unit.unitSerialId,
                    });
                }
                
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.beAtk,
                    serialId = unit.unitSerialId,
                    curHp = 0,
                    val = unit.hp,
                    isDie = true,
                    soulNum = 0,
                    isEat = false,
                });
                killMonsterNum -= 1;
                
                unitList.add(unit);
            }

            if (killMonsterNum <= 0)
            {
                break;
            }
        }
        
        // 2. 暂停刷怪
        DYBattleData.shareData().reliveTime = GConstant.ResurrectTime;
        DYBattleData.shareData().reliveCount += 1;

        // 延迟更新经验
        TimeDriver.instance.setTimeOut(() =>
        {
            foreach (var unit in unitList)
            {
                // 刷新经验
                BattleDataUtil.updateBattleExpData(unit.exp);
            }
            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
            {
                type = Battle2SceneType.refreshExp,
            });
        }, 1000);
    }
    
    /// <summary>
    /// 处理炮台加成
    /// </summary>
    /// <param name="param"></param>
    public void handleUpdateTurretCardAdd(UI2BattleParam param)
    {
        BattleUnitUtils.cardAddUse(new CardUseParam()
        {
            cardId = param.cardId,
            isUseBs1 = true,
            isUseBs2 = true,
        });
    }

    /// <summary>
    /// 宝箱鬼吐动作完成
    /// </summary>
    /// <param name="param"></param>
    public void handleBxgTuAniOver(UI2BattleParam param)
    {
        var unit = instance.heroUnitManager.getUnitBySerialId(param.unitSerialId);
        if (unit == null)
        {
            return;
        }

        if (!unit.bxgUnitData.eatItemUpdate(0))
        {
            unit.bxgUnitData.tuAniOverTime = 0;
            unit.playIdleAni(); 
        }
    }
}