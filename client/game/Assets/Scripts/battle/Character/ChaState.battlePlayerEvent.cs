using System;
using DesingerTables;
using System.Collections.Generic;
using System.Linq;
using ShineEngine;

#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif


///<summary>
///角色的“状态”，用来管理当前应该怎么移动、应该怎么旋转、应该怎么播放动画的。
///是一个角色的总的“调控中心”。
///</summary>
public partial class ChaState
{
    /// <summary>
    /// 初始化事件
    /// </summary>
    public void onInitHandleTypeEvent()
    {
        // init事件
        BattlePlayerEventData data = createEvevtData(EnumBattlePlayerEventType.InitHandleType);
        bool isHero = npcType == NPCType.hero;
        data.eventParams = new []
        {
            property.id,
            npcType,
            property.resourece.hp,
            dynamicData._prop.resourece.maxHp,
            pkg[GAttributeType.Mp],
            property.resourece.mp,
            configType,
            petId,
            petQuality,
            haloId,
            haloLevelConfigId,
            property.magicHeroId,
            isHero ? Convert.ToInt32((pkg[mainAttrs[0]] * 100).ToString("0")) : 0,
            isHero ? Convert.ToInt32((pkg[mainAttrs[1]] * 100).ToString("0")) : 0,
            isHero ? Convert.ToInt32((pkg[mainAttrs[2]] * 100).ToString("0")) : 0,
            isHero ? Convert.ToInt32((pkg[mainAttrs[3]] * 100).ToString("0")) : 0,
            isHero ? Convert.ToInt32((pkg[mainAttrs[4]] * 100).ToString("0")) : 0,
            isHero ? Convert.ToInt32((pkg[mainAttrs[5]] * 100).ToString("0")) : 0,
            isHero ? Convert.ToInt32((pkg[mainAttrs[6]] * 100).ToString("0")) : 0,
            isHero ? Convert.ToInt32((pkg[mainAttrs[7]] * 100).ToString("0")) : 0,
            wingId,
            pos.x,
            pos.y,
        };
        if (battlePlayerEventDatas == null)
        {
            Ctrl.errorLog("battlePlayerEventDatas 为空");
        }
        else
        {
            battlePlayerEventDatas.Add(data);
        }
    }
    
    /// <summary>
    /// 更新主要属性战斗播放事件
    /// </summary>
    public void onMainAttrBattlePlayerEvent()
    {
        //战斗播放器事件
        BattlePlayerEventData data = createEvevtData(EnumBattlePlayerEventType.UpdateMainAttrHandleType);
        data.eventParams = new double[8];
        for (int i = 0; i < mainAttrs.Length; i++)
        {
            data.eventParams[i] = Convert.ToInt32((pkg[mainAttrs[i]] * 100).ToString("0")); 
        }
        if (battlePlayerEventDatas == null)
        {
            Ctrl.errorLog("battlePlayerEventDatas 为空");
        }
        else
        {
            battlePlayerEventDatas.Add(data);
        }
    }

    /// <summary>
    /// 护盾更新事件
    /// </summary>
    /// <param name="shield"></param>
    public void onChangeShieldHandleTypeEvent(double shield)
    {
        BattlePlayerEventData data = createEvevtData(EnumBattlePlayerEventType.ChangeShieldHandleType);
        data.timePoint = (int)(timePiece * 1000);
        data.eventParams = new double[]
        {
            dynamicData._prop.resourece.shield, shield, dynamicData._prop.resourece.maxShield
        };
        if (battlePlayerEventDatas == null)
        {
            Ctrl.errorLog("battlePlayerEventDatas 为空");
        }
        else
        {
            battlePlayerEventDatas.Add(data);
        }
    }

    /// <summary>
    /// 动画播放事件
    /// </summary>
    /// <param name="aniIndex"></param>
    public void onPlayAnimHandleTypeEvent(int aniIndex,int type = 0)
    {
        BattlePlayerEventData data = createEvevtData(EnumBattlePlayerEventType.PlayAnimHandleType);
        data.eventParams = new double[]
        {
            aniIndex,type
        };
        if (battlePlayerEventDatas == null)
        {
            Ctrl.errorLog("battlePlayerEventDatas 为空");
        }
        else
        {
            battlePlayerEventDatas.Add(data);
        }
    }

    /// <summary>
    /// 血量变化事件
    /// </summary>
    /// <param name="val"></param>
    public void onChangeHpHandleTypeEvent(double val)
    {
        BattlePlayerEventData data = createEvevtData(EnumBattlePlayerEventType.ChangeHpHandleType);
        data.eventParams = new double[]
        {
            dynamicData._prop.resourece.hp, val, dynamicData._prop.resourece.maxHp
        };
        if (battlePlayerEventDatas == null)
        {
            Ctrl.errorLog("battlePlayerEventDatas 为空");
        }
        else
        {
            battlePlayerEventDatas.Add(data);
        }
    }

    /// <summary>
    /// 蓝量变化事件
    /// </summary>
    /// <param name="val"></param>
    public void onChangeMpHandleTypeEvent(double val)
    {
        BattlePlayerEventData data = createEvevtData(EnumBattlePlayerEventType.ChangeMpHandleType);
        data.eventParams = new double[]
        {
            dynamicData._prop.resourece.mp, val, dynamicData._prop.resourece.maxMp
        };
        if (battlePlayerEventDatas == null)
        {
            Ctrl.errorLog("battlePlayerEventDatas 为空");
        }
        else
        {
            battlePlayerEventDatas.Add(data);
        }
    }
    
