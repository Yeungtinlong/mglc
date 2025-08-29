using System.Collections.Generic;
using UnityEngine;

namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        //根据参数移除所有增益buff，或移除所有削弱buff
        private static void removeBuff(BuffObj buff)
        {
            ChaState cs = buff.carrier;
            if (buff.conditionResult() == false && cs == null)
                return;
            removeBuff_logic(buff);
        }

        private static TimelineObj removeBuff(BuffObj buff, SkillObj skill, TimelineObj timeline)
        {
            ChaState cs = buff.carrier;
            if (buff.conditionResult(null,skill) == false && cs == null)
                return timeline;
            removeBuff_logic(buff); return timeline;
        }

        private static void removeBuff(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            ChaState cs = buff.carrier;
            if (buff.conditionResult(dInfo,null) == false && cs == null)
                return;
            removeBuff_logic(buff,attacker);
        }

        private static void removeBuff_logic(BuffObj buff, ChaState attacker = null)
        {
            int removeBuffType = int.Parse(buff.model.backPointParams[0]);
            var tempList = new List<int>();

            
            var targetList = getTargetList(buff, attacker);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                
                tempList.Clear();
                int j = 0;
                int buffCount = target.buffs.Count;
                for (; j < buffCount; ++j)
                {
                    if (target.buffs[j].model.buffModelConfig.type == removeBuffType)
                    {
                        tempList.Add(target.buffs[j].model.buffModelConfig.id);
                    }
                }
                buffCount = tempList.Count;
                for (j = 0; j < buffCount;++j)
                {
                    target.removeBuff(tempList[j]);
                }
            }
                 
            buff.activateOneTime();
        }


    }
    
}