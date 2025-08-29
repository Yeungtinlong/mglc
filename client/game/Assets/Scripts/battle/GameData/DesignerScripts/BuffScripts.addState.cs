namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        private static TimelineObj addState(BuffObj buff, SkillObj skill, TimelineObj timeline)
        {
            DamageInfo dInfo = new DamageInfo()
            {
                damageVal = new Damage()
                {
                    battleSkillId = skill.model.skillConfig.id,
                    buffDamageID = buff.model.id
                }
            };
            
            addState_logic(buff,dInfo,null);
            
            return timeline;
        }
        private static void addState(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            addState_logic(buff,dInfo,attacker);
        }

        public static void addState(BuffObj buff)
        {
            addState_logic(buff,null, null);
           
        }
        
        /// <summary>
        /// 添加角色状态
        /// </summary>
        /// <param name="buff"></param>
        /// <param name="a"></param>
        public static void addState_logic(BuffObj buff,DamageInfo dInfo = null,ChaState buffTarget = null)
        {
            if (buff.conditionResult(dInfo) == false) return;

            //if (backPointName.Length <= 1) backPointName = "Occur";
            
            // 眩晕
            if (buff.model.isDizziness())
            {
                setDizziness(buff,buffTarget);
            }
            else if (buff.model.isWound()) // 重伤
            {
                setWound_Occur(buff,buffTarget);
            }
            else if (buff.model.isImprison()) // 禁锢
            {
                setImprison(buff,buffTarget);
            }
            else if (buff.model.isSilence()) // 沉默
            {
                setSilence(buff,buffTarget);
            }
            else if (buff.model.isInhibition()) // 抑制
            {
                setInhibition(buff,buffTarget);
            }
            else if (buff.model.isImmunityDizziness()) // 免疫眩晕
            {
                setimmunityState(buff,ConstantUtils.immunityDizziness,buffTarget);
            }
            else if (buff.model.isImmunityWound())
            {
                setimmunityState(buff,ConstantUtils.immunityWound,buffTarget);
            }
            else if (buff.model.isImmunityImprison())
            {
                setimmunityState(buff,ConstantUtils.immunityImprison,buffTarget);

            }
            else if (buff.model.isImmunitySilence())
            {
                setimmunityState(buff,ConstantUtils.immunitySilence,buffTarget);

            }
            else if (buff.model.isImmunityInhibition())
            {
                setimmunityState(buff,ConstantUtils.immunityInhibition,buffTarget);
            }
            
            buff.activateOneTime();
        }

    }
    
    
}