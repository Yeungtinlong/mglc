using System;
using System.Collections.Generic;
using ShineEngine;

/// <summary>
/// 战斗播放器
/// </summary>
public static class BattlePlayerHandleUtils
{
        
    public static BattlePlayerHandle battlePlayerHandle;
    
    /// <summary>
    /// 初始化事件
    /// </summary>
    public static Action<long,BattlePlayerEventData> onInitHandle;
    
    /// <summary>
    /// 伤害事件
    /// </summary>
    public static Action<long,BattlePlayerEventData> onBeHitHandle;
    
    /// <summary>
    /// 生命值变化
    /// </summary>
    public static Action<long,BattlePlayerEventData> onChangeHpHandle;
    
    /// <summary>
    /// 法力值变化
    /// </summary>
    public static Action<long,BattlePlayerEventData> onChangeMpHandle;
    
    /// <summary>
    /// 护盾值变化
    /// </summary>
    public static Action<long,BattlePlayerEventData> onChangeShieldHandle;
    
    /// <summary>
    /// 播放动画回调
    /// </summary>
    public static Action<long,BattlePlayerEventData> onPlayAnimHandle;
    
    /// <summary>
    /// 播放动效
    /// </summary>
    public static Action<long,BattlePlayerEventData> onPlayEffectHandle;
    
    /// <summary>
    /// 清除特效
    /// </summary>
    public static Action<long,BattlePlayerEventData> onClearEffectHandle;

    /// <summary>
    /// 移除buff
    /// </summary>
    public static Action<long,BattlePlayerEventData> onUpdateBuffHandle;
    
    /// <summary>
    /// 更新技能列表
    /// </summary>
    public static Action<long,BattlePlayerEventData> onUpdateSkillHandle;
    
    /// <summary>
    /// 播放音效
    /// </summary>
    public static Action<long,BattlePlayerEventData> onPlaySoundHandle;
    
    /// <summary>
    /// 更新主要属性
    /// </summary>
    public static Action<long,BattlePlayerEventData> onUpdateMainAttrHandle;
    
    /// <summary>
    /// 更新单位位置
    /// </summary>
    public static Action<long,BattlePlayerEventData> onUpdateUnitPosHandle;
    
    /// <summary>
    /// 暂停播放 [切换角色使用]
    /// </summary>
    public static Action<long,BattlePlayerEventData> onPausePlayingHandle;

    /// <summary>
    /// 更新战斗播放速度（死亡镜头）
    /// </summary>
    public static Action<long,BattlePlayerEventData> updateBattleTimeScaleHandle;

    public static IntList getBattleSkillList(long serialId)
    {
        IntList battleSkillIds = new ();
        var battleData = DYBattleData.serialData(serialId);
        int i,j;
        bool isHave;
        for (i=0; i < battleData.resultList.Count; i++)
        {
            var resultDates = battleData.resultList[i];
            for (j = 0; j < resultDates.Count; j++)
            {
                var resultData = resultDates[j];
                if (resultData.eventParams[0] != 0 
                    &&( resultData.type == EnumBattlePlayerEventType.PlayEffectHandleType
                    ||resultData.type == EnumBattlePlayerEventType.UpdateSkillHandleType))
                {
                    isHave = false;
                    battleSkillIds.forEach((skillId) =>
                    {
                        if (skillId == resultData.eventParams[0])
                        {
                            isHave = true;
                        }
                    });
                    if (!isHave)
                    {
                        battleSkillIds.add((int)resultData.eventParams[0]);
                    }
                }
            }
        }

        return battleSkillIds;
    }

}