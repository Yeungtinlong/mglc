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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"removeWound", removeWound},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"undead", undead},
            {"removeState",removeState}
        };

        public static Dictionary<string, BuffOnRemoved> onRemovedFunc = new Dictionary<string, BuffOnRemoved>()
        {
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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

        public static Dictionary<string, BuffOnCast> onCastFunc = new Dictionary<string, BuffOnCast>()
        {
            {"castNoConsumptionSkill", castNoConsumptionSkill_Cast},
            {"createDamage", createDamage_Skill},
            {"cancelSkillCD", cancelSkillCD},
            
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"removeState",removeState}
           
        };

        public static Dictionary<string, BuffOnHit> onHitFunc = new Dictionary<string, BuffOnHit>()
        {
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
            {"addSkillBuff", addSkillBuff},
            {"addState", addState},
            {"createDamage", createDamage},
            {"addBuff", addBuff},
            {"removeBuff", removeBuff},
            {"removeBuffById", removeBuffById},
            {"castNoConsumptionSkill", castNoConsumptionSkill},
            {"removeState",removeState}
        };

        public static Dictionary<string, BuffOnHitSucess> onHitSuccessFunc = new Dictionary<string, BuffOnHitSucess>()
        {
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
                {"addAttribute", addAttribute},
                {"addHP", addHP},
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
            };
        
        //只要受到伤害就会触发，包括间接和直接伤害
        public static Dictionary<string, BuffOnBeHitAllSucess> onBeHitSuccessAllFunc =
            new Dictionary<string, BuffOnBeHitAllSucess>()
            {
                {"addAttribute", addAttribute},
                {"addHP", addHP},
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
                {"addAttribute", addAttribute},
                {"addHP", addHP},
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
                {"addAttribute", addAttribute},
                {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
            {"addAttribute", addAttribute},
            {"addHP", addHP},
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
        }
    }
    
}