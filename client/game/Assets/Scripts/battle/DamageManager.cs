using System;
using System.Collections.Generic;
using ShineEngine;

///<summary>
///负责处理游戏中所有的DamageInfo
///</summary>
public partial class DamageManager : IManager
{
    private List<DamageInfo> damageInfos = new List<DamageInfo>();

#if UNITY_EDITOR
    public static bool isDebug = false;
#else
        public static bool isDebug = false;
#endif

    private List<ValueTuple<int, int>> cacheActionList = new List<ValueTuple<int, int>>();
    private List<int> cacheAttributeList = new List<int>();

    /// <summary>
    /// 获取 SceneVariants（去单利模式后使用）
    /// </summary>
    private SceneVariants sceneVariants;

    /// <summary>
    /// 战斗统计
    /// </summary>
    public List<BattleDamageStatsData> battleDamageStatsDatas;
    
    // Start is called before the first frame update
    public DamageManager(SceneVariants sceneVariants)
    {
        this.sceneVariants = sceneVariants;
    }



    public bool isPVP(ChaState a, ChaState b)
    {
        if (a == null || b == null)
        {
            return false;
        }
        
        if (a.configType == NPCType.hero && b.npcType == NPCType.hero
            || b.configType == NPCType.hero && a.npcType == NPCType.hero)
        {
            return true;
        }
        
        return false;
    }
    
    
    ///<summary>
    ///处理DamageInfo的流程，也就是整个游戏的伤害流程
    ///<param name="dInfo">要处理的damageInfo</param>
    ///<retrun>处理完之后返回出一个damageInfo，依照这个，给对应角色扣血处理</return>
    ///</summary>
    private void DealWithDamage(DamageInfo dInfo)
    {
        // 被攻击者
        ChaState defenderChaState = dInfo.defender;
        if (defenderChaState == null || defenderChaState.dynamicData.dead) return;

        // 攻击者
        ChaState attackerChaState = null;

        bool pvp = false;
        
        //先走一遍所有攻击者的onHit
        if (dInfo.attacker != null)
        {
            attackerChaState = dInfo.attacker;
            for (int i = 0; i < attackerChaState.buffs.Count; i++)
            {
                if (attackerChaState.buffs[i].model.onHit != null)
                {
                    attackerChaState.buffs[i].model.onHit(attackerChaState.buffs[i], ref dInfo, dInfo.defender);
                }
            }
        }

        //然后走一遍挨打者的beHurt
        for (int i = 0; i < defenderChaState.buffs.Count; i++)
        {
            if (defenderChaState.buffs[i].model.onBeHurt != null)
            {
                defenderChaState.buffs[i].model.onBeHurt(defenderChaState.buffs[i], ref dInfo, dInfo.attacker);
            }
        }

        // 攻击者属性包
        AttributePackage accterPk = dInfo.accterAG;
        // AttributePackage accterPk = dInfo.accterAG.clone();

        // string startMd5 = accterPk.getMD5();


        //合并影响技能的buff和技能产生的伤害
        cacheActionList.Clear();
        cacheAttributeList.Clear();
        handleMergeAttrPackage(dInfo, accterPk, ref cacheActionList);

        if (dInfo.isUseDamage)
        {
            cacheAttributeList.Add(accterPk.addAttribute(GAttributeType.Accurate, dInfo.damageVal.Accurate));
            cacheAttributeList.Add(accterPk.addAttribute(GAttributeType.Crit, dInfo.damageVal.Crit));

            if (dInfo.damageVal.isRecover)
            {
                dInfo.dphResultData = getAttributeDPH(accterPk, dInfo.defenderAG, dInfo.damageOrigin);
                dInfo.dphResultData.isRecover = true;
                dInfo.dphResultData.recoverHp = (int)dInfo.damageVal.hp * (1 + accterPk[GAttributeType.Treat]) *
                                                (1 + dInfo.defenderAG[GAttributeType.BeTreat]);
                dInfo.dphResultData.recoverMp = (int)dInfo.damageVal.mp;
                dInfo.dphResultData.shield = (int)dInfo.damageVal.shield;

                dInfo.dphResultData.isHitSucess = true;
                
                //wpl:恢复技能都不能暴击 2032.7.25 修改
                dInfo.dphResultData.isCrit = false;

            }
            else
            {
                dInfo.dphResultData = getAttributeDPH(accterPk, dInfo.defenderAG, dInfo.damageOrigin,pvp,dInfo);
            }
        }
        else
        {
            dInfo.dphResultData = getAttributeDPH(accterPk, dInfo.defenderAG, dInfo.damageOrigin,pvp);
        }

        // 显示伤害日志
        if (isDebug)
        {
            showDamageLog(dInfo, accterPk);
        }

        //if(dInfo.damageOrigin == 4 ) Ctrl.errorLog("连击====================");

        //if(dInfo.damageOrigin == 4 && dInfo.dphResultData.isHitSucess) Ctrl.errorLog("连击命中====================");
        // 攻击者命中回调点
        attackBackPoint(attackerChaState, dInfo);

        // 被攻击者命中回调点
        defenderBackPoint(defenderChaState, dInfo);

        // 是否治疗
        bool isHeal = dInfo.isHeal();
        if (!isHeal)
        {
            bool canbeKill = defenderChaState.CanBeKilledByDamageInfo(dInfo);

            if (canbeKill)
            {
                //如果角色可能被杀死，就会走OnKill和OnBeKilled，这个游戏里面没有免死金牌之类的技能，所以只要判断一次就好
                if (attackerChaState != null)
                {
                    ChaState attackerChaStateTemp = attackerChaState;
                    if (attackerChaState.npcType == NPCType.pet)
                    {
                        attackerChaStateTemp = attackerChaState.sceneVariants().getDistanceNearestTarget(attackerChaState);
                    }
                    
                    for (int i = 0; i < attackerChaStateTemp.buffs.Count; i++)
                    {
                        if (attackerChaStateTemp.buffs[i].model.onKill != null)
                        {
                            attackerChaStateTemp.buffs[i].model
                                .onKill(attackerChaStateTemp.buffs[i], ref dInfo, dInfo.defender);
                        }
                    }
                }

                for (int i = 0; i < defenderChaState.buffs.Count; i++)
                {
                    if (defenderChaState.buffs[i].model.onBeKilled != null)
                    {
                        defenderChaState.buffs[i].model
                            .onBeKilled(defenderChaState.buffs[i], ref dInfo, dInfo.attacker);
                    }
                }
            }
            else
            {
                if (dInfo.dphResultData.isCombo)
                {
                    DoDamage(dInfo.attacker, dInfo.defender, DamageOrgin.comboDamage,
                        new DamageInfoTag[] { DamageInfoTag.periodDamage,DamageInfoTag.directDamage });
                }
            }
        }

        //护盾相关
        bool isShield = false;

        //是否回蓝
        bool isMp = false;

        //最后根据结果处理：如果是治疗或者角色非无敌，才会对血量进行调整。
        double dVal = dInfo.DamageValue(isHeal);
        if (defenderChaState.immuneTime <= 0)
        {
            // 治疗
            if (isHeal)
            {
                if (defenderChaState.dynamicData.controlState.forbidHP)//禁止回血
                {
                    return;
                }
                // 生命/法力
                if (Math.Abs(dInfo.dphResultData.recoverHp) > 0 || Math.Abs(dInfo.dphResultData.recoverMp) > 0)
                {
                    // 暴击
                    if (dInfo.dphResultData.isCrit && Math.Abs(dInfo.dphResultData.recoverHp) > 0)
                    {
                        dInfo.dphResultData.recoverHp =
                            (int)(dInfo.dphResultData.recoverHp * (accterPk[GAttributeType.Crit] + 2));
                    }

                    if (Math.Abs(dInfo.dphResultData.recoverMp) > 0)
                    {
                        isMp = true;
                    }

                    defenderChaState.ModResource(
                        new SkillCastResouce(dInfo.dphResultData.recoverHp, dInfo.dphResultData.recoverMp), 1,
                        dInfo.damageVal.battleSkillId);
                    dVal = dInfo.dphResultData.recoverHp != 0
                        ? dInfo.dphResultData.recoverHp
                        : dInfo.dphResultData.recoverMp;
                }
                else if (Math.Abs(dInfo.dphResultData.shield) > 0) // 护盾
                {
                    // 暴击
                    if (dInfo.dphResultData.isCrit)
                    {
                        dInfo.dphResultData.shield =
                            (int)(dInfo.dphResultData.shield * (accterPk[GAttributeType.Crit] + 2));
                    }

                    defenderChaState.changeShield(dInfo.dphResultData.shield);
                    dVal = dInfo.dphResultData.shield;
                    isShield = true;
                }
            }
            else
            {
                if (defenderChaState.property.resourece.shield > 0)
                {
                    isShield = true;
                }

                defenderChaState.ModResource(new SkillCastResouce(dVal, 0), -1, dInfo.damageVal.battleSkillId);
                
                //然后走一遍挨打者的beHurtAfter
                for (int i = 0; i < defenderChaState.buffs.Count; i++)
                {
                    if (defenderChaState.buffs[i].model.onBeHurtAfter != null)
                    {
                        defenderChaState.buffs[i].model.onBeHurtAfter(defenderChaState.buffs[i], ref dInfo, dVal);
                    }
                }
                
                // 技能吸血
                if (attackerChaState != null)
                {
                    attackerChaState.skillSuck(dInfo, dVal);    
                }
            }

            defenderChaState.onBeHitHandleTypeEvent(new DamageState()
            {
                isHeal = isHeal, val = dVal, skillID = dInfo.damageVal.battleSkillId,
                isCrit = dInfo.dphResultData.isCrit, isDodge = dInfo.dphResultData.isDodge,
                isParry = dInfo.dphResultData.isParry, isShield = isShield,
                isMp = isMp,isCombo = dInfo.damageOrigin == DamageOrgin.comboDamage
            });
            

            if (dVal > 0)
            {
                handleDamageStat(dInfo, dVal);
            }
            //按游戏设计的规则跳数字，如果要有暴击，也可以丢在策划脚本函数
        }

        if (isDebug)
        {
            Ctrl.log(string.Format("战斗日志: <color=#ff0000>伤害包处理结果：</color> " +
                                   $"阵营：<color=#00ff00>{dInfo.defender.npcType}</color> "+
                                   $"单位id：<color=#00ff00>{dInfo.defender.unitId}</color> " +
                                   $"站位id：<color=#00ff00>{dInfo.defender.posStationIndex}</color> " +
                                   $"受到伤害：<color=#00ff00>{(isHeal ? 0 : dVal)}</color> "+
                                   $"受到治疗：<color=#00ff00>{dInfo.dphResultData.recoverHp}</color> "+
                                   $"受到加护盾：<color=#00ff00>{dInfo.dphResultData.shield}</color> " + 
                                   $"伤害来源：TimeLineId:<color=#ff0000>{dInfo.damageVal.timeLinePointID }</color> "+
                                   $"伤害来源：buffId:<color=#ff0000>{dInfo.damageVal.buffDamageID }</color> "));
        }


        //伤害流程走完，添加buff
        for (int i = 0; i < dInfo.addBuffs.Count; i++)
        {
            ChaState toCha = dInfo.addBuffs[i].target;
            ChaState toChaState = toCha.Equals(dInfo.attacker) ? attackerChaState : defenderChaState;

            if (toChaState != null && toChaState.dynamicData.dead == false)
            {
                toChaState.addBuff(dInfo.addBuffs[i]);
            }
        }

        foreach (var i in cacheAttributeList)
        {
            accterPk.removeAttribute(i);
        }

        foreach (var i in cacheActionList)
        {
            accterPk.removeAction(i.Item1, i.Item2);
        }

// #if UNITY_EDITOR || DEBUG
//         if (accterPk.getMD5() != startMd5)
//         {
//             Ctrl.errorLog("伤害包MD5校验失败，查错误：查问题！！！找王金亮");
//         }
// #endif
    }

