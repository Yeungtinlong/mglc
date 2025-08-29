#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif

namespace DesignerScripts
{
    public static partial class BuffScripts
    {
        /// <summary>
        /// 施加状态回调点
        /// </summary>
        /// <param name="buff"></param>
        private static void onCastAbnormalState(BuffObj buff)
        {
            if (buff.caster != null)
            {
                var caster = buff.caster;

                //触发回调点,施加异常状态
                for (var index = 0; index < caster.buffs.Count; index++)
                {
                    if (caster.buffs[index].model.onCastAbnormalState != null)
                    {
                        caster.buffs[index].model.onCastAbnormalState(caster.buffs[index]);
                    }
                }
            }
        }

        /// <summary>
        /// 获得状态回调点
        /// </summary>
        /// <param name="targetUnit"></param>
        public static void onHaveAbnormalState(ChaState targetUnit)
        {
            //触发回调点,获得异常状态
            for (var index = 0; index < targetUnit.buffs.Count; index++)
            {
                if (targetUnit.buffs[index].model.onHaveAbnormalState != null)
                {
                    targetUnit.buffs[index].model.onHaveAbnormalState(targetUnit.buffs[index]);
                }
            }
        }
        
        /// <summary>
        /// 设置眩晕效果
        /// </summary>
        /// <param name="buff"></param>
        private static void setDizziness(BuffObj buff,ChaState buffTarget)
        {
            var targetList = getTargetList(buff, buffTarget);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.dynamicData.controlState.setDizziness(buff.duration);
                onHaveAbnormalState(target);
                addBackPointLog(target,"setDizziness", "添加x眩晕buff",buff,$"");
            }
            
            onCastAbnormalState(buff);
        }
        

        /// <summary>
        /// 设置重伤效果
        /// </summary>
        /// <param name="buff"></param>
        public static void setWound_Occur(BuffObj buff,ChaState buffTarget)
        {
            var targetList = getTargetList(buff, buffTarget);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.dynamicData.controlState.setWound(buff.duration);
                onHaveAbnormalState(target);
                addBackPointLog(target,"setWound_Occur", "添加重伤buff",buff,$"");
            }
            onCastAbnormalState(buff);
        }
        
        /// <summary>
        /// 移除重伤效果
        /// </summary>
        /// <param name="buff"></param>
        public static void removeWound(BuffObj buff)
        {
            removeWound(buff, null);
        }
        
        /// <summary>
        /// 移除重伤效果
        /// </summary>
        /// <param name="buff"></param>
        public static void removeWound(BuffObj buff,ChaState buffTarget)
        {
            var targetList = getTargetList(buff, buffTarget);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.dynamicData.controlState.setWound(0);
            }
        }

        /// <summary>
        /// 设置禁锢效果
        /// </summary>
        /// <param name="buff"></param>
        private static void setImprison(BuffObj buff,ChaState buffTarget)
        {
            var targetList = getTargetList(buff, buffTarget);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.dynamicData.controlState.setImprison(buff.duration);
                onHaveAbnormalState(target);
                addBackPointLog(target,"setImprison", "添加禁锢buff",buff,$"");
            }
            onCastAbnormalState(buff);
        }

        /// <summary>
        /// 设置沉默效果
        /// </summary>
        /// <param name="buff"></param>
        /// <param name="a"></param>
        private static void setSilence(BuffObj buff,ChaState buffTarget)
        {
            var targetList = getTargetList(buff, buffTarget);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.dynamicData.controlState.setSilence(buff.duration);
                onHaveAbnormalState(target);
                addBackPointLog(target,"setSilence", "添加沉默buff",buff,$"");
            }
            onCastAbnormalState(buff);
        }

        /// <summary>
        /// 设置抑制效果
        /// </summary>
        /// <param name="buff"></param>
        /// <param name="a"></param>
        private static void setInhibition(BuffObj buff,ChaState buffTarget)
        {
            var targetList = getTargetList(buff, buffTarget);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.dynamicData.controlState.setInhibition(buff.duration);
                onHaveAbnormalState(target);
                addBackPointLog(target,"setInhibition", "添加抑制buff",buff,$"");
            }
            onCastAbnormalState(buff);
        }


        /// <summary>
        /// 设置免疫效果
        /// </summary>
        /// <param name="buff"></param>
        public static void setimmunityState(BuffObj buff, string immunityName,ChaState buffTarget)
        {
            var targetList = getTargetList(buff, buffTarget);
            int i = 0,len = targetList.Count;
            for (; i < len; i++)
            {
                var target = targetList[i];
                if (!BattleUtils.isTargetValid(target)) continue;
                target.dynamicData.controlState.setimmunityState(immunityName, buff.duration);
                addBackPointLog(target,"setimmunityState", $"添加{immunityName} buff",buff,$"");
            }
        }
        
    }
}