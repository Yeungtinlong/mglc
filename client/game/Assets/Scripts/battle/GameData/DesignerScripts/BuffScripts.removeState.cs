#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif

namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        private static void removeState(BuffObj buff)
        {
            ChaState cs = buff.carrier;
            if (buff.conditionResult() == false && cs == null)
                return;
            removeState_logic(buff);
        }
        
        private static void removeState(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            ChaState cs = buff.carrier;
            if (buff.conditionResult(dInfo, null) == false && cs == null)
                return;
            removeState_logic(buff,attacker);
        }
        private static TimelineObj removeState(BuffObj buff, SkillObj skill, TimelineObj timeline)
        {
            ChaState cs = buff.carrier;
            if (buff.conditionResult(null, skill) == false && cs == null)
                return timeline;
            removeState_logic(buff); return timeline;
        }

        public static void removeState_logic(BuffObj buff, ChaState buffTarget = null)
        {
            var targetList = getTargetList(buff, buffTarget);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;

                removeState(buff, target);
            }
        }

        public static void removeState(BuffObj buff,ChaState target)
        {

            switch (buff.model.backPointParams[0])
            {
                case "silence":
                    target.dynamicData.controlState.setSilence(0);
                    break;
                case "dizziness":
                    target.dynamicData.controlState.setDizziness(0);
                    break;
                case "imprison":
                    target.dynamicData.controlState.setImprison(0);
                    break;
                case "inhibition":
                    target.dynamicData.controlState.setInhibition(0);
                    break;
                case "wound":
                    target.dynamicData.controlState.setWound(0);
                    break;
                
            }
           
        }

    }
    
}