    /// <summary>
    /// 处理属性合并
    /// </summary>
    /// <param name="dInfo"></param>
    /// <param name="attrPackage"></param>
    private static void handleMergeAttrPackage(DamageInfo dInfo, AttributePackage attrPackage,
        ref List<ValueTuple<int, int>> cacheActions)
    {
        float[] timelineDamage = null;
        if (dInfo.damageVal.timeLinePointID > 0)
        {
            timelineDamage = GBattleTimeLinePointConfigEx.createDamagePointIDMap[dInfo.damageVal.timeLinePointID];
        }

        float[] changeSkillBuff = new float[4];
        if (dInfo.damageVal.changeSkillBuffIDList != null && dInfo.damageVal.changeSkillBuffIDList.Count > 0)
        {
            dInfo.damageVal.changeSkillBuffIDList.forEach((int id) =>
            {
                var tmpVal = GBuffModelConfigEx.changeSkillBuffIDMap[id];
                for (var i = 0; i < changeSkillBuff.Length; i++)
                {
                    changeSkillBuff[i] += tmpVal[i];
                }
            });
        }
        
        //攻击-防御
        var physicsActionId = attrPackage.addAction(GAttributeType.Physics, 
            AttributePackage.EnumAttributesAction.ADD, 
            -dInfo.defender.pkg[GAttributeType.Def] * dInfo.defender.pkg[GAttributeType.DefRate]);
        cacheActions.Add(new ValueTuple<int, int>(GAttributeType.Physics, physicsActionId));

        if (timelineDamage != null)
        {
            for (var i = 0; i < timelineDamage.Length; i++)
            {
                //float tmpVal = timelineDamage[i] + changeSkillBuff[i];
                //技能buff对技能伤害的修改，从加法改为乘法
                float tmpVal = timelineDamage[i] * ( 1+ changeSkillBuff[i]);
                cacheActions.Add(new ValueTuple<int, int>(GAttributeType.Physics + i, attrPackage.addAction(
                    GAttributeType.Physics + i, AttributePackage.EnumAttributesAction.MUL,
                    tmpVal)));
            }
        }

        if (dInfo.damageVal.buffDamageID > 0)
        {
            var buffDamageAttr = GBuffModelConfigEx.createDamageBuffIDMap[dInfo.damageVal.buffDamageID];
            if (buffDamageAttr != null)
            {
                for (int i = 0; i < buffDamageAttr.Length; i++)
                {
                    cacheActions.Add(new ValueTuple<int, int>(GAttributeType.Physics + i, attrPackage.addAction(
                        GAttributeType.Physics + i, AttributePackage.EnumAttributesAction.MUL,
                        buffDamageAttr[i])));
                }
            }
        }
    }

