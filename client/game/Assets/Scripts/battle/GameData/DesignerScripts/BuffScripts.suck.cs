#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif

namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        /// <summary>
        /// 吸血
        /// </summary>
        /// <param name="buff"></param>
        /// <param name="damageInfo"></param>
        /// <param name="val">伤害值</param>
        private static void onBeHurtAfterSuck(BuffObj buff, ref DamageInfo damageInfo, double val)
        {
            if (buff.carrier == null || buff.caster == null) return;
        }
    }
    
}