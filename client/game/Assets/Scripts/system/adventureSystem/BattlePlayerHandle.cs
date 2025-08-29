using System;
using System.Collections.Generic;
using System.Linq;
using ShineEngine;
#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif

/// <summary>
/// 战斗播放器
/// </summary>
public partial class BattlePlayerHandle
{
    private long _serialId;
    
    public BattlePlayerHandle(long serialId)
    {
        _serialId = serialId;
        BattlePlayerHandleUtils.battlePlayerHandle = this;

        _battlePlayerEventActions = new Dictionary<int, Action<BattlePlayerEventData>>
        {
            { EnumBattlePlayerEventType.InitHandleType, onInitHandle },
            { EnumBattlePlayerEventType.BeHitHandleType, onBeHitHandle },
            { EnumBattlePlayerEventType.ChangeHpHandleType, onChangeHpHandle },
            { EnumBattlePlayerEventType.ChangeMpHandleType, onChangeMpHandle },
            { EnumBattlePlayerEventType.ChangeShieldHandleType, onChangeShieldHandle },
            { EnumBattlePlayerEventType.PlayAnimHandleType, onPlayAnimHandle },
            { EnumBattlePlayerEventType.PlayEffectHandleType, onPlayEffectHandle },
            { EnumBattlePlayerEventType.ClearEffectHandleType, onClearEffectHandle },
            { EnumBattlePlayerEventType.AddBuffHandleType, onAddBuffHandle },
            { EnumBattlePlayerEventType.UpdateBuffHandleType, onUpdateBuffHandle },
            { EnumBattlePlayerEventType.RemoveBuffHandleType, onRemoveBuffHandle },
            { EnumBattlePlayerEventType.UpdateSkillHandleType, onUpdateSkillHandle },
            { EnumBattlePlayerEventType.PlaySoundHandleType, onPlaySoundHandle },
            { EnumBattlePlayerEventType.PausePlayingHandleType, onPausePlayingHandle },
            { EnumBattlePlayerEventType.UpdateMainAttrHandleType, onUpdateMainAttrHandle },
            { EnumBattlePlayerEventType.UpdateUnitPosHandleType, onUpdateUnitPosHandle },
        };
    }

    public void init()
    {
        DYBattleData.serialData(_serialId).playIndex = 0;
        DYBattleData.serialData(_serialId).resetPlayMode();
        BattlePlayerHandleUtils.updateBattleTimeScaleHandle?.Invoke(_serialId, BattlePlayerEventData.zero());
        triggerInitHandle();
    }

    public void onPlayerUpdate(int dt)
    {
        var battleData = DYBattleData.serialData(_serialId);

        if (battleData.playModeIsOver)
        {
            return;
        }
        
        if (battleData.pausePlaying)
        {
            return;
        }
        battleData.playModeTime += (int)(dt * battleData.battlePlayerTimeScale);

        int progress = DYBattleData.serialData(_serialId).playIndex;
        if (progress < 0)
        {
            Ctrl.errorLog("progress 报错了",progress);
            return;
        }
        var list = DYBattleData.serialData(_serialId).resultList[progress];
        if (battleData.playModeIndex < list.Count)
        {
            var eventData = list[battleData.playModeIndex];
            while (eventData.timePoint <= battleData.playModeTime)
            {
                if (_battlePlayerEventActions.TryGetValue(eventData.type, out var action))
                {
#if UNITY_EDITOR
                    // string eventParams = "";
                    // foreach (var UPPER in eventData.eventParams)
                    // {
                    //     eventParams += UPPER + " ; ";
                    // }
                    //
                    // Ctrl.log(
                    //     $"战斗事件触发：({battleData.playModeIndex}-{list.Count}) 【{battlePlayerEventTypeString[eventData.type - 1]}】  " +
                    //     $"当前时间点：{battleData.playModeTime}   触发时间点：{eventData.timePoint}  " +
                    //     $"{(eventData.side == NPCType.hero ? "玩家=>" : "怪物=》")}  " +
                    //     $"eventParams:  {eventParams}");
#endif
                    
                    action(eventData);

                    updateBattleScale(battleData, list, eventData);
                }
                battleData.playModeIndex++;
                
                if (battleData.playModeIndex < list.Count)
                {
                    eventData = list[battleData.playModeIndex];
                }
                else
                {
                    break;
                }
            }
            
        }

        if (battleData.playModeIndex >= list.Count)
        {
            battleData.playModeIsOver = true;
        }

    }