    /// <summary>
    /// 显示伤害日志
    /// </summary>
    /// <param name="dInfo"></param>
    /// <param name="accterPk"></param>
    private static void showDamageLog(DamageInfo dInfo, AttributePackage accterPk)
    {
        string atkType = dInfo.damageOrigin == DamageOrgin.skillGeneralDamage ? "技能伤害" : "普攻";
        accterPk.showInfo("攻击者");
        dInfo.defenderAG.showInfo("被攻击者");
        var sb = StringBuilderPool.create();
        sb.AppendLine("");
        sb.AppendLine("结果：" + atkType);
        sb.AppendLine("火攻：" + dInfo.dphResultData.damageFire);
        sb.AppendLine("物攻：" + dInfo.dphResultData.damageValue);
        sb.AppendLine("冰攻：" + dInfo.dphResultData.damageIce);
        sb.AppendLine("毒攻：" + dInfo.dphResultData.damagePoison);
        sb.AppendLine("连击：" + dInfo.dphResultData.isCombo);
        sb.AppendLine("暴击：" + dInfo.dphResultData.isCrit);
        sb.AppendLine("闪避：" + dInfo.dphResultData.isDodge);
        sb.AppendLine("格挡：" + dInfo.dphResultData.isParry);
        sb.AppendLine("命中：" + dInfo.dphResultData.isHitSucess);
        sb.AppendLine("恢复：" + dInfo.dphResultData.isRecover);
        sb.AppendLine("回血：" + dInfo.dphResultData.recoverHp);
        sb.AppendLine("回蓝：" + dInfo.dphResultData.recoverMp);
        Ctrl.log(sb.ToString());
        StringBuilderPool.release(sb);
    }

