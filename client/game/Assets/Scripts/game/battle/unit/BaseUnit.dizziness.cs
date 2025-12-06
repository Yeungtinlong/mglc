using ShineEngine;
using UnityEngine;

public partial class BaseUnit : IPoolObject
{
    /// <summary>
    /// 眩晕帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void dizzinessUpdate(float delay)
    {
        if (monsterData != null)
        {
            if (monsterData.dizzinessTime > 0)
            {
                monsterData.dizzinessTime -= delay;
                if (monsterData.dizzinessTime <= 0)
                {
                    monsterData.dizzinessTime = 0;
                    // 隐藏眩晕特效
                    hideBuffEffect(monsterData.dizzinessEffectSerialId);
                    monsterData.dizzinessEffectSerialId = 0;
                }
            }
        }    
    }

    /// <summary>
    /// 设置眩晕时间
    /// </summary>
    /// <param name="dizzinessTime"></param>
    public void setDizzinessTime(float dizzinessTime)
    {
        if (monsterData != null)
        {
            monsterData.dizzinessTime = dizzinessTime;
            if (monsterData.dizzinessEffectSerialId == 0)
            {
                monsterData.dizzinessEffectSerialId = BattleManager.instance.getAndIncrSerialId();
                // 显示眩晕特效
                showBuffEffect(EffectIdType.effectId1405001, monsterData.dizzinessEffectSerialId);
            }
        }
    }

    /// <summary>
    /// 是否眩晕
    /// </summary>
    /// <returns></returns>
    public bool isDizziness()
    {
        return monsterData != null && monsterData.dizzinessTime > 0;
    }
    
    /// <summary>
    /// 显示buff
    /// </summary>
    /// <param name="effectId"></param>
    /// <param name="effectSerialId"></param>
    public void showBuffEffect(int effectId, int effectSerialId)
    {
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.showBuff,
            unitSerialId = unitSerialId,
            id = effectId,
            serialId = effectSerialId,
        });
    }

    /// <summary>
    /// 隐藏buff
    /// </summary>
    /// <param name="effectSerialId"></param>
    public void hideBuffEffect(int effectSerialId)
    {
        if (effectSerialId == 0)
        {
            return;
        }
        
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.hideBuff,
            serialId = effectSerialId,
        });
    }

    /// <summary>
    /// 隐藏笔仙(思密达修士)灼烧buff
    /// </summary>
    public void hideBxFireBuff()
    {
        if (monsterData.bxFireBuffEffectSerialId > 0)
        {
            hideBuffEffect(monsterData.bxFireBuffEffectSerialId);
            monsterData.bxFireBuffEffectSerialId = 0;
        }

        if (monsterData.bxDamageEmiter != null)
        {
            BattleManager.instance.damageEmiterManager.backToPool(monsterData.bxDamageEmiter);
            monsterData.bxDamageEmiter = null;
        }
    }
}