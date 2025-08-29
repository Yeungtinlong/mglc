namespace DesignerScripts
{
    public  static partial class BuffScripts
    {
        private static void addAttribute(BuffObj buff)
        {
            if (buff.conditionResult() == false) return;

            attributeAdd_logic(buff);
        }

        private static TimelineObj addAttribute(BuffObj buff, SkillObj skill, TimelineObj timeline)
        {
            DamageInfo dInfo = new DamageInfo()
            {
                damageVal = new Damage()
                {
                    battleSkillId = skill.model.skillConfig.id,
                    buffDamageID = buff.model.id
                }
            };
            
            if (buff.conditionResult(dInfo,skill) == false) return timeline;

            attributeAdd_logic(buff);
            
            return timeline;
        }
        
        private static void addAttribute(BuffObj buff, ref DamageInfo damageInfo, ChaState target)
        {
            if (buff.conditionResult(damageInfo) == false) return;

            attributeAdd_logic(buff,target);
        }

        private static void attributeAdd_logic(BuffObj buff, ChaState buffTarget = null)
        {
            buff.activateOneTime();
            
            int attrType = AttributeChangePackage.getAttributeType(buff.model.backPointParams[1]);
            var attrValue = float.Parse(buff.model.backPointParams[2]) / 100 + 1;
            
            var targetList = getTargetList(buff, buffTarget);
            foreach (var target in targetList)
            {
                if (!BattleUtils.isTargetValid(target)) continue;
                var oldAttr = target.pkg[attrType];
                target.pkg.addAction(attrType, AttributePackage.EnumAttributesAction.MUL, attrValue);
                int i = 0;
                for (; i < target.mainAttrs.Length; i++)
                {
                    if (target.mainAttrs[i] == attrType)
                    {
                        target.mainAttrChangeFlag = true;
                        break;
                    }
                }
                
                addBackPointLog(target,"tick", "加属性",buff,$"属性类型：{buff.model.backPointParams[1]} 属性值变化前：{oldAttr} 属性变化后值:{target.pkg[attrType]}");
            }
        }

    }
    
    
}