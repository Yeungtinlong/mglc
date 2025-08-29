using System.Collections.Generic;

namespace DesignerScripts
{
    public static partial class BuffScripts
    {
        private static void removeBuffById(BuffObj buff)
        {
            ChaState cs = buff.carrier;
            if (buff.conditionResult() == false && cs == null)
                return;
            removeBuff1_logic(buff);
        }

        private static TimelineObj removeBuffById(BuffObj buff, SkillObj skill, TimelineObj timeline)
        {
            ChaState cs = buff.carrier;
            if (buff.conditionResult(null, skill) == false && cs == null)
                return timeline;
            removeBuff1_logic(buff);
            return timeline;
        }

        private static void removeBuffById(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            ChaState cs = buff.carrier;
            if (buff.conditionResult(dInfo, null) == false && cs == null)
                return;
            removeBuff1_logic(buff,attacker);
        }

        private static void removeBuff1_logic(BuffObj buff,ChaState attacker = null)
        {
            var tempList = new List<int>();
            
            var targetList = getTargetList(buff, attacker);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                
                tempList.Clear();
                int j = 0;
                int paramCount = buff.model.backPointParams.Length;
                for (; j < paramCount; j++)
                {
                    int tempbuffid = int.Parse(buff.model.backPointParams[j]);
                    int b = 0,bufflen = target.buffs.Count;
                    for (; b < bufflen; b++)
                    {
                        if (target.buffs[i].model.buffModelConfig.id == tempbuffid)
                        {
                            bool Have = false;
                            foreach (var tempId in tempList)
                            {
                                if (tempId == tempbuffid)
                                {
                                    Have = true;
                                    break;
                                }
                            }

                            if (!Have) tempList.Add(target.buffs[i].model.buffModelConfig.id);
                        }
                    }
                }
                
                for (int t = 0; t < tempList.Count; ++t)
                {
                    target.removeBuff(tempList[t]);
                }
            }

            buff.activateOneTime();
        }
    }
}