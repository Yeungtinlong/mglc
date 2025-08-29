namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        //战斗中动态改变技能属性
        private static void addSkillBuff(BuffObj buff)
        {
            addSkillBuff_logic(buff,buff.conditionResult());
        }
        
        private static TimelineObj addSkillBuff(BuffObj buff, SkillObj skill, TimelineObj timeline)
        {
            DamageInfo dInfo = new DamageInfo()
            {
                damageVal = new Damage()
                {
                    battleSkillId = skill.model.skillConfig.id,
                    buffDamageID = buff.model.id
                }
            };
            addSkillBuff_logic(buff,buff.conditionResult(dInfo,skill));

            return timeline;
        }
        
        private static void addSkillBuff(BuffObj buff, ref DamageInfo damageInfo, ChaState target)
        {
            addSkillBuff_logic(buff,buff.conditionResult(damageInfo),target);
        }
        
        private static void addSkillBuff_logic(BuffObj buff,bool conditionResult,ChaState buffTarget = null)
        {
            var targetList = getTargetList(buff, buffTarget);
            int len = targetList.Count;
            for (int i = 0; i < len; i++)
            {
                if (!BattleUtils.isTargetValid(targetList[i])) continue;
                if (conditionResult == false)
                {
                    targetList[i].addSkillBuff(buff.model.backPointParams, false);
                }
                else
                {
                    targetList[i].addSkillBuff(buff.model.backPointParams, true);
                }
            }
            
            if (conditionResult == false)
            {
                buff.activateOneTime();
            }
        }
    }
}