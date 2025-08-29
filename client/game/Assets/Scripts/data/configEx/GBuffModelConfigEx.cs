using ShineEngine;

public class GBuffModelConfigEx : IConfigEx
{
    public static SMap<int, float[]> createDamageBuffIDMap = new SMap<int, float[]>();

    public static SMap<int, float[]> changeSkillBuffIDMap = new SMap<int, float[]>();

    public void onInit()
    {
        var buffModelCfgs = GBuffModelConfig.getGDic();
        buffModelCfgs.forEach((id, cfg) =>
        {
            if (cfg.scriptsName == "createDamage")
            {
                float[] attr = new float[4];
                for (var i = 0; i < cfg.pointParam.Length; i += 2)
                {
                    float val = float.Parse(cfg.pointParam[i + 1]);
                    if (cfg.pointParam[i] == "all")
                    {
                        attr[GAttributeType.Physics - GAttributeType.Physics] = val;
                        attr[GAttributeType.Fire - GAttributeType.Physics] = val;
                        attr[GAttributeType.Ice - GAttributeType.Physics] = val;
                        attr[GAttributeType.Poison - GAttributeType.Physics] = val;
                        break;
                    }
                    else if (cfg.pointParam[i] == "physics")
                    {
                        attr[GAttributeType.Physics - GAttributeType.Physics] = val;
                    }
                    else if (cfg.pointParam[i] == "fire")
                    {
                        attr[GAttributeType.Fire - GAttributeType.Physics] = val;
                    }
                    else if (cfg.pointParam[i] == "ice")
                    {
                        attr[GAttributeType.Ice - GAttributeType.Physics] = val;
                    }
                    else if (cfg.pointParam[i] == "poison")
                    {
                        attr[GAttributeType.Poison - GAttributeType.Physics] = val;
                    }
                    else
                    {
                        Ctrl.errorLog("[GBuffModelConfigEx] createDamage解析失败！属性：" + cfg.pointParam[i]);
                        break;
                    }
                }

                createDamageBuffIDMap.put(id, attr);
            }
            else if (cfg.scriptsName == "changeSkill")
            {
                float[] attr = new float[4];
                for (var i = 0; i < cfg.pointParam.Length; i += 2)
                {
                    float val = float.Parse(cfg.pointParam[i + 1]);
                    if (cfg.pointParam[i] == "all")
                    {
                        attr[GAttributeType.Physics - GAttributeType.Physics] = val;
                        attr[GAttributeType.Fire - GAttributeType.Physics] = val;
                        attr[GAttributeType.Ice - GAttributeType.Physics] = val;
                        attr[GAttributeType.Poison - GAttributeType.Physics] = val;
                        break;
                    }
                    else if (cfg.pointParam[i] == "physics")
                    {
                        attr[GAttributeType.Physics - GAttributeType.Physics] = val;
                    }
                    else if (cfg.pointParam[i] == "fire")
                    {
                        attr[GAttributeType.Fire - GAttributeType.Physics] = val;
                    }
                    else if (cfg.pointParam[i] == "ice")
                    {
                        attr[GAttributeType.Ice - GAttributeType.Physics] = val;
                    }
                    else if (cfg.pointParam[i] == "poison")
                    {
                        attr[GAttributeType.Poison - GAttributeType.Physics] = val;
                    }
                }

                changeSkillBuffIDMap.put(id, attr);
            }
        });
    }
}

/// <summary>
/// buff来源
/// </summary>
public class EnumBuffOriginType
{
    public const int EquipmentType = 1; // 装备
    public const int RuneType = 2; //符石
    public const int EquipmentSuitType = 3; //套装
    public const int PetBattleSkillType = 4; // 宠物被动
    public const int GuildScienceType = 5; //工会
    public const int BattleSkillType = 6; //英雄被动
    public const int MonsterBattleSkillType = 7;// 敌方被动
    public const int armorType = 8;// 神灵被动
}