    /// <summary>
    /// 触发一下所有init事件，保证界面init时，init事件已经触发过
    /// </summary>
    public void triggerInitHandle(float timePoint = 0)
    {
        var dyBattleData = DYBattleData.serialData(_serialId);
        var list = dyBattleData.resultList[DYBattleData.serialData(_serialId).playIndex];
        for (int i = 0; i < list.Count; i++)
        {
            var eventData = list[i];
            if (eventData.type == EnumBattlePlayerEventType.InitHandleType)
            {
                if ((timePoint == 0 && eventData.timePoint == 0)//正常初始化的情况
                    ||(timePoint > 0 && eventData.timePoint > 0 && eventData.timePoint <= timePoint))//中途切换角色的情况（比如爬塔）
                {
                    _battlePlayerEventActions[eventData.type](eventData);
                }
            }
        }
    }

    private void onInitHandle(BattlePlayerEventData playerEventData)
    {
        var battleData = DYBattleData.serialData(_serialId);
        var eventParams = playerEventData.eventParams;
        BattlePlayerEventRunData runData = new BattlePlayerEventRunData();
        runData.unitId = playerEventData.unitId;
        runData.posStationIndex = playerEventData.posStationIndex;
        runData.serialId = _serialId;
        runData.roleId = (int)eventParams[0];
        runData.npcType = (int)eventParams[1];
        runData.hp = eventParams[2];
        runData.maxHp = eventParams[3];
        runData.mp = eventParams[4];
        runData.maxMp = eventParams[5];
        runData.configType = (int)eventParams[6];

        if (eventParams[7] != 0)
        {
            runData.petObj = new BattlePlayerEventRunPetObj();
            runData.petObj.id = (int)eventParams[7];
            runData.petObj.quality = (int)eventParams[8];
        }

        if (eventParams.Length > 9)
        {
            runData.haloId = (int)eventParams[9];
            runData.haloLevelConfigId = (int)eventParams[10];
        }
        runData.magicHeroId = (int)eventParams[11];
        
        if (eventParams.Length > 20)
        {
            runData.wingId = (int)eventParams[20];
        }

        if (runData.npcType == NPCType.hero)
        {
            runData.mainAttrValues = new double[8];
            for (int i = 0; i < runData.mainAttrValues.Length; i++)
            {
                runData.mainAttrValues[i] = eventParams[12 + i];
            }

            battleData.heroStateDataSMap.put(runData.posStationIndex, runData);
            battleData.curHeroInitBattleTime = battleData.battleTime;
            BattlePlayerHandleUtils.onUpdateMainAttrHandle?.Invoke(_serialId, playerEventData);
        }
        else if (runData.npcType == NPCType.monster)
        {
            battleData.monsterStateDataSMap[runData.posStationIndex] = runData;
            
        }

        runData.pos = new Vector2((float)eventParams[21], (float)eventParams[22]);
        
        BattlePlayerHandleUtils.onInitHandle?.Invoke(_serialId, playerEventData);
    }


    private void onBeHitHandle(BattlePlayerEventData playerEventData)
    {
        var eventParams = playerEventData.eventParams;
        BattlePlayerHandleUtils.onBeHitHandle?.Invoke(_serialId, playerEventData);
    }

    private void onChangeHpHandle(BattlePlayerEventData playerEventData)
    {
        var battleData = DYBattleData.serialData(_serialId);
        var eventParams = playerEventData.eventParams;
        if (playerEventData.npcType == NPCType.hero)
        {
            battleData.heroStateDataSMap[playerEventData.posStationIndex].hp = eventParams[0];
            battleData.heroStateDataSMap[playerEventData.posStationIndex].maxHp = eventParams[2];
        }
        else if (playerEventData.npcType == NPCType.monster)
        {
            battleData.monsterStateDataSMap[playerEventData.posStationIndex].hp = eventParams[0];
            battleData.monsterStateDataSMap[playerEventData.posStationIndex].maxHp = eventParams[2];
        }
        
        BattlePlayerHandleUtils.onChangeHpHandle?.Invoke(_serialId, playerEventData);
    }

