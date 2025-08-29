using System;
using ShineEngine;



///<summary>
///游戏中运行的、角色身上存在的buff
///</summary>
public partial class BuffObj
{

    //buff生效次数
    public void activateOneTime()
    {
        if(activateCount == -1)
        {
            return;
        }

        if (activateCount > 0)
        {
            activateCount--;
        }

        if (activateCount == 0)
        {
            duration = 0;
        }
    }
    
    //回调点条件，如果为真，执行回调点逻辑
    public bool conditionResult(DamageInfo damg = null,SkillObj skill = null)
    {
        if (model.condition == null) return true;

        ChaState owerCs = carrier;

        bool isTrue = true;
        
        foreach (var condition in model.condition)
        {

            switch (condition.type)
            {
                case 1:
                    isTrue = CheckCondition1(condition, owerCs,damg,skill);
                    break;
                case 2:
                    isTrue = CheckCondition2(condition, owerCs,damg,skill);
                    break;
                case 3:
                    isTrue = CheckCondition3(condition, owerCs,damg,skill);
                    break;
                case 4:
                    isTrue = CheckCondition4(condition, owerCs,damg,skill);
                    break;
                case 5:
                    isTrue = CheckCondition5(condition, owerCs,damg,skill);
                    break;
                case 6:
                    isTrue = CheckCondition6(condition, owerCs,damg,skill);
                    break;
                case 7:
                    isTrue = CheckCondition7(condition, owerCs,damg,skill);
                    break;
                case 8:
                    isTrue = CheckCondition8(condition, owerCs,damg,skill);
                    break;
                case 9:
                    isTrue = CheckCondition9(condition, owerCs);
                    break;
                case 10:
                    isTrue = CheckCondition10(condition, owerCs);
                    break;
                default:
                    isTrue = false;
                    break;

            }

            if (!isTrue) return false;
        }


        return true;
    }
    
    private bool CheckCondition1(SkillConstion condition, ChaState owerCs,DamageInfo damg = null,SkillObj skill = null)
    {
        return condition.type == 1 && owerCs.property.resourece.EnoughConstion(condition, null, 0, 0, owerCs.sceneVariants().randomFloat());
    }

    private bool CheckCondition2(SkillConstion condition, ChaState owerCs,DamageInfo damg = null,SkillObj skill = null)
    {
        if (condition.isSelf == 1)
        {
            return owerCs.property.resourece.EnoughConstion(condition, null,
                owerCs.property.pkg[GAttributeType.Hp], 0,owerCs.sceneVariants().randomFloat());
        }
        else
        {
            ChaState otherObj = owerCs.sceneVariants()
                .getDistanceNearestTarget(owerCs);
            return owerCs.property.resourece.EnoughConstion(condition, otherObj.property.resourece,
                owerCs.property.pkg[GAttributeType.Hp],
                otherObj.property.pkg[GAttributeType.Hp],owerCs.sceneVariants().randomFloat());
        }    
    }
    
    private bool CheckCondition3(SkillConstion condition, ChaState owerCs,DamageInfo damg = null,SkillObj skill = null)
    {
        if (condition.isSelf == 1)
        {
            return owerCs.property.resourece.EnoughConstion(condition, null,
                owerCs.property.pkg[GAttributeType.Mp], 0,owerCs.sceneVariants().randomFloat());
        }
        else
        {
            ChaState otherObj = owerCs.sceneVariants()
                .getDistanceNearestTarget(owerCs);
            return owerCs.property.resourece.EnoughConstion(condition, otherObj.property.resourece,
                owerCs.property.pkg[GAttributeType.Mp],
                otherObj.property.pkg[GAttributeType.Mp],owerCs.sceneVariants().randomFloat());
        }
    }
    
    private bool CheckCondition4(SkillConstion condition, ChaState owerCs,DamageInfo damg = null,SkillObj skill = null)
    {
        if (condition.isSelf == 1)
        {
            if (condition.hpMin == 1)
            {
                //有护盾
                 return owerCs.property.resourece.shield > 0;
            }
            else
            {
                return owerCs.property.resourece.shield < 1;
            }
        }
        else
        {
            ChaState otherObj = owerCs.sceneVariants()
                .getDistanceNearestTarget(owerCs);

            if (otherObj != null)
            {
                if (condition.hpMin == 1)
                {
                    return otherObj.property.resourece.shield > 0;
                }
                else
                {
                    return otherObj.property.resourece.shield < 1;
                }
            }
            else
            {
                return false;
            }
        }
    }
    
    private bool CheckCondition5(SkillConstion condition, ChaState owerCs,DamageInfo damg = null,SkillObj skill = null)
    {
        int tmpSkillId = (int)Math.Round(condition.rate);
        if (damg != null)
        {
            if (damg.damageVal.battleSkillId > 0 && damg.damageVal.battleSkillId == tmpSkillId)
            {
                return true;
            }
            else
            {
                return false;
            }
        }
        else if (skill != null)
        {
            return skill.model.skillConfig.id > 0 &&  skill.model.skillConfig.id == tmpSkillId;
        }
        else
        {
            return false;
        } 
    }
    
    private bool CheckCondition6(SkillConstion condition, ChaState owerCs, DamageInfo damg = null,SkillObj skill = null)
    {
        if (damg == null) return false;
        bool isTrue = false;

        return isTrue;
    }
    
    private bool CheckCondition7(SkillConstion condition, ChaState owerCs,DamageInfo damg = null,SkillObj skill = null)
    {
        ChaState otherObj = owerCs.sceneVariants()
            .getDistanceNearestTarget(owerCs);

        if (otherObj != null)
        {
           return otherObj.isHaveChontrolState(condition.param);
        }
        else
        {
            return false;
        }
    }
    
    private bool CheckCondition8(SkillConstion condition, ChaState owerCs,DamageInfo damg = null,SkillObj skill = null)
    {
        if (owerCs != null && damg != null)
        {
            double maxHp = owerCs.property.pkg[GAttributeType.Hp];

            bool isHeal = damg.isHeal();
            if (!isHeal)
            {
                double damageVal = damg.DamageValue(isHeal);
                    
                if (condition.param[0] > 0)
                {
                    return damageVal < maxHp * condition.param[0];
                }
                else if(condition.param[1] > 0)
                {
                    return damageVal > maxHp * condition.param[1];
                }
            }
            else
            {
                return false;
            }

        }
        else
        {
            return false;
        }

        return false;
    }
    
    //tick 次数
    private bool CheckCondition9(SkillConstion condition, ChaState owerCs)
    {
        if (owerCs != null && this.model.tickTime > 0)
        {
            if (this.ticked == (int)condition.rate)
            {
                return true;
            }
        }

        return false;
    }
    
    private bool CheckCondition10(SkillConstion condition, ChaState owerCs)
    {
        if (owerCs != null && this.model.tickTime > 0 && this.ticked >= 1)
        {
            if (this.ticked % (int)condition.rate == 0)
            {
                return true;
            }
        }

        return false;
    }
}

