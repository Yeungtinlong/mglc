namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        /// <summary>
        /// 加血量
        /// </summary>
        /// <param name="buff"></param>
        private static void addHP(BuffObj buff)
        {
            if (!buff.conditionResult()) return;
            
            addHP_logic(buff);
        }
        
        private static void addHP(BuffObj buff,ref DamageInfo damageInfo, ChaState target)
        {
            if (!buff.conditionResult(damageInfo)) return;

            addHP_logic(buff,target);
        }
        
        private static TimelineObj addHP(BuffObj buff, SkillObj skill, TimelineObj timeline)
        {
            DamageInfo dInfo = new DamageInfo()
            {
                damageVal = new Damage()
                {
                    battleSkillId = skill.model.skillConfig.id,
                    buffDamageID = buff.model.id
                }
            };
            
            if (!buff.conditionResult(dInfo,skill)) return timeline;
            
            addHP_logic(buff);

            return timeline;
        }

        private static void addHP_logic(BuffObj buff,ChaState buffTarget = null)
        {
            ChaState cs = buff.carrier;
            var targetList = getTargetList(buff, buffTarget);
            int len = targetList.Count;
            for (int i = 0; i < len; i++)
            {
                if (!BattleUtils.isTargetValid(targetList[i])) continue;
                cs.addHp(buff, targetList[i]);
                addBackPointLog(cs,"addHp", "回血buff",buff,$"");
            }
            
            buff.activateOneTime();
        }

    }
    
    
}