    /// <summary>
    /// 攻击者回掉点
    /// </summary>
    /// <param name="attackerChaState"></param>
    /// <param name="dInfo"></param>
    public void attackBackPoint(ChaState attackerChaState, DamageInfo dInfo)
    {
        if (!dInfo.requireDoHurt()) return;

        if (attackerChaState != null)
        {
            for (int i = 0; i < attackerChaState.buffs.Count; i++)
            {
                if (dInfo.dphResultData.isHitSucess && (dInfo.damageOrigin == DamageOrgin.generalDamage || dInfo.damageOrigin == DamageOrgin.comboDamage) &&
                    attackerChaState.buffs[i].model.onHitSucess != null)
                {
                    attackerChaState.buffs[i].model.onHitSucess(attackerChaState.buffs[i], ref dInfo, dInfo.defender);
                }

                if (dInfo.dphResultData.isHitSucess && dInfo.damageOrigin == DamageOrgin.skillGeneralDamage &&
                    attackerChaState.buffs[i].model.onSkillHitSucess != null)
                {
                    attackerChaState.buffs[i].model
                        .onSkillHitSucess(attackerChaState.buffs[i], ref dInfo, dInfo.defender);
                }

                if (dInfo.dphResultData.isCrit && dInfo.damageOrigin == DamageOrgin.generalDamage &&
                    attackerChaState.buffs[i].model.onCrit != null)
                {
                    attackerChaState.buffs[i].model.onCrit(attackerChaState.buffs[i], ref dInfo, dInfo.defender);
                }

                if (dInfo.dphResultData.isCrit && dInfo.damageOrigin == DamageOrgin.skillGeneralDamage &&
                    attackerChaState.buffs[i].model.onSkillCrit != null)
                {
                    attackerChaState.buffs[i].model.onSkillCrit(attackerChaState.buffs[i], ref dInfo, dInfo.defender);
                }


                if (dInfo.dphResultData.isDodge && attackerChaState.buffs[i].model.onBeDodge != null)
                {
                    attackerChaState.buffs[i].model.onBeDodge(attackerChaState.buffs[i], ref dInfo, dInfo.defender);
                }

                if (dInfo.dphResultData.isParry && attackerChaState.buffs[i].model.onBeParry != null)
                {
                    attackerChaState.buffs[i].model.onBeParry(attackerChaState.buffs[i], ref dInfo, dInfo.defender);
                }

                if (dInfo.dphResultData.isCombo && attackerChaState.buffs[i].model.onCombo != null)
                {
                    attackerChaState.buffs[i].model.onCombo(attackerChaState.buffs[i], ref dInfo, dInfo.defender);
                }
            }
        }
    }

