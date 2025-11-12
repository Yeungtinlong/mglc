using ShineEngine;
using UnityEngine;

public partial class BattleManager
{
    public SMap<int, BattleEffectData> effectMap = new SMap<int, BattleEffectData>();

    public SList<int> effectSerialIdList = new();
    
    /// <summary>
    /// 特效帧检查
    /// </summary>
    /// <param name="delay"></param>
    public void effectUpdate(float delay)
    {
        effectSerialIdList.clear();
        
        var time = Time.time;
        foreach (var itemEffect in effectMap)
        {
            if (time >= itemEffect.expireTime)
            {
                effectSerialIdList.add(itemEffect.serialId);
            }
        }

        foreach (var effectId in effectSerialIdList)
        {
            effectMap.remove(effectId);
            destoryEffect(effectId);
        }
    }

    /// <summary>
    /// 添加特效
    /// </summary>
    /// <param name="effectId"></param>
    public void addEffect(int effectId)
    {
        effectMap[effectId] = new BattleEffectData()
        {
            serialId = effectId,
            expireTime = Time.time + BattleEffectData.effectMaxTime
        };
    }
    
    /// <summary>
    /// 把特效状态更新为可销毁
    /// </summary>
    /// <param name="effectId"></param>
    public void updateEffectToDestory(int effectId)
    {
        if (effectMap.tryGetValue(effectId, out var itemEffect))
        {
            itemEffect.expireTime = 0;
        }
    }
    
    /// <summary>
    /// 销毁特效
    /// </summary>
    /// <param name="effectId"></param>
    public void destoryEffect(int effectId)
    {
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.destroyBulletEffect,
            bulletEffectSerialId = effectId,
        });
    }

    /// <summary>
    /// 战斗退出时销毁特效
    /// </summary>
    public void effectDestoryBattle()
    {
        foreach (var itemEffect in effectMap)
        {
            destoryEffect(itemEffect.serialId);
        }
        
        effectMap.clear();
        effectSerialIdList.clear();
    }
}