    private void onChangeMpHandle(BattlePlayerEventData playerEventData)
    {
        var battleData = DYBattleData.serialData(_serialId);
        var eventParams = playerEventData.eventParams;
        if (playerEventData.npcType == NPCType.hero)
        {
            battleData.heroStateDataSMap[playerEventData.posStationIndex].mp = eventParams[0];
            battleData.heroStateDataSMap[playerEventData.posStationIndex].maxMp = eventParams[2];
        }
        else if (playerEventData.npcType == NPCType.monster)
        {
            battleData.monsterStateDataSMap[playerEventData.posStationIndex].mp = eventParams[0];
            battleData.monsterStateDataSMap[playerEventData.posStationIndex].maxMp = eventParams[2];
        }
        BattlePlayerHandleUtils.onChangeMpHandle?.Invoke(_serialId, playerEventData);
    }

    private void onChangeShieldHandle(BattlePlayerEventData playerEventData)
    {
        var battleData = DYBattleData.serialData(_serialId);
        var eventParams = playerEventData.eventParams;
        if (playerEventData.npcType == NPCType.hero)
        {
            battleData.heroStateDataSMap[playerEventData.posStationIndex].shield = eventParams[0];
        }
        else if (playerEventData.npcType == NPCType.monster)
        {
            battleData.monsterStateDataSMap[playerEventData.posStationIndex].shield = eventParams[0];
        }
        
        BattlePlayerHandleUtils.onChangeShieldHandle?.Invoke(_serialId, playerEventData);
    }

    private void onPlayAnimHandle(BattlePlayerEventData playerEventData)
    {
        var eventParams = playerEventData.eventParams;
        BattlePlayerHandleUtils.onPlayAnimHandle?.Invoke(_serialId, playerEventData);
    }

    private void onPlayEffectHandle(BattlePlayerEventData playerEventData)
    {
        var eventParams = playerEventData.eventParams;
        BattlePlayerHandleUtils.onPlayEffectHandle?.Invoke(_serialId, playerEventData);
    }

    private void onClearEffectHandle(BattlePlayerEventData playerEventData)
    {
        var eventParams = playerEventData.eventParams;
        BattlePlayerHandleUtils.onClearEffectHandle?.Invoke(_serialId, playerEventData);
    }

    private void onAddBuffHandle(BattlePlayerEventData playerEventData)
    {
        var battleData = DYBattleData.serialData(_serialId);
        var eventParams = playerEventData.eventParams;
        Dictionary<int,List<BattlePlayerEventRunBuffObj>> buffDictionary = null;
        if (playerEventData.npcType == NPCType.hero)
        {
            buffDictionary = battleData.heroStateDataSMap[playerEventData.posStationIndex].buffs;
        }
        else if (playerEventData.npcType == NPCType.monster)
        {
            buffDictionary = battleData.monsterStateDataSMap[playerEventData.posStationIndex].buffs;
        }

        BattlePlayerEventRunBuffObj obj = new BattlePlayerEventRunBuffObj();
        obj.id = (int)eventParams[0];
        obj.getTime = (int)eventParams[5];
        obj.duration = (int)eventParams[1];
        obj.permanent = (int)eventParams[3];
        obj.isShow = (int)eventParams[4];

        if (!buffDictionary.ContainsKey(obj.id))
        {
            buffDictionary.Add(obj.id,new List<BattlePlayerEventRunBuffObj>());
        }
        buffDictionary[obj.id].Add(obj);
        if (buffDictionary[obj.id].Count > 1)
        {
            buffDictionary[obj.id] = buffDictionary[obj.id].OrderBy(p => p.getTime).ToList();
        }
        //这里执行的也是更新buff列表，AddBuff事件只是不想判断是添加buff还是更新删除buff，不然客户端还要走一遍buff叠加判断才知道是添加还是更新
        BattlePlayerHandleUtils.onUpdateBuffHandle?.Invoke(_serialId, playerEventData);
    }
    
