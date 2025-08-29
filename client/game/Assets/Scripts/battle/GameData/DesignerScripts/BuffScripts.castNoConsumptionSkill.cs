using System;

namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        private static void castNoConsumptionSkill(BuffObj buff)
        {
            if (buff.conditionResult() == false) return;

            castNoConsumptionSkill_logic(buff);
        }
        
        /// <summary>
        /// 释放无消耗技能--释放技能时
        /// </summary>
        /// <param name="buff"></param>
        /// <param name="skill"></param>
        /// <param name="timeline"></param>
        /// <returns></returns>
        public static TimelineObj castNoConsumptionSkill_Cast(BuffObj buff, SkillObj skill, TimelineObj timeline) {
            ChaState cs = buff.carrier;
            if (cs == null) return timeline;
            
            DamageInfo dInfo = new DamageInfo()
            {
                damageVal = new Damage()
                {
                    battleSkillId = skill.model.skillConfig.id,
                    buffDamageID = buff.model.id
                }
            };

            castNoConsumptionSkill_logic(buff);
            
            return timeline;
        }
        
        
        private static void castNoConsumptionSkill(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            if (buff.conditionResult(dInfo) == false) return;

            castNoConsumptionSkill_logic(buff,attacker);
        }
        
        private static void castNoConsumptionSkill_logic(BuffObj buff,ChaState buffTarget = null)
        {
            var targetList = getTargetList(buff, buffTarget);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.castSkillNoCom(Convert.ToInt32(buff.model.backPointParams[0]));
            }

            buff.activateOneTime();
        }

    }
    
}