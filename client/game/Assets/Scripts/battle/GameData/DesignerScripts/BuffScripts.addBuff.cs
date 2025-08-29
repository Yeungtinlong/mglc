using ShineEngine;

namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        /// <summary>
        /// 添加buff--击杀目标
        /// </summary>
        /// <param name="buff"></param>
        /// <param name="dInfo"></param>
        /// <param name="attacker"></param>
        private static void addBuff(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            ChaState cs = buff.carrier;
            if (cs == null)
            {
                Ctrl.errorLog("Buff 的携带者(carrier) == null, buffId:" + buff.model.id);
                return;
            }
            addBuff_logic(buff,buff.conditionResult(dInfo),attacker);
        }

        private static void addBuff(BuffObj buff)
        {
            addBuff_logic(buff,buff.conditionResult());
        }
        
        private static TimelineObj addBuff(BuffObj buff, SkillObj skill, TimelineObj timeline)
        {
            DamageInfo dInfo = new DamageInfo()
            {
                damageVal = new Damage()
                {
                    battleSkillId = skill.model.skillConfig.id,
                    buffDamageID = buff.model.id
                }
            };
            
            addBuff_logic(buff,buff.conditionResult(dInfo,skill));
            return timeline;
        }
        
        
        
        private static void addBuff_logic(BuffObj buff,bool conditionResult,ChaState buffTarget = null)
        {
            var targetList = getTargetList(buff, buffTarget);
            if (conditionResult == false)
            {
                int retVal = buff.needRemoveBuff(false);
                if (retVal == 1)
                {
                    //移除自己的buff
                    if (buff.model.buffModelConfig.pointParam.Length > 0)
                    {
                        for (var i = 0; i < buff.model.buffModelConfig.pointParam.Length; i++)
                        {
                            int buffId = int.Parse(buff.model.buffModelConfig.pointParam[i]);
                            GBuffModelConfig buffModelConfig = GBuffModelConfig.getG(buffId);
                            if (buffModelConfig == null)
                            {
                                Ctrl.errorLog("找不到 GBuffModelConfig 配置 key:" + buffId);
                            }
                            if (buffModelConfig.scriptsName == "addSkillBuffLabelAttribute" ||
                                buffModelConfig.scriptsName == "addSkillBuff")
                            {
                                int j;
                                for (j = 0; j < targetList.Count; j++)
                                {
                                    if (!BattleUtils.isTargetValid(targetList[j])) continue;
                                    targetList[j].addSkillBuff(buffId, false);
                                    
                                    addBackPointLog(targetList[j],"addSkillBuff", "添加技能buff",buff,$"");
                                }
                            }
                            else
                            {
                                int j;
                                for (j = 0; j < targetList.Count; j++)
                                {
                                    if (!BattleUtils.isTargetValid(targetList[j])) continue;
                                    targetList[j].removeBuff(buffId);
                                    addBackPointLog(targetList[j],"removeBuff", "移除技能buff",buff,$"");
                                }
                            }
                        }
                    }
                }
        
                return;
            }
            
        
            if (buff.model.backPointParams.Length > 0)
            {
                for (var i = 0; i < buff.model.backPointParams.Length; i++)
                {
                    var buffID = int.Parse(buff.model.backPointParams[i]);
        
                    GBuffModelConfig buffModelConfig = GBuffModelConfig.getG(buffID);
                    if (buffModelConfig == null)
                    {
                        Ctrl.errorLog("找不到 GBuffModelConfig 配置 key:" + buffID);
                    }
                    if (buffModelConfig.scriptsName == "addSkillBuffLabelAttribute" ||
                        buffModelConfig.scriptsName == "addSkillBuff")
                    {
                        int j;
                        for (j = 0; j < targetList.Count; j++)
                        {
                            if (!BattleUtils.isTargetValid(targetList[j])) continue;
                            targetList[j].addSkillBuff(buffID);
                            addBackPointLog(targetList[j],"addSkillBuff", "添加技能buff",buff,$"");
                        }
                        
                    }
                    else
                    {
                        int j;
                        for (j = 0; j < targetList.Count; j++)
                        {
                            if (!BattleUtils.isTargetValid(targetList[j])) continue;
                            targetList[j].addBuff(buffID,buff.carrier);
                            addBackPointLog(targetList[j],"addBuff", "加buff",buff,$"");
                        }
                    }
                }
                buff.activateOneTime();
            }
        }

    }
    
}