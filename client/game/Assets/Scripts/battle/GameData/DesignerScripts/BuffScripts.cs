using System;
using ShineEngine;
using System.Collections;
using System.Collections.Generic;
#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif


namespace DesignerScripts
{
    ///<summary>
    ///buff的效果
    ///</summary>
    public static partial class BuffScripts
    {
        public static Dictionary<string, BuffOnOccur> onOccurFunc = new Dictionary<string, BuffOnOccur>()
        {
            {"addShield", addShield_Occur},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"setUnitResourece", setUnitResourece},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"removeWound", removeWound},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"undead", undead},
            {"removeShield",removeShield},
            {"removeState",removeState}
        };

        public static Dictionary<string, BuffOnRemoved> onRemovedFunc = new Dictionary<string, BuffOnRemoved>()
        {
            {"addShield", addShield_Occur},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"removeWound", removeWound},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        public static Dictionary<string, BuffOnTick> onTickFunc = new Dictionary<string, BuffOnTick>()
        {
          
            {"recover", recover_tick}, //自身属性恢复都走这个
            {"addShield", addShield_Tick},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"removeWound", removeWound},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeShield",removeShield},
            {"removeState",removeState}
        };

        public static Dictionary<string, BuffOnCast> onCastFunc = new Dictionary<string, BuffOnCast>()
        {
            {"addShield", addShield_Cast},
            {"castNoConsumptionSkill", castNoConsumptionSkill_Cast},
            {"createDamage", createDamage_Skill},
            {"cancelSkillCD", cancelSkillCD},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"removeState",removeState}
           
        };

        public static Dictionary<string, BuffOnHit> onHitFunc = new Dictionary<string, BuffOnHit>()
        {
            {"addShield", addShield_Common},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        public static Dictionary<string, BuffOnBeHurt> beHurtFunc = new Dictionary<string, BuffOnBeHurt>()
        {
            {"addShield", addShield_Common},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        public static Dictionary<string, BuffOnKill> onKillFunc = new Dictionary<string, BuffOnKill>()
        {
            {"recoverKill", recoverHP_kill},
            
            {"addShield", addShield_Common},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        public static Dictionary<string, BuffOnBeKilled> beKilledFunc = new Dictionary<string, BuffOnBeKilled>()
        {
            {"addShield", addShield_Common},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"relife", relife},
            {"removeState",removeState}
        };

        public static Dictionary<string, BuffOnHitSucess> onHitSuccessFunc = new Dictionary<string, BuffOnHitSucess>()
        {
            {"addShield", addShield_Common},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        //只有受到普攻会触发
        public static Dictionary<string, BuffOnBeHitSucess> onBeHitSuccessFunc =
            new Dictionary<string, BuffOnBeHitSucess>()
            {
                {"addShield", addShield_Common},
                {"addAttribute", addAttribute},
                {"addHP", addHP},
                {"addMP", addMP},
                {"addSkillBuff", addSkillBuff},
                {"addState", addState},
                {"createDamage", createDamage},
                {"addBuff", addBuff},
                {"removeBuff", removeBuff},
                {"removeBuffById", removeBuffById},
                {"castNoConsumptionSkill", castNoConsumptionSkill},
                {"removeState",removeState}
            };
        
        // 被命中产生伤害后
        public static Dictionary<string, BuffOnBeHurtAfter> beHurtAfterFunc =
            new ()
            {
                {"reflectDamage", onBeHurtAfterReflect}, // 反伤
            };
        
        //只要受到伤害就会触发，包括间接和直接伤害
        public static Dictionary<string, BuffOnBeHitAllSucess> onBeHitSuccessAllFunc =
            new Dictionary<string, BuffOnBeHitAllSucess>()
            {
                {"addShield", addShield_Common},
                {"addAttribute", addAttribute},
                {"addHP", addHP},
                {"addMP", addMP},
                {"addSkillBuff", addSkillBuff},
                {"addState", addState},
                {"createDamage", createDamage},
                {"addBuff", addBuff},
                {"removeBuff", removeBuff},
                {"removeBuffById", removeBuffById},
                {"castNoConsumptionSkill", castNoConsumptionSkill},
                {"reduceDamage", reduceDamage},
                {"removeState",removeState}
            };

        public static Dictionary<string, BuffOnHitSucess> onSkillHitSuccessFunc =
            new Dictionary<string, BuffOnHitSucess>()
            {
                {"addShield", addShield_Common},
                {"addAttribute", addAttribute},
                {"addHP", addHP},
                {"addMP", addMP},
                {"addSkillBuff", addSkillBuff},
                {"addState", addState},
                {"createDamage", createDamage},
                {"addBuff", addBuff},
                {"removeBuff", removeBuff},
                {"removeBuffById", removeBuffById},
                {"castNoConsumptionSkill", castNoConsumptionSkill},
                {"removeState",removeState}
            };

        public static Dictionary<string, BuffOnBeHitSucess> onBeSkillHitSuccessFunc =
            new Dictionary<string, BuffOnBeHitSucess>()
            {
                {"addShield", addShield_Common},
                {"addAttribute", addAttribute},
                {"addHP", addHP},
                {"addMP", addMP},
                {"addSkillBuff", addSkillBuff},
                {"addState", addState},
                {"createDamage", createDamage},
                {"addBuff", addBuff},
                {"removeBuff", removeBuff},
                {"removeBuffById", removeBuffById},
                {"castNoConsumptionSkill", castNoConsumptionSkill},
                {"removeState",removeState}
            };

        public static Dictionary<string, BuffOnCrit> onCritFunc = new Dictionary<string, BuffOnCrit>()
        {
            {"recoverCrit", recoverHP_crit},
            
            {"addShield", addShield_Common},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        public static Dictionary<string, BuffOnCrit> onSkillCritFunc = new Dictionary<string, BuffOnCrit>()
        {
          
            {"recoverCrit", recoverHP_crit},

            {"addShield", addShield_Common},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };


        public static Dictionary<string, BuffOnBeCrit> onBeCritFunc = new Dictionary<string, BuffOnBeCrit>()
        {
            {"addShield", addShield_Common},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        // 闪避时
        public static Dictionary<string, BuffOnDodge> onDodgeFunc = new Dictionary<string, BuffOnDodge>()
        {
            {"recoverDodge", recoverHP_dodge},
            
            {"addShield", addShield_Common},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        // 被闪避时
        public static Dictionary<string, BuffOnBeDodge> onBeDodgeFunc = new Dictionary<string, BuffOnBeDodge>()
        {
            {"addShield", addShield_Common},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        // 格挡时
        public static Dictionary<string, BuffOnParry> onParryFunc = new Dictionary<string, BuffOnParry>()
        {
            {"recoverParry", recoverHP_parry},
            
            {"addShield", addShield_Common},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
            
        };

        // 被格挡时
        public static Dictionary<string, BuffOnBeParry> onBeParryFunc = new Dictionary<string, BuffOnBeParry>()
        {
            {"addShield", addShield_Common},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        // 连击时
        public static Dictionary<string, BuffOnCombo> onComboFunc = new Dictionary<string, BuffOnCombo>()
        {
           
            {"recoverCombo", recoverHP_combo},
            
            {"addShield", addShield_Common},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        // 被连击时
        public static Dictionary<string, BuffOnBeCombo> onBeComboFunc = new Dictionary<string, BuffOnBeCombo>()
        {
            {"addShield", addShield_Common},
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        public static Dictionary<string, BuffOnAddShield> onAddShieldFunc = new Dictionary<string, BuffOnAddShield>()
        {
            {"createDamage", onAddShieldCreateDamage},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        public static Dictionary<string, BuffOnHasShield> onHasShieldFunc = new Dictionary<string, BuffOnHasShield>()
        {
            //TODO createDamage
            {"addShield", addShield_Occur},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        // 看见怪物时
        public static Dictionary<string, BuffOnSeeMonster> onSeeMonsterFunc = new Dictionary<string, BuffOnSeeMonster>()
        {
            {"addShield", addShield_Occur},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };
        
        //获得治疗时(生命属性恢复不算)
        public static Dictionary<string, BuffOnTreatment> onTreatmentFunc = new Dictionary<string, BuffOnTreatment>()
        {
            {"addShield", addShield_Occur},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };
        
        //获得异常状态时
        public static Dictionary<string, BuffOnHaveAbnormalState> onHaveAbnormalStateFunc = new Dictionary<string, BuffOnHaveAbnormalState>()
        {
            {"addShield", addShield_Occur},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };
        
        //获得增益buff时
        public static Dictionary<string, BuffOnHaveBuff> onHaveGoodBuffFunc = new Dictionary<string, BuffOnHaveBuff>()
        {
            {"addShield", addShield_Occur},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };
        
        //获得减益buff时
        public static Dictionary<string, BuffOnHaveDebuff> onHaveDebuffFunc = new Dictionary<string, BuffOnHaveDebuff>()
        {
            {"addShield", addShield_Occur},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };
        
        //施加异常状态时 (给目标施加，给自己施加都算)
        public static Dictionary<string, BuffOnCastAbnormalState> onCastAbnormalStateFunc = new Dictionary<string, BuffOnCastAbnormalState>()
        {
            {"addShield", addShield_Occur},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };
        //施加增益buff时 (给目标施加，给自己施加都算)
        public static Dictionary<string, BuffOnCastBuff> onCastGoodBuffFunc = new Dictionary<string, BuffOnCastBuff>()
        {
            {"addShield", addShield_Occur},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };
        //施加减益buff时 (给目标施加，给自己施加都算)
        public static Dictionary<string, BuffOnCastDebuff> onCastDebuffFunc = new Dictionary<string, BuffOnCastDebuff>()
        {
            {"addShield", addShield_Occur},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addMP", addMP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };
        
        
        
        public static void addBackPointLog(ChaState target,string backPoint,string effect,BuffObj buff,string tishi)
        {
#if  UNITY_EDITOR
            if (DamageManager.isDebug)
            {
                string sb = string.Format(
                    "战斗日志: 触发buff效果: 阵营： <color=#ff0000>{0}</color>  单位id: <color=#ff0000>{1}</color> ,站位id: <color=#ff0000>{2}</color>   <color=#ff0000>{3}</color>   <color=#00ff00>{4}</color> buffid:<color=#ffff00>{5}</color> {6}\n <color=#00ffff>{7}</color>",
                    target.npcType, target.unitId,target.posStationIndex,backPoint, effect, buff.model.buffModelConfig.id,buff.model.buffModelConfig.describe,tishi);
                Ctrl.log(sb);
            }
#endif
        }
      
    }
    
}