    /// <summary>
    /// 被攻击者回调点
    /// </summary>
    /// <param name="defenderChaState"></param>
    /// <param name="dInfo"></param>
    public void defenderBackPoint(ChaState defenderChaState, DamageInfo dInfo)
    {
        if (!dInfo.requireDoHurt()) return;

        for (int i = 0; i < defenderChaState.buffs.Count; i++)
        {
            if (dInfo.dphResultData.isHitSucess && dInfo.damageOrigin == DamageOrgin.generalDamage &&
                defenderChaState.buffs[i].model.onBeHitSucess != null)
            {
                defenderChaState.buffs[i].model.onBeHitSucess(defenderChaState.buffs[i], ref dInfo, dInfo.attacker);
            }
            
            if (dInfo.dphResultData.isHitSucess &&
                defenderChaState.buffs[i].model.onBeHitAllSucess != null)
            {
                defenderChaState.buffs[i].model.onBeHitAllSucess(defenderChaState.buffs[i], ref dInfo, dInfo.attacker);
            }


            if (dInfo.dphResultData.isCrit && defenderChaState.buffs[i].model.onBeCrit != null)
            {
                defenderChaState.buffs[i].model.onBeCrit(defenderChaState.buffs[i], ref dInfo, dInfo.attacker);
            }

            if (dInfo.dphResultData.isDodge && defenderChaState.buffs[i].model.onDodge != null)
            {
                defenderChaState.buffs[i].model.onDodge(defenderChaState.buffs[i], ref dInfo, dInfo.attacker);
            }

            if (dInfo.dphResultData.isParry && defenderChaState.buffs[i].model.onParry != null)
            {
                defenderChaState.buffs[i].model.onParry(defenderChaState.buffs[i], ref dInfo, dInfo.attacker);
            }

            if (dInfo.dphResultData.isCombo && defenderChaState.buffs[i].model.onBeCombo != null)
            {
                defenderChaState.buffs[i].model.onBeCombo(defenderChaState.buffs[i], ref dInfo, dInfo.attacker);
            }
        }
    }
    
