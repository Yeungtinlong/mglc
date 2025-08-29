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
        /// 反伤
        /// </summary>
        /// <param name="buff"></param>
        /// <param name="damageInfo"></param>
        /// <param name="val">伤害值</param>
        private static void onBeHurtAfterReflect(BuffObj buff, ref DamageInfo damageInfo, double val)
        {
            if (buff.carrier == null || buff.caster == null) return;
            
            if (!buff.conditionResult(damageInfo)) return;
            
            // buff携带者 
            ChaState carrierCs = buff.carrier;
            if (carrierCs == null) return;

            var reflectRate = carrierCs.pkg[GAttributeType.Reflect];
            if (reflectRate <= 0) return;

            val *= reflectRate;
            
            ChaState targetObj = damageInfo.attacker;
            targetObj.reflectDamage(val);
        }
    }
    
}