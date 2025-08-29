#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif
using ShineEngine;

namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        /// <summary>
        /// 复活--被杀死
        /// </summary>
        /// <param name="buff"></param>
        /// <param name="dInfo"></param>
        /// <param name="attacker"></param>
        private static void relife(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            ChaState cs = buff.carrier;
            if (cs == null)
            {
                Ctrl.errorLog("Buff 的携带者(carrier) == null, buffId:" + buff.model.id);
                return;
            }
            
            if (buff.conditionResult(dInfo) == false)
            {
                return;
            }
            
            var targetList = getTargetList(buff, attacker);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                
                target.onPlayEffectHandleEvent(0, "effects/Prefabs/ui_buffRelife");
                target.dynamicData.controlState.clearState();
                target.property.resourece.hp = 1;
                foreach (var buffid in buff.model.backPointParams)
                {
                    target.addBuff(int.Parse(buffid));
                }
                target.immuneTime = 0.5f;
            }

            buff.activateOneTime();
        }

    }
    
}