    ///<summary>
    ///添加一个damageInfo
    ///<param name="attacker">攻击者，可以为null</param>
    ///<param name="target">挨打对象</param>
    ///<param name="damage">基础伤害值</param>
    ///<param name="damageDegree">伤害的角度</param>
    ///<param name="criticalRate">暴击率，0-1</param>
    ///<param name="tags">伤害信息类型</param>
    ///</summary>
    //public void DoDamage(ChaState attacker, GameObject target, Damage damage, float damageDegree, float criticalRate, DamageInfoTag[] tags){
    //    this.damageInfos.Add(new DamageInfo(
    //        attacker, target, damage, damageDegree, criticalRate, tags
    //    ));
    //}
    public void DoDamage(ChaState attacker, ChaState target, int damageOrigin_param, DamageInfoTag[] tags)
    {
        var damageInfo = new DamageInfo(
            attacker, target, damageOrigin_param, tags
        );
        // 设置近战/远战
        if (attacker != null)
        {
            damageInfo.unitRange = attacker.unitRange;
        }
        this.damageInfos.Add(damageInfo);
    }

    public void DoDamage(ChaState attacker, ChaState target, Damage damage, int damageOrigin_param,
        DamageInfoTag[] tags)
    {
        if (target == null)
        {
            // Ctrl.errorLog("伤害目标不能为空");
            return;
        }

        var damageInfo = new DamageInfo(
            attacker, target, damage, damageOrigin_param, tags
        );
        // 设置近战/远战
        if (attacker != null)
        {
            damageInfo.unitRange = attacker.unitRange;
        }
        this.damageInfos.Add(damageInfo);
    }

    public void onUpdate(float delay)
    {
        int i = 0;
        while (i < damageInfos.Count)
        {
            DealWithDamage(damageInfos[i]);
            damageInfos.RemoveAt(0);
        }
    }
    
    public void clear()
    {
        damageInfos.Clear();
    }

}

/// <summary>
/// 属性计算方式 TODO:修改到配置表
/// </summary>
/// 
//public class EnumAttrbuteMergeCalcType
//{
//    public const string mulValue = "mulValue"; //乘改变当前值
//    public const string addValue = "addValue"; //加改变当前值
//    public const string subValue = "subValue"; //减改变当前值
//    public const string mulMax = "mulMax"; //乘法最大值
//    public const string addMax = "addMax"; //加法最大值
//}