    /// <summary>
    /// 被击中事件
    /// </summary>
    public void onBeHitHandleTypeEvent(DamageState state)
    {
        BattlePlayerEventData data = createEvevtData(EnumBattlePlayerEventType.BeHitHandleType);
        data.eventParams = new double[]
        {
            state.isHeal?1:0,
            state.val,
            state.skillID,
            state.isCrit?1:0,
            state.isDodge?1:0,
            state.isParry?1:0,
            state.isShield?1:0,
            state.isMp?1:0,
            state.isCombo?1:0,
            state.isSuck?1:0,
            state.isReflect?1:0,
        };
        if (battlePlayerEventDatas == null)
        {
            Ctrl.errorLog("battlePlayerEventDatas 为空");
        }
        else
        {
            battlePlayerEventDatas.Add(data);
        }
    }
    
    /// <summary>
    /// buff变化事件
    /// </summary>
    /// <param name="buff"></param>
    /// <param name="type"></param>
    private void onAddBuffEvent(BuffObj buff ,int type)
    {
        if (buff.model.buffModelConfig.isShow == 1)
        {
            int time = -1;
            if (buff.permanent == 0)
            {
                time = (int)buff.model.duration;
            }
                
            BattlePlayerEventData data = createEvevtData(type);
            data.eventParams = new double[]
            {
                buff.model.id,
                time * 1000,
                buff.stack,
                buff.permanent,
                buff.model.buffModelConfig.isShow,
                data.timePoint - ((int)((buff.model.duration - buff.duration) *1000)),
            };
            if (battlePlayerEventDatas == null)
            {
                Ctrl.errorLog("battlePlayerEventDatas 为空");
            }
            else
            {
                battlePlayerEventDatas.Add(data);
            }
        }
    }
    
    /// <summary>
    /// 更新技能战斗播放事件
    /// </summary>
    /// <param name="skObj">技能属性</param>
    /// <param name="triggerTime">-1 表示不更i性能这个值</param>
    /// <param name="duration">-1 表示不更i性能这个值</param>
    /// <param name="updateType">0 初始化技能 1 释放技能</param>
    public void onSkillBattlePlayerEvent(SkillObj skObj,int triggerTime, int duration,int updateType = 0)
    {
        //战斗播放器事件
        BattlePlayerEventData data = createEvevtData(EnumBattlePlayerEventType.UpdateSkillHandleType);
        data.eventParams = new double[]
        {
            skObj.model.skillConfig.id,
            triggerTime,
            duration,
            skObj.model.cost.mp,
            hasteTimeScale(),
            updateType,
            bisSkillTimeScale(skObj),
        };
        if (battlePlayerEventDatas == null)
        {
            Ctrl.errorLog("battlePlayerEventDatas 为空");
        }
        else
        {
            battlePlayerEventDatas.Add(data);
        }
    }

    /// <summary>
    /// 播放声音事件
    /// </summary>
    public void onPlaySoundHandleTypeEvent(double[] eventParams)
    {
        BattlePlayerEventData data = createEvevtData(EnumBattlePlayerEventType.PlaySoundHandleType);
        data.eventParams = eventParams;
        if (battlePlayerEventDatas == null)
        {
            Ctrl.errorLog("battlePlayerEventDatas 为空");
        }
        else
        {
            battlePlayerEventDatas.Add(data);
        }
    }
    
    /// <summary>
    /// 播放特效事件
    /// </summary>
    /// <param name="effectId"></param>
    /// <param name="effectPath"></param>
    /// <param name="type">1 当前目标 2 场景</param>
    public void onPlayEffectHandleEvent(int effectId, string effectPath = "",int type = EnumBattleEffectType.target,bool loop = false,int casterNpcType = -1,int casterPosStationIndex = -1,float bulletTime = -1)
    {
        BattlePlayerEventData data = createEvevtData(EnumBattlePlayerEventType.PlayEffectHandleType);
        data.eventParams = new double[]
        {
            effectId, BattleEffectName.getEffectIndex(effectPath),type,loop?1:0,casterNpcType,casterPosStationIndex,bulletTime
        };
        if (battlePlayerEventDatas == null)
        {
            Ctrl.errorLog("battlePlayerEventDatas 为空");
        }
        else
        {
            battlePlayerEventDatas.Add(data);
        }
    }

    public void onClearEffectHandleEvent(int skillId, string effectPath,int type = EnumBattleEffectType.target)
    {
        BattlePlayerEventData data = createEvevtData(EnumBattlePlayerEventType.ClearEffectHandleType);
        data.eventParams = new double[]
        {
            skillId, BattleEffectName.getEffectIndex(effectPath),type
        };
        if (battlePlayerEventDatas == null)
        {
            Ctrl.errorLog("battlePlayerEventDatas 为空");
        }
        else
        {
            battlePlayerEventDatas.Add(data);
        }
    }
    
    public void onUpdateUnitPosHandleEvent()
    {
        BattlePlayerEventData data = createEvevtData(EnumBattlePlayerEventType.UpdateUnitPosHandleType);
        data.eventParams = new double[]
        {
            pos.x, pos.y,
        };
        if (battlePlayerEventDatas == null)
        {
            Ctrl.errorLog("battlePlayerEventDatas 为空");
        }
        else
        {
            battlePlayerEventDatas.Add(data);
        }
    }

    public BattlePlayerEventData createEvevtData(int type)
    {
        BattlePlayerEventData data = new BattlePlayerEventData();
        data.unitId = unitId;
        data.posStationIndex = posStationIndex;
        data.npcType = npcType;
        data.type = type;
        data.timePoint = (int)(timePiece * 1000);
        return data;
    }

}