    private void onUpdateBuffHandle(BattlePlayerEventData playerEventData)
    {
        var battleData = DYBattleData.serialData(_serialId);
        var eventParams = playerEventData.eventParams;
        BattlePlayerEventRunData runData = null;
        if (playerEventData.npcType == NPCType.hero)
        {
            runData = battleData.heroStateDataSMap[playerEventData.posStationIndex];
        }
        else if (playerEventData.npcType == NPCType.monster)
        {
            runData = battleData.monsterStateDataSMap[playerEventData.posStationIndex];
        }

        int id = (int)eventParams[0];
        int duration = (int)eventParams[1];
        int stack = (int)eventParams[2];
        int permanent = (int)eventParams[3];
        int getTime = (int)eventParams[5];

        if (!runData.buffs.ContainsKey(id))
        {
            return;
        }

        foreach (var buffObj in runData.buffs[id])
        {
            buffObj.stack = stack;
            buffObj.getTime = getTime;
        }

        BattlePlayerHandleUtils.onUpdateBuffHandle?.Invoke(_serialId, playerEventData);
    }
    
    
    private void onRemoveBuffHandle(BattlePlayerEventData playerEventData)
    {
        var battleData = DYBattleData.serialData(_serialId);
        var eventParams = playerEventData.eventParams;
        BattlePlayerEventRunData runData = null;
        if (playerEventData.npcType == NPCType.hero)
        {
            runData = battleData.heroStateDataSMap[playerEventData.posStationIndex];
        }
        else if (playerEventData.npcType == NPCType.monster)
        {
            runData = battleData.monsterStateDataSMap[playerEventData.posStationIndex];
        }

        int id = (int)eventParams[0];
        int duration = (int)eventParams[1];
        int stack = (int)eventParams[2];
        int permanent = (int)eventParams[3];
        int getTime = (int)eventParams[5];

        if (!runData.buffs.ContainsKey(id))
        {
            return;
        }

        runData.buffs[id].RemoveAt(0);
        if (runData.buffs[id].Count == 0)
        {
            runData.buffs.Remove(id);
        }
        BattlePlayerHandleUtils.onUpdateBuffHandle?.Invoke(_serialId, playerEventData);
    }
    
    
    
    private void onUpdateSkillHandle(BattlePlayerEventData playerEventData)
    {
        var battleData = DYBattleData.serialData(_serialId);
        var eventParams = playerEventData.eventParams;
        BattlePlayerEventRunData unitData = null;
        if (playerEventData.npcType == NPCType.hero)
        {
            unitData = battleData.heroStateDataSMap[playerEventData.posStationIndex];
        }
        else if (playerEventData.npcType == NPCType.monster)
        {
            unitData = battleData.monsterStateDataSMap[playerEventData.posStationIndex];
        }
        
        List<BattlePlayerEventRunSkillObj> skilList = null;
        skilList = unitData.skilList;

        BattlePlayerEventRunSkillObj obj = null;
        foreach (var skillObj in skilList)
        {
            if (skillObj.id == eventParams[0])
            {
                obj = skillObj;
                break;
            }
        }

        if (obj == null)
        {
            obj = new BattlePlayerEventRunSkillObj();
            int insertIndex = 0;
            BattlePlayerEventRunSkillObj tmpObj;
            for (; insertIndex < skilList.Count; insertIndex++)
            {
                tmpObj = skilList[insertIndex];
                var skillConfig = GBattleSkillConfig.getG(tmpObj.id);
                var eventSkillConfig = GBattleSkillConfig.getG((int)eventParams[0]);
                if (eventParams[0] > 0 && skillConfig != null)
                {
                    if (skillConfig.priority > eventSkillConfig.priority)
                    {
                        break;
                    }
                }
                else
                {
                    if (skilList[insertIndex].id > eventParams[0])
                    {
                        break;
                    }
                }
            }
            skilList.Insert(insertIndex,obj);
        }

        obj.id = (int)eventParams[0];
        if (eventParams[1] != -1 && eventParams[2] != -1)
        {
            obj.triggerTime = (int)eventParams[1];
            obj.duration = (int)eventParams[2];
        }
        obj.costMp = eventParams[3];

        unitData.skillTimeScaleVal = (float)eventParams[4];
        unitData.bigSkillTimeScaleVal = (float)eventParams[6];
        BattlePlayerHandleUtils.onUpdateSkillHandle?.Invoke(_serialId, playerEventData);
    }

