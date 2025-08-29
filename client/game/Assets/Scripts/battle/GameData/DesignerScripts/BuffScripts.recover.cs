#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif

namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        private static void recover_tick(BuffObj buff)
        {
            var targetList = getTargetList(buff, null);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.resRecover();
            }
        }
        
        private static void recoverHP_combo(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            var targetList = getTargetList(buff, attacker);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.recoverHP_combo();
            }
            buff.activateOneTime();
        }
        
        private static void recoverHP_crit(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            var targetList = getTargetList(buff, attacker);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.recoverHP_crit();
            }
            buff.activateOneTime();
        }

        private static void recoverHP_parry(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            if (!buff.conditionResult()) return;
            
            var targetList = getTargetList(buff, attacker);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.recoverHP_parry();
            }
            buff.activateOneTime();
        }

        private static void recoverHP_dodge(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            if (!buff.conditionResult()) return;
            
            var targetList = getTargetList(buff, attacker);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.recoverHP_dodge();
            }
            buff.activateOneTime();
        }
        
        private static void recoverHP_kill(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            var targetList = getTargetList(buff, attacker);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.recoverHP_kill();
            }
            buff.activateOneTime();
        }

    }
    
}