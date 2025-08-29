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
        /// 设置无敌时间
        /// </summary>
        /// <param name="buff"></param>
        public static void undead(BuffObj buff)
        {
            if (buff.conditionResult() == false || buff.duration < 1) return;
            
            var targetList = getTargetList(buff, null);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;

                target.onPlayEffectHandleEvent(0,"effects/Prefabs/buff_undead");
            
                target.immuneTime = buff.duration;
            }
            buff.activateOneTime();
        }

    }
    
}