    public void onPlaySoundHandle(BattlePlayerEventData playerEventData)
    {
        BattlePlayerHandleUtils.onPlaySoundHandle?.Invoke(_serialId, playerEventData);
    }
    
    public void onPausePlayingHandle(BattlePlayerEventData playerEventData)
    {
        var eventParams = playerEventData.eventParams;
        BattlePlayerHandleUtils.onPausePlayingHandle?.Invoke(_serialId, playerEventData);
    }
    
    public void onUpdateMainAttrHandle(BattlePlayerEventData playerEventData)
    {
        var battleData = DYBattleData.serialData(_serialId);
        var eventParams = playerEventData.eventParams;
        BattlePlayerEventRunData unitData = null;
        if (playerEventData.npcType == NPCType.hero)
        {
            unitData = battleData.heroStateDataSMap[playerEventData.posStationIndex];
        }
        else if (playerEventData.npcType == NPCType.monster)
        {
            unitData = battleData.monsterStateDataSMap[playerEventData.posStationIndex];
        }

        unitData.mainAttrValues = eventParams;
        BattlePlayerHandleUtils.onUpdateMainAttrHandle?.Invoke(_serialId, playerEventData);
    }
    
    public void onUpdateUnitPosHandle(BattlePlayerEventData playerEventData)
    {
        var battleData = DYBattleData.serialData(_serialId);
        BattlePlayerEventRunData unitData = null;
        if (playerEventData.npcType == NPCType.hero)
        {
            unitData = battleData.heroStateDataSMap[playerEventData.posStationIndex];
        }
        else if (playerEventData.npcType == NPCType.monster)
        {
            unitData = battleData.monsterStateDataSMap[playerEventData.posStationIndex];
        }

        unitData.pos.x = (float)playerEventData.eventParams[0];
        unitData.pos.y = (float)playerEventData.eventParams[1];
        BattlePlayerHandleUtils.onUpdateUnitPosHandle?.Invoke(_serialId, playerEventData);
    }


    public void updateBattleScale(DYBattleData battleData, List<BattlePlayerEventData> list,
        BattlePlayerEventData eventData)
    {
        // if (eventData.type == EnumBattlePlayerEventType.PlayAnimHandleType && battleData.battlePlayerTimeScale >= 1)
        // {
        //     var tmpEventData = eventData;
        //     for (int i = battleData.playModeIndex + 1; i < list.Count; i++)
        //     {
        //         tmpEventData = list[i];
        //
        //         if (tmpEventData.type == EnumBattlePlayerEventType.PlayAnimHandleType &&
        //             tmpEventData.side == eventData.side) //不是最后一击
        //         {
        //             break;
        //         }
        //
        //         if (tmpEventData.type == EnumBattlePlayerEventType.ChangeHpHandleType &&
        //             tmpEventData.side != eventData.side)
        //         {
        //             if (tmpEventData.eventParams[0] <= 0)
        //             {
        //                 battleData.battlePlayerTimeScale = 0.9f;
        //             }
        //         }
        //     }
        // }
    }


#if UNITY_EDITOR || NETCOREAPP
    public static List<string> battlePlayerEventTypeString = new()
    {
        "初始化事件",
        "伤害事件",
        "生命值变化",
        "法力值变化",
        "护盾值变化",
        "播放动画回调",
        "播放动效",
        "清除特效",
        "添加buff",
        "更新buff",
        "移除buff",
        "更新技能列表",
        "播放音效",
        "切换角色",
        "更新主属性",
    };
#endif
}