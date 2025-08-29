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
    /// 单位id
    /// </summary>
    public int unitId;

    /// <summary>
    /// 站位id
    /// </summary>
    public int posStationIndex;

    /// <summary>
    /// 单位类型
    /// </summary>
    public int unitType;

    /// <summary>
    /// 近战/远战 0未知 1近战 2远战
    /// </summary>
    public int unitRange = 0; 
    
    /// <summary>
    /// 单位位置
    /// </summary>
    public Vector2 pos;
    
    /// <summary>
    /// 获取 SceneVariants（去单利模式后使用）
    /// </summary>
    public Func<SceneVariants> sceneVariants;

    /// <summary>
    /// 构建单位数据
    /// </summary>
    public CreateChaBattleData createChaBattleData = null;

    /// <summary>
    /// 动态数据
    /// </summary>
    public DynamicDataChaState dynamicData = new DynamicDataChaState();
    
    
    public SimpleAI simpleAI;

    #region 对外事件
    
    /// <summary>
    /// 战斗中产生的所有事件
    /// </summary>
    public List<BattlePlayerEventData> battlePlayerEventDatas = null;

    #endregion
    

    ///<summary>
    ///角色的无敌状态持续时间，如果在无敌状态中，子弹不会碰撞，DamageInfo处理无效化
    ///单位：秒
    ///</summary>
    public float immuneTime
    {
        get { return dynamicData._immuneTime; }
        set { dynamicData._immuneTime = Math.Max(dynamicData._immuneTime, value); }
    }

    ///<summary>
    ///角色当前的属性
    ///</summary>
    public ChaProperty property => dynamicData._prop;
    public int npcType => dynamicData._prop.npcType;
    public int configType => dynamicData._prop.configType;
    public AttributePackage pkg => dynamicData._prop.pkg;


    ///<summary>
    ///角色的技能
    ///</summary>
    public List<SkillObj> skills = new();
    
    ///<summary>
    ///宠物技能
    ///</summary>
    public List<SkillObj> petskills = new();

    ///<summary>
    ///角色身上的buff
    ///</summary>
    public List<BuffObj> buffs = new List<BuffObj>();
    
    /// <summary>
    /// 内部用
    /// </summary>
    private readonly List<BuffObj> _toRemove = new List<BuffObj>();
    
    public ChaState(Func<SceneVariants> func)
    {
        sceneVariants = func;
        dynamicData.controlState.SetOwer(this);
    }

    //计时器，已经过了多久
    public float timePiece = 0;

    /// <summary>
    /// 宠物属于哪个英雄
    /// </summary>
    public int petParentId;

    /// <summary>
    /// 光环id
    /// </summary>
    public int haloId;
    /// <summary>
    /// 光环等级
    /// </summary>
    public int haloLevelConfigId;

    /// <summary>
    /// 主属性变化标记
    /// </summary>
    public bool mainAttrChangeFlag = false;

    public int[] mainAttrs = new[]
    {
        GAttributeType.Haste, GAttributeType.Accurate, GAttributeType.Combo, GAttributeType.Crit,
        GAttributeType.Def, GAttributeType.Toughness, GAttributeType.Parry, GAttributeType.Dodge
    };
    
    /// <summary>
    /// 翅膀id
    /// </summary>
    public int wingId;
    public void onUpdate(float delay)
    {
        timePiece += delay;
        float timePassed = delay;
        if (dynamicData.dead || !dynamicData.isBattleing)
        {
            return;
        }
        
        //更新状态时间
        dynamicData.controlState.updateStateTime(timePassed);
       
        //无敌时间减少
        if (dynamicData._immuneTime > 0)
        {
            dynamicData._immuneTime -= timePassed;
            if (dynamicData._immuneTime <= 0)
            {
                onClearEffectHandleEvent(0,"effects/Prefabs/buff_undead");
            }
        }
        // 更新技能信息
        updateSkillInfo(timePassed);

        //对身上的buff进行管理
        _toRemove.Clear();
        foreach (var buff in buffs.ToList())
        {
            if (buff.permanent == 0) buff.duration -= timePassed;
            
            // tick buff
            if (buff.model.tickTime > 0)
            {
                buff.tickTimeLeft = Math.Max(0, buff.tickTimeLeft - delay);
                if (buff.tickTimeLeft <= 0 && buff.model.onTick != null)
                {
                    buff.model.onTick(buff);
                    buff.ticked += 1;
                    buff.tickTimeLeft = buff.model.tickTime;
                }
            }

            //只要duration <= 0，不管是否是permanent都移除掉
            if (buff.duration <= 0 || buff.stack <= 0)
            {
                if (buff.model.onRemoved != null)
                {
                    buff.model.onRemoved(buff);
                }
                _toRemove.Add(buff);
            }
            else
            {
                if (buff.model.hasShield != null)
                {
                    buff.model.hasShield(buff);
                }
            }
        }

        if (_toRemove.Count > 0)
        {
            for (int i = 0; i < _toRemove.Count; i++)
            {
                BuffObj buff = _toRemove[i];
                onAddBuffEvent(buff,EnumBattlePlayerEventType.RemoveBuffHandleType);
                _toRemove[i].Remove(_toRemove[i]);
                buffs.Remove(_toRemove[i]);
            }
        }
        
        simpleAI?.onUpdate(delay);

        if (npcType != NPCType.hero)
        {
            return;
        }
        
        if (mainAttrChangeFlag)
        {
            onMainAttrBattlePlayerEvent();
            mainAttrChangeFlag = false;
        }
        
    }

    private double petTimePassed;
    /// <summary>
    /// 更新技能信息
    /// </summary>
    /// <param name="timePassed"></param>
    public void updateSkillInfo(double timePassed)
    {
        petTimePassed = timePassed;
        timePassed *= hasteTimeScale();
        //技能冷却时间
        foreach (var skill in skills)
        {
            timePassed *= bisSkillTimeScale(skill);
            
            if (skill.waitTime > 0)
            {
                skill.waitTime -= timePassed;
            }
            
            if (skill.cooldown > 0)
            {
                skill.cooldown -= timePassed;
            }
            if (skill.cooldown <= 0 && !isInQueue(skill.model.skillConfig.id))
            {
                addSkillCastData(skill);
            }
        }
        
        
        petTimePassed *= hasteTimeScalePet();
        foreach (var skill in petskills)
        {
            if (skill.cooldown > 0)
            {
                skill.cooldown -= petTimePassed;
            }
            if (skill.cooldown <= 0 && !isInPetQueue(skill.model.skillConfig.id))
            {
                addSkillCastDataPet(skill.model.skillConfig.id);
            }
        }
    }

    ///<summary>
    ///杀死这个角色
    ///</summary>
    public void Kill()
    {
        if (dynamicData.dead)
        {
            Ctrl.errorLog("英雄已经死亡===================");
            return;
        }
        dynamicData.dead = true;

        onPlayAnimHandleTypeEvent(BattleAnimationName.getAniIndex(BattleAnimationName.dead));
        onPlayEffectHandleEvent(0,BattleEffectName.dead);
    }

    ///<summary>
    ///增加角色的血量等资源，直接改变数字的，属于最后一步操作了
    ///<param name="value">要改变的量，负数为减少</param>
    ///</summary>
    public void ModResource(SkillCastResouce value, double isAdd)
    {
        // 有护盾
        if (isAdd < 0 && dynamicData._prop.resourece.shield > 0)
        {
            if (value.hp > dynamicData._prop.resourece.shield)
            {
                value.hp = value.hp - dynamicData._prop.resourece.shield;
                onChangeShield(-dynamicData._prop.resourece.shield);
            }
            else
            {
                onChangeShield(-value.hp);
                value.hp = 0;
            }
        }

        onChangeHp(value.hp * isAdd);
        onChangeMp(value.mp * isAdd);

        if (dynamicData._prop.resourece.hp <= 0 && !dynamicData.dead)
        {
            Kill();
        }
    }

    public double getShield()
    {
        return dynamicData._prop.resourece.shield;
    }

    private void onChangeHp(double val)
    {
        dynamicData._prop.changeHp(val);
        if (val != 0)
        {
            onChangeHpHandleTypeEvent(val);
        }
    }
    
    private void onChangeMp(double val)
    {
        dynamicData._prop.changeMp(val);
        if (val != 0)
        {
            onChangeMpHandleTypeEvent(val);
        }
    }
        
    private void onChangeShield(double val)
    {
        dynamicData._prop.changeShield(val);
        if (val != 0)
        {
            onChangeShieldHandleTypeEvent(val);
        }
    }

    public void ModResource(SkillCastResouce value, int isAdd, int skillID)
    {
        if (skillID > 0)
        {
            var skillConfig = GBattleSkillConfig.getG(skillID);
            float[][] damageNode = skillConfig.damageNode;
            if (damageNode != null && damageNode.Length > 0)
            {
                for (var i = 0; i < damageNode.Length; i++)
                {
                    int index = i;
                    TimeDriver.instance.setTimeOut(() =>
                    {
                        SkillCastResouce tmpVal = new SkillCastResouce((int) (value.hp * damageNode[index][1]),
                            (int) (value.mp * damageNode[index][1]));
                        ModResource(tmpVal, isAdd);
                    }, (int) (damageNode[index][0] * 1000));
                }
            }
            else
            {
                ModResource(value, isAdd);
            }
        }
        else
        {
            ModResource(value, isAdd);
        }
    }

    /// <summary>
    /// 恢复生命和法力
    /// </summary>
    public void resRecover()
    {
        if(dynamicData.dead) return;
        
        // 生命
        if (dynamicData._prop.resourece.hp < dynamicData._prop.pkg[GAttributeType.Hp] && dynamicData._prop.pkg[GAttributeType.HpRecover] > 0 &&
            dynamicData.controlState.canRecoverHP)
        {
            onChangeHp(dynamicData._prop.pkg[GAttributeType.HpRecover]);
        }

        // 法力
        if (dynamicData._prop.resourece.mp < dynamicData._prop.pkg[GAttributeType.Mp] && dynamicData._prop.pkg[GAttributeType.MpRecover] > 0)
        {
            onChangeMp(dynamicData._prop.pkg[GAttributeType.MpRecover]);
        }
    }

    /// <summary>
    /// 反伤
    /// </summary>
    /// <param name="val"></param>
    public void reflectDamage(double val)
    {
        if(dynamicData.dead || val <= 0) return;
        
        ModResource(new SkillCastResouce(-val, 0), -1);
        
        onBeHitHandleTypeEvent(new DamageState()
        {
            isReflect = true,
            val = val,
            skillID = 0,
        });
    }

    /// <summary>
    /// 处理技能吸血
    /// </summary>
    /// <param name="dInfo"></param>
    /// <param name="val"></param>
    public void skillSuck(DamageInfo dInfo, double val)
    {
        // 攻击者
        ChaState attackCs = dInfo.attacker;
        if (attackCs.dynamicData.dead || dInfo.damageVal.battleSkillId == 0) return;
        var skillConfig = GBattleSkillConfig.getG(dInfo.damageVal.battleSkillId);
        if (skillConfig == null)
        {
            Ctrl.errorLog("找不到 GBattleSkillConfig 配置 key:" + dInfo.damageVal.battleSkillId);
            return;
        }
        if (skillConfig.ordre != 1) return;
        
        var reflectRate = attackCs.pkg[GAttributeType.Suck];
        if (reflectRate <= 0) return;
        val = val * reflectRate * (1 + attackCs.pkg[GAttributeType.BeTreat]);
        
        attackCs.ModResource(new SkillCastResouce(val, 0), 1);
        onBeHitHandleTypeEvent(new DamageState()
        {
            isSuck = true,
            val = val,
            skillID = 0,
        });
    }
    
    //击杀回血
    public void recoverHP_kill()
    {
        if(dynamicData.dead) return;
            
        //击杀回血
        if (dynamicData._prop.pkg[GAttributeType.KillHpRecover] > 0 && dynamicData._prop.resourece.hp < dynamicData._prop.pkg[GAttributeType.Hp] &&
            dynamicData.controlState.canRecoverHP)
        {
            onChangeHp(dynamicData._prop.pkg[GAttributeType.KillHpRecover]);
            
            onBeHitHandleTypeEvent(new DamageState()
            {
                isHeal = true,
                val = (int) dynamicData._prop.pkg[GAttributeType.KillHpRecover],
                skillID = 0,
            });
            
            // EventDamageValData.create(side, true, (int) _prop.pkg[GAttributeType.KillHpRecover], 0, property.slot)
            //     .dispatch();
            
            //触发获得治疗回调点
            for (var index = 0; index < buffs.Count; index++)
            {
                if (buffs[index].model.onTreatment != null)
                {
                    buffs[index].model.onTreatment(buffs[index]);
                }
            }
        }
        
        //击杀回蓝
        if (dynamicData._prop.pkg[GAttributeType.KillMpRecover] > 0 && dynamicData._prop.resourece.mp < dynamicData._prop.pkg[GAttributeType.Mp])
        {
            onChangeMp(dynamicData._prop.pkg[GAttributeType.KillMpRecover]);
            
            onBeHitHandleTypeEvent(new DamageState()
            {
                isHeal = true,
                val = (int) dynamicData._prop.pkg[GAttributeType.KillMpRecover],
                skillID = 0,
                isMp = true
            });
        }

    }


    //连击回血
    public void recoverHP_combo()
    {
        if(dynamicData.dead) return;
        
        if (dynamicData._prop.pkg[GAttributeType.ComboRecover] > 0 && dynamicData._prop.resourece.hp < dynamicData._prop.pkg[GAttributeType.Hp] &&
            dynamicData.controlState.canRecoverHP)
        {
            onChangeHp(dynamicData._prop.pkg[GAttributeType.ComboRecover]);
            
            onBeHitHandleTypeEvent(new DamageState()
            {
                isHeal = true,
                val = (int) dynamicData._prop.pkg[GAttributeType.ComboRecover],
                skillID = 0,
            });
            
            // EventDamageValData.create(side, true, (int) _prop.pkg[GAttributeType.ComboRecover], 0, property.slot)
            //     .dispatch();
            
            //触发获得治疗回调点
            for (var index = 0; index < buffs.Count; index++)
            {
                if (buffs[index].model.onTreatment != null)
                {
                    buffs[index].model.onTreatment(buffs[index]);
                }
            }
        }
    }

    //暴击回血
    public void recoverHP_crit()
    {
        if(dynamicData.dead) return;
        
        if (dynamicData._prop.pkg[GAttributeType.CritRecover] > 0 && dynamicData._prop.resourece.hp < dynamicData._prop.pkg[GAttributeType.Hp] &&
            dynamicData.controlState.canRecoverHP)
        {
            onChangeHp(dynamicData._prop.pkg[GAttributeType.CritRecover]);
            
            onBeHitHandleTypeEvent(new DamageState()
            {
                isHeal = true,
                val = (int) dynamicData._prop.pkg[GAttributeType.CritRecover],
                skillID = 0,
            });
            
            // EventDamageValData.create(side, true, (int) _prop.pkg[GAttributeType.CritRecover], 0, property.slot)
            //     .dispatch();
            
            //触发获得治疗回调点
            for (var index = 0; index < buffs.Count; index++)
            {
                if (buffs[index].model.onTreatment != null)
                {
                    buffs[index].model.onTreatment(buffs[index]);
                }
            }
        }
    }

    //格挡回血
    public void recoverHP_parry()
    {
        if(dynamicData.dead) return;
        
        if (dynamicData._prop.pkg[GAttributeType.ParryRecover] > 0 && dynamicData._prop.resourece.hp < dynamicData._prop.pkg[GAttributeType.Hp] &&
            dynamicData.controlState.canRecoverHP)
        {
            onChangeHp(dynamicData._prop.pkg[GAttributeType.ParryRecover]);
            
            onBeHitHandleTypeEvent(new DamageState()
            {
                isHeal = true,
                val = (int) dynamicData._prop.pkg[GAttributeType.ParryRecover],
                skillID = 0,
            });
            
            // EventDamageValData.create(side, true, (int) _prop.pkg[GAttributeType.ParryRecover], 0, property.slot)
            //     .dispatch();
            
            //触发获得治疗回调点
            for (var index = 0; index < buffs.Count; index++)
            {
                if (buffs[index].model.onTreatment != null)
                {
                    buffs[index].model.onTreatment(buffs[index]);
                }
            }
        }
    }

    //闪避回血
    public void recoverHP_dodge()
    {
        if(dynamicData.dead) return;
        
        if (dynamicData._prop.pkg[GAttributeType.DodgeRecover] > 0 && dynamicData._prop.resourece.hp < dynamicData._prop.pkg[GAttributeType.Hp] &&
            dynamicData.controlState.canRecoverHP)
        {
            onChangeHp(dynamicData._prop.pkg[GAttributeType.DodgeRecover]);
            
            onBeHitHandleTypeEvent(new DamageState()
            {
                isHeal = true,
                val = (int) dynamicData._prop.pkg[GAttributeType.DodgeRecover],
                skillID = 0,
            });
            
            // EventDamageValData.create(side, true, (int) _prop.pkg[GAttributeType.DodgeRecover], 0, property.slot)
            //     .dispatch();
            
            //触发获得治疗回调点
            for (var index = 0; index < buffs.Count; index++)
            {
                if (buffs[index].model.onTreatment != null)
                {
                    buffs[index].model.onTreatment(buffs[index]);
                }
            }
        }
    }

    ///<summary>
    ///判断这个角色是否会被这个damageInfo所杀
    ///<param name="dInfo">要判断的damageInfo</param>
    ///<return>如果是true代表角色可能会被这次伤害所杀</return>
    ///</summary>
    public bool CanBeKilledByDamageInfo(DamageInfo damageInfo)
    {
        if (damageInfo.dphResultData.isRecover || immuneTime > 0 || damageInfo.isHeal() == true) return false;
        double dValue = damageInfo.DamageValue(false);
        return dValue >= dynamicData._prop.resourece.hp + dynamicData._prop.resourece.shield;
    }

    /// <summary>
    /// 添加buff
    /// </summary>
    /// <param name="buffid">buffId</param>
    /// <param name="caster">buff施加者</param>
    /// <param name="isPermanent"></param>
    /// <param name="durationSetTo"></param>
    public void addBuff(int buffid, ChaState caster = null, int isPermanent = 0, bool durationSetTo = true)
    {
        GBuffModelConfig buffModelConfig = GBuffModelConfig.getG(buffid);
        if (buffModelConfig == null)
        {
            Ctrl.errorLog("找不到 GBuffModelConfig 配置 key:" + buffid);
            return;
        }

        //战斗外的属性buff不动态运算，在穿脱装备的时候合并到角色属性里
        if (buffModelConfig.outMerge == 1)
        {
            return;
        }

        if (caster != null)
        {
            var casterCS = caster;
            // 加增益buff
            if (buffModelConfig.type == 1)
            {
                for (var index = 0; index < casterCS.buffs.Count; index++)
                {
                    if (casterCS.buffs[index].model.onCastGoodBuff != null)
                    {
                        casterCS.buffs[index].model.onCastGoodBuff(casterCS.buffs[index]);
                    }
                }
                
            }
            else if(buffModelConfig.type == 2) // 加减益buff
            {
                for (var index = 0; index < casterCS.buffs.Count; index++)
                {
                    if (casterCS.buffs[index].model.onCastDebuff != null)
                    {
                        casterCS.buffs[index].model.onCastDebuff(casterCS.buffs[index]);
                    }
                }
            }
        }

        AddBuffInfo buff = new AddBuffInfo(new BuffModel(buffModelConfig), caster, this, 1);
        addBuff(buff);
    }

    public void removeBuff(int buffid, ChaState caster = null, int isPermanent = 0, bool durationSetTo = true)
    {
        var buffModelConfig = GBuffModelConfig.getG(buffid);
        if (buffModelConfig == null)
        {
            Ctrl.errorLog("找不到 GBuffModelConfig 配置 key:" + buffid);
        }
        AddBuffInfo buff = new AddBuffInfo(new BuffModel(buffModelConfig), caster, this, -1);
        addBuff(buff);
    }
    
    ///<summary>
    ///为角色添加buff，当然，删除也是走这个的
    ///</summary>
   public void addBuff(AddBuffInfo buff)
    {
        int isControlBuff = BuffControlType(buff);
        if (isControlBuff == 1) // 状态类buff
        {
            //控制类buff走替换规则
            BuffObj haveObj = null;
            for (int i = 0; i < buffs.Count; i++)
            {
                if (buffs[i].model.buffModelConfig.scriptsName == buff.buffModel.buffModelConfig.scriptsName && buffs[i].model.buffModelConfig.pointParam[0] == buff.buffModel.buffModelConfig.pointParam[0])
                {
                    haveObj = buffs[i];
                    break;
                }
            }
            if (haveObj != null)
            {
                if (buff.duration < haveObj.duration)
                {
                    return;
                }
                
                //控制类buff在加同类型buff的时候直接移除已有buff，可以不走正常删除流程
                onAddBuffEvent(haveObj,EnumBattlePlayerEventType.RemoveBuffHandleType);
                buffs.Remove(haveObj);
            }
        }
        else if (isControlBuff == 2) // 无敌
        {
            //无敌buff走替换规则
            BuffObj haveObj = null;
            for (int i = 0; i < buffs.Count; i++)
            {
                if (buffs[i].model.buffModelConfig.scriptsName == buff.buffModel.buffModelConfig.scriptsName)
                {
                    haveObj = buffs[i];
                    break;
                }
            }

            if (haveObj != null)
            {
                if (buff.duration < haveObj.duration)
                {
                    return;
                }
                
                //控制类buff在加同类型buff的时候直接移除已有buff，可以不走正常删除流程
                onAddBuffEvent(haveObj,EnumBattlePlayerEventType.RemoveBuffHandleType);
                buffs.Remove(haveObj);
            }
        }
    
        // 已拥有的同类buff
        List<BuffObj> hasOnes = GetBuffById(buff.buffModel.id);
        if (hasOnes == null || hasOnes.Count <= 0)
        {
            if (buff.addStack < 0)
            {
                return;
            }
            BuffObj toAddBuff = new BuffObj(
                    buff.buffModel,
                    buff.caster,
                    this,
                    buff.duration,
                    buff.addStack,
                    dynamicData._prop,
                    buff.permanent,
                    buff.buffParam,
                    buff.activateCount
                );
            
            buffs.Add(toAddBuff);

            if (buff.buffModel.onOccur != null)
            {
                buff.buffModel.onOccur(toAddBuff);
            }
            UpdateBuffs( buff.buffModel);
            onAddBuffEvent(toAddBuff,EnumBattlePlayerEventType.AddBuffHandleType);
        }
        else
        {
            if (buff.addStack < 0) // 减少buff层数
            {
                int absStack = Math.Abs(buff.addStack);
                for (int i = 0; i < hasOnes.Count; ++i)
                {
                    hasOnes[i].stack -= absStack;
                    onAddBuffEvent(hasOnes[i],EnumBattlePlayerEventType.UpdateBuffHandleType);
                }
            }
            else if (buff.buffModel.maxStack == 1) // 不能重复叠加
            {
                hasOnes[0].duration = buff.buffModel.duration;
                hasOnes[0].tickTimeLeft = buff.buffModel.tickTime;
                UpdateBuffs( buff.buffModel);
                if (hasOnes[0].permanent != 1)
                {
                    onAddBuffEvent(hasOnes[0],EnumBattlePlayerEventType.UpdateBuffHandleType);
                }
            }
            else if (hasOnes.Count < buff.buffModel.maxStack) // 小于最大叠加次数
            {
                BuffObj toAddBuff = new BuffObj(
                    buff.buffModel,
                    buff.caster,
                    this,
                    buff.duration,
                    buff.addStack,
                    dynamicData._prop,
                    buff.permanent,
                    buff.buffParam,
                    buff.activateCount
                );
                buffs.Add(toAddBuff);
                
                if (buff.buffModel.onOccur != null)
                {
                    buff.buffModel.onOccur(toAddBuff);
                }
                UpdateBuffs(buff.buffModel);
                onAddBuffEvent(toAddBuff, EnumBattlePlayerEventType.AddBuffHandleType);
            }
        }
    }

    /// <summary>
    /// 添加buff触发增益减益时机
    /// </summary>
    /// <param name="buffModel"></param>
    private void UpdateBuffs(BuffModel buffModel)
    {
        // 增益
        if (buffModel.buffModelConfig.type == 1)
        {
            for (int i = 0; i < buffs.Count; i++)
            {
                if (buffs[i].model.onHaveGoodBuff != null)
                {
                    buffs[i].model.onHaveGoodBuff(buffs[i]);
                }
            }
        }
        else if (buffModel.buffModelConfig.type == 2) // 减益
        {
            for (int i = 0; i < buffs.Count; i++)
            {
                if (buffs[i].model.onHaveDebuff != null)
                {
                    buffs[i].model.onHaveDebuff(buffs[i]);
                }
            }
        }
    }

    /// <summary>
    /// 获取同类型buff
    /// </summary>
    /// <param name="id"></param>
    /// <returns></returns>
    public List<BuffObj> GetBuffById(int id)
    {
        List<BuffObj> res = new List<BuffObj>();
        for (int i = 0; i < buffs.Count; i++)
        {
            if (buffs[i].model.id == id)
            {
                res.Add(buffs[i]);
            }
        }

        return res;
    }

    /// <summary>
    /// 获取buff数量
    /// </summary>
    /// <param name="buffId"></param>
    /// <returns></returns>
    public int getBuffNum(int buffId)
    {
        return GetBuffById(buffId).Count;
    }

    ///<summary>
    ///根据id获得角色学会的技能（skillObj），如果没有则返回null
    ///<param name="id">技能的id</param>
    ///<return>skillObj or null</return>
    ///</summary>
    public SkillObj GetSkillById(int id)
    {
        for (int i = 0; i < skills.Count; i++)
        {
            if (skills[i].model.skillConfig.id == id)
            {
                return skills[i];
            }
        }

        return null;
    }

    /// <summary>
    /// 获取技能
    /// </summary>
    /// <param name="skillId"></param>
    /// <returns></returns>
    public SkillObj getSkillBySkillId(int skillId)
    {
        int i = 0;
        for (; i < skills.Count; i++)
        {
            if (skills[i].model.skillConfig.id == skillId)
            {
                return skills[i];
            }
        }

        return null;
    }

    /// <summary>
    /// 无消耗释放技能
    /// </summary>
    /// <param name="skillId">技能Id</param>
    /// <returns></returns>
    public void castSkillNoCom(int skillId)
    {
        SkillObj skillObj = getSkillBySkillId(skillId);
        if (skillObj == null) return;

        addSkillCastData(skillObj);
    }

    /// <summary>
    /// 修改技能属性
    /// </summary>
    /// <param name="param"></param>
    /// <param name="add">添加还是删除</param>
    public void addSkillBuff(string[] param, bool add)
    {
        if (param.Length != 2)
        {
            return;
        }

        // 被修改的技能
        SkillObj skillObj = getSkillBySkillId(int.Parse(param[1]));
        if (skillObj == null) return;

        // 给技能要添加/删除的buffId
        int buffId = int.Parse(param[0]);

        if (add && !skillObj.changeSkillBuffIDList.contains(buffId))
        {
            skillObj.AddSkillBuffData(buffId);
        }
        else if (!add && (skillObj.buffProp.ContainsKey(buffId) || skillObj.changeSkillBuffIDList.contains(buffId)))
        {
            skillObj.RemoveSkillBuffData(buffId);
        }
        
        //战斗播放器事件
        onSkillBattlePlayerEvent(skillObj, -1,-1);
    }

    /// <summary>
    /// 添加技能buff
    /// </summary>
    /// <param name="buffId"></param>
    /// <param name="add"></param>
    public void addSkillBuff(int buffId, bool add = true)
    {
        GBuffModelConfig buffConfig = GBuffModelConfig.getG(buffId);
        if (buffConfig == null)
        {
            Ctrl.errorLog("找不到 GBuffModelConfig 配置 key:" + buffId);
        }
        if (buffConfig == null || createChaBattleData == null) return;
        
        if (buffConfig.scriptsName == "addSkillBuff")
        {
            addSkillBuff(buffConfig.pointParam, add);
        }
        else if (buffConfig.scriptsName == "addSkillBuffLabelAttribute")
        {
            Ctrl.log("功能未实现");
        }
    }

    ///<summary>
    ///初始化角色的属性
    ///</summary>
    public void InitBaseProp(ChaProperty cProp)
    {
        dynamicData._prop = cProp;
    }

    public void SetNPCType(int npctype, int id, int configType,int magicHeroId)
    {
        dynamicData._prop.npcType = npctype;
        dynamicData._prop.id = id;
        dynamicData._prop.magicHeroId = magicHeroId;
        dynamicData._prop.configType = configType;
    }
    

    ///<summary>
    ///设置无敌时间
    ///<param name="time">无敌的时间，单位：秒</param>
    ///</summary>
    public void SetImmuneTime(float time)
    {
        dynamicData._immuneTime = Math.Max(dynamicData._immuneTime, time);
    }


    //加某个属性多少的护盾
    public void AddShield(string type, float valPercentage)
    {
        dynamicData._prop.resourece.shield = (int) (dynamicData._prop.resourece.shield +
                                                    dynamicData._prop.pkg[AttributeChangePackage.getAttributeType(type)] * valPercentage);

        for (int i = 0; i < buffs.Count; i++)
        {
            if (buffs[i].model.addShield != null)
            {
                buffs[i].model.addShield(buffs[i]);
            }
        }
    }

    public void DoBuffBackPointSeeMonster()
    {
        for (int i = 0; i < buffs.Count; i++)
        {
            if (buffs[i].model.onSeeMonster != null)
            {
                buffs[i].model.onSeeMonster(buffs[i]);
            }
        }
    }

    public void DoBuffBackPointHasShield()
    {
        for (int i = 0; i < buffs.Count; i++)
        {
            if (buffs[i].model.hasShield != null)
            {
                buffs[i].model.hasShield(buffs[i]);
            }
        }
    }

    /// <summary>
    /// 执行指定buff
    /// </summary>
    /// <param name="role"></param>
    /// <param name="backPoint"></param>
    public void executeBuff(string backPoint)
    {
        executeBuff(new[] {backPoint});
    }

    /// <summary>
    /// 执行指定buff
    /// </summary>
    /// <param name="role"></param>
    /// <param name="backPoint"></param>
    public void executeBuff(string[] backPoints)
    {
        int i = 0;
        for (; i < buffs.Count; i++)
        {
            BuffObj buffObj = buffs[i];

            int j = 0;
            for (; j < backPoints.Length; j++)
            {
                // 看见怪物时
                if (backPoints[j] == ConstantUtils.seemonster && buffObj.model.onSeeMonster != null)
                {
                    buffObj.model.onSeeMonster(buffObj);
                }
            }
        }
    }
    
    /// <summary>
    /// 急速时间缩放
    /// </summary>
    /// <returns></returns>
    public double hasteTimeScale () {
        double scale = 1F;
        
        // 急速
        double haste = pkg[GAttributeType.Haste];
        if (haste > 0)
        {
            scale *= (1 + haste / (1 + haste));
        }
        else
        {
            scale /= (1 - haste);
        }

        return scale;
    }

    /// <summary>
    /// 大招cd时间缩放
    /// </summary>
    /// <returns></returns>
    public double bisSkillTimeScale(SkillObj skillObj)
    {
        double scale = 1F;
        if (skillObj.model.skillConfig.title == 1)
        {
            scale -= pkg[GAttributeType.BigSkillCd];;
        }

        return scale;
    }
    
    public double hasteTimeScalePet () {
        double scale = 1F;

        if (petId == 0)
        {
            return scale;
        }
        
        // 急速
        double haste =  getPetCS(npcType).pkg[GAttributeType.Haste];
        
        var petQualityConfig = GPetQualityConfig.getG(petQuality);
        if (petQualityConfig == null)
        {
            return 1f;
        }
        
        haste *= petQualityConfig.inheritRate;
        
        if (haste > 0)
        {
            scale *= (1 + haste / (1 + haste));
        }
        else
        {
            scale /= (1 - haste);
        }

        return scale;
    }

    public void onDestory()
    {
        if (simpleAI != null)
        {
            simpleAI.onDestory();
            simpleAI = null;
        }

        battlePlayerEventDatas = null;
    }

    public bool isHaveChontrolState(float[] stateType)
    {

        bool isTure = false;
        for (int i = 0; i < stateType.Length; i++)
        {

            switch (stateType[i])
            {
                case 1:

                    if (dynamicData.controlState.dizziness != 0) isTure = true;
                    return isTure;
                  
                case 2:
                    
                    if (dynamicData.controlState.silence != 0) isTure = true;
                    return isTure;
                case 3:
                    
                    if (dynamicData.controlState.imprison != 0) isTure = true;
                    return isTure;
                case 4:
                    
                    if (dynamicData.controlState.wound != 0) isTure = true;
                    return isTure;
                case 5:
                    
                    if (dynamicData.controlState.inhibition != 0) isTure = true;
                    return isTure;
            }
         
        }
        
        return isTure;
        
    }
    
}