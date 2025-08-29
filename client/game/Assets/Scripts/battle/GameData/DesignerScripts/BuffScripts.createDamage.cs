using System;

namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        /// <summary>
        /// 伤害--tick
        /// </summary>
        /// <param name="buff"></param>
        private static void createDamage(BuffObj buff)
        {
            if (buff.caster == null || buff.carrier == null) return;
            
            if (buff.conditionResult() == false) return;
            
            // buff施加者
            ChaState casterCs = buff.caster;
            // buff携带者 
            ChaState carrierCs = buff.carrier;
            
            if (casterCs == null || carrierCs == null) return;
            
            if (buff.model.backPointParams.Length > 1)
            {
                Damage dg = new Damage();
                for (int i = 0; i < buff.model.backPointParams.Length; i += 2)
                {
                    dg.buffDamageID = buff.model.id;
                }

                int equipId = 0;
                int stoneId = 0;
                int[] buffOriginArr = buff.model.buffModelConfig.buffOrigin;
                if (buffOriginArr != null && buffOriginArr.Length == 2)
                {
                    if (buffOriginArr[0] == 1)
                    {
                        equipId = buffOriginArr[1];
                    }
                    else if (buffOriginArr[0] == 2)
                    {
                        stoneId = buffOriginArr[1];
                    }
                }

                dg.equipId = equipId;
                dg.stoneId = stoneId;
                dg.buffDamageID = buff.model.id;
                
                createDamage_logic(buff, dg);
            }
        }
        private static void createDamage(BuffObj buff, ref DamageInfo damageInfo, ChaState target)
        {
            
            if (buff.carrier == null || buff.caster == null) return;
            
            if (buff.conditionResult(damageInfo) == false) return;
            
            if (buff.model.backPointParams.Length > 1)
            {
                Damage dg = new Damage();
                for (int i = 0; i < buff.model.backPointParams.Length; i += 2)
                {
                    dg.buffDamageID = buff.model.id;
                }

                createDamage_logic(buff, dg,target);
            }
        }
        

        public static void onAddShieldCreateDamage(BuffObj buff)
        {
            if (buff.carrier == null) return;
            
            if (buff.conditionResult() == false) return;
            
            // buff携带者 
            ChaState carrierCs = buff.carrier;
            
            if (carrierCs == null) return;
            
            if (buff.model.backPointParams.Length > 1)
            {
                Damage dg = new Damage();
                for (int i = 0; i < buff.model.backPointParams.Length; i += 2)
                {
                    dg.buffDamageID = buff.model.id;
                }

                createDamage_logic(buff, dg);
            }
        }
        
        /// <summary>
        /// 伤害--技能释放时
        /// </summary>
        /// <param name="buff"></param>
        /// <param name="skill"></param>
        /// <param name="timeline"></param>
        /// <returns></returns>
        public static TimelineObj createDamage_Skill(BuffObj buff, SkillObj skill, TimelineObj timeline)
        {
            if (buff.carrier == null) return timeline;
            
            ChaState cs = buff.carrier;
            if (cs == null) return timeline;
            
            // 判断是否满足条件
            DamageInfo dInfo = new DamageInfo()
            {
                damageVal = new Damage()
                {
                    battleSkillId = skill.model.skillConfig.id,
                    buffDamageID = buff.model.id
                }
            };
            if (buff.conditionResult(dInfo))
            {
                Damage dg = new Damage();
                dg.buffDamageID = buff.model.id;
                createDamage_logic(buff, dg);
            }
            
            return timeline;
        }


        public static void createDamage_logic(BuffObj buff, Damage damage,ChaState buffTarget = null)
        {
            ChaState cs = buff.carrier;
            
            var targetList = getTargetList(buff, buffTarget);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                //附带参数攻击
                cs.sceneVariants().createDamage(cs,
                    target,
                    damage,
                    buff.model.buffModelConfig.damageOrigin,
                    new DamageInfoTag[] {DamageInfoTag.periodDamage,});
            }

            buff.activateOneTime();
        }
    }
}