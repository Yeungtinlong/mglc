namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        
        /// <summary>
        /// 加护盾--Occur
        /// </summary>
        /// <param name="buffObj"></param>
        /// <param name="args"></param>
        private static void addShield_Occur(BuffObj buffObj)
        {
            if (!buffObj.conditionResult()) return;
            
            addShield_logic(buffObj);
        }

        /// <summary>
        /// 加护盾--通用
        /// </summary>
        /// <param name="buff"></param>
        /// <param name="dInfo"></param>
        /// <param name="attacker"></param>
        private static void addShield_Common(BuffObj buff, ref DamageInfo dInfo, ChaState attacker)
        {
            if (!buff.conditionResult(dInfo)) return;
            
            addShield_logic(buff,attacker);
        }

        /// <summary>
        /// 加护盾--释放技能时
        /// </summary>
        /// <param name="buff"></param>
        /// <param name="skill"></param>
        /// <param name="timeline"></param>
        /// <returns></returns>
        public static TimelineObj addShield_Cast(BuffObj buff, SkillObj skill, TimelineObj timeline)
        {
            if (buff.carrier == null) return timeline;
            
            DamageInfo dInfo = new DamageInfo()
            {
                damageVal = new Damage()
                {
                    battleSkillId = skill.model.skillConfig.id,
                    buffDamageID = buff.model.id
                }
            };

            if ( buff.conditionResult(dInfo)==false)
            {
                return timeline;
            }
            
            addShield_logic(buff);

            return timeline;
        }
        
        /// <summary>
        /// 加护盾
        /// </summary>
        /// <param name="buffObj"></param>
        /// <param name="dmg"></param>
        public static void addShield_logic(BuffObj buffObj,ChaState buffTarget = null)
        {
            if (buffObj.carrier == null) return;

            ChaState cs = buffObj.carrier;
            
            var targetList = getTargetList(buffObj,buffTarget);

            foreach (var target in targetList)
            {
                if (!BattleUtils.isTargetValid(target)) continue;
                cs.addShield(buffObj.model.backPointParams, target, buffObj.model.damageOrigin,buffObj.model.id);
                addBackPointLog(target,"addShield", "添加护盾buff",buffObj,$"");
            }

            buffObj.activateOneTime();
        }
        
        /// <summary>
        /// 加护盾--tick
        /// </summary>
        /// <param name="buff"></param>
        public static void addShield_Tick(BuffObj buff)
        {
            if (buff.conditionResult() == false) return;
            
            ChaState cs = buff.carrier;
            var targetList = getTargetList(buff,null);

            foreach (var target in targetList)
            {
                if (!BattleUtils.isTargetValid(target)) continue;
                if (buff.model.id == GConstant.shieldReduceBuffId)
                {
                    target.addShield(buff.model.backPointParams,buff.model.id);
                }
                else
                {
                    target.addShield(buff.model.backPointParams, null, buff.model.damageOrigin,buff.model.id);
                }
                addBackPointLog(target,"addShield", "添加护盾buff",buff,$"");
            }
            
            
            
            buff.activateOneTime();
            
        }
    }
}