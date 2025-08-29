#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif

namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        private static void reduceDamage(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            if (buff.conditionResult(dInfo) == false) return;
            
            dInfo.reduceDamageVal(float.Parse(buff.model.backPointParams[0]));
            
            buff.activateOneTime();
        }


    }
    
}