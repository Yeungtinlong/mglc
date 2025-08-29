namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        /// <summary>
        /// 回法力--tick
        /// </summary>
        /// <param name="buff"></param>
        public static void addMP(BuffObj buffObj)
        {
            if (buffObj.conditionResult() == false) return;
            
            addMP_logic(buffObj);
        }
        
        
        /// <summary>
        /// 回法力--攻击命中
        /// </summary>
        /// <param name="buffObj"></param>
        /// <param name="damageInfo"></param>
        /// <param name="target"></param>
        private static void addMP(BuffObj buffObj, ref DamageInfo damageInfo, ChaState target)
        {
            if (!buffObj.conditionResult(damageInfo)) return;

            addMP_logic(buffObj, target);
        }

        private static TimelineObj addMP(BuffObj buffObj, SkillObj skill, TimelineObj timeline)
        { 
            DamageInfo dInfo = new DamageInfo()
            {
                damageVal = new Damage()
                {
                    battleSkillId = skill.model.skillConfig.id,
                    buffDamageID = buffObj.model.id
                }
            };
            
            if (!buffObj.conditionResult(dInfo,skill)) return timeline;
            
            addMP_logic(buffObj);

            return timeline;
        }
        
        private static void addMP_logic(BuffObj buffObj,ChaState buffTarget = null)
        {
            ChaState cs = buffObj.carrier;
            
            var targetList = getTargetList(buffObj, buffTarget);
            int len = targetList.Count;
            for (int i = 0; i < len; i++)
            {
                if (!BattleUtils.isTargetValid(targetList[i])) continue;
                cs.addMp(buffObj.model.backPointParams, targetList[i], buffObj.model.damageOrigin, buffObj.model.id);
                addBackPointLog(cs,"addMp", "回蓝buff",buffObj,$"");
            }

            buffObj.activateOneTime();

        }

    }
    
    
}