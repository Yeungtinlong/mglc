using System;
using System.Collections.Generic;
using System.Linq;
using ShineEngine;

public class GAttributeConfigEx : IConfigEx
{
    public static Dictionary<string, int> attributeTypeDic = new Dictionary<string, int>();

    /** 基础属性*/
    public static int[] baseAttributeArr = new[] {GAttributeType.Hp};

    /** 次级属性*/
    public static int[] secondAttributeArr = new[]
    {
        GAttributeType.Crit, GAttributeType.Def, GAttributeType.Dodge,
        GAttributeType.Toughness
    };

    /** 赋能属性顺序 */
    public static int[] evolutionArr = new[]
    {
        GAttributeType.AllAtkUp, GAttributeType.AllDefUp, GAttributeType.Accurate, GAttributeType.HpUp,
        GAttributeType.Toughness, GAttributeType.Def,
    };

    /** 称号属性顺序 */
    public static int[] titleArrCfg = new[]
    {
        GAttributeType.HpUp, GAttributeType.MpUp, GAttributeType.PhysicsUp, GAttributeType.FireUp,
        GAttributeType.IceUp, GAttributeType.PoisonUp,
        GAttributeType.Haste, GAttributeType.Accurate, GAttributeType.Combo, GAttributeType.Crit,
        GAttributeType.Def, GAttributeType.Toughness,
        GAttributeType.Parry, GAttributeType.Dodge, GAttributeType.PhysicsDef, GAttributeType.FireDef,
        GAttributeType.IceDef, GAttributeType.PoisonDef
    };

    public static bool[] excludeAttrType = new[] {false, false, false, false, false, true, false, false, false, true};

    // 单位属性顺序
    // 移动速度 生命 攻击	防御	速度	暴击	暴击抵抗	命中	闪避	暴伤	暴伤加成	暴伤抵抗	造成最终伤害	增伤	减伤	治疗效果	受治疗效果	生命加成	攻击加成	防御加成
    public static int[] unitAttrArr = new[]
    {
        GAttributeType.MoveSpeed, GAttributeType.Hp, GAttributeType.Physics,
        GAttributeType.Def, GAttributeType.Haste, GAttributeType.Crit, GAttributeType.CritDef, GAttributeType.Accurate,
        GAttributeType.Dodge, GAttributeType.CritDamage, GAttributeType.CritDamageAdd, GAttributeType.CritDamageDef,
        GAttributeType.Damage, GAttributeType.DamageAdd, GAttributeType.DamageReduce, GAttributeType.Treat,
        GAttributeType.BeTreat, GAttributeType.HpUp, GAttributeType.PhysicsUp, GAttributeType.DefUp
    };

    // 单位显示属性
    public static int[] unitShowAttrArr = new[]
    {
        GAttributeType.Hp, GAttributeType.Physics, GAttributeType.Def,
        GAttributeType.Haste, GAttributeType.Crit, GAttributeType.CritDef, GAttributeType.Accurate,
        GAttributeType.Dodge, GAttributeType.CritDamageAdd, GAttributeType.CritDamageDef, GAttributeType.DamageAdd,
        GAttributeType.DamageReduce, GAttributeType.Treat, GAttributeType.BeTreat
    };

    // 单位基础属性
    public static int[] unitBaseAttrArr = new[]
        {GAttributeType.Hp, GAttributeType.Physics, GAttributeType.Def, GAttributeType.Haste};

    public static int[] unitSpecialAttrArr = new[]
    {
        GAttributeType.Crit, GAttributeType.CritDef,
        GAttributeType.Break, GAttributeType.BreakResist, 
        GAttributeType.Accurate, GAttributeType.Dodge, 
        GAttributeType.Block, GAttributeType.BlockThrough, 
        GAttributeType.CritDamageAdd, GAttributeType.CritDamageDef,
        GAttributeType.ShortDamageAdd, GAttributeType.ShortDamageReduce,
        GAttributeType.LongDamageAdd, GAttributeType.LongDamageReduce, 
        GAttributeType.DamageAdd, GAttributeType.DamageReduce, 
        GAttributeType.Treat, GAttributeType.Suck, 
        GAttributeType.BeTreat, GAttributeType.Wound,
        GAttributeType.ImmuneControl, GAttributeType.ControlResist,
        GAttributeType.Reflect, GAttributeType.BigSkillCd,
    };
    
    // 单位属性
    public static List<int> unitAttrList = new List<int>();

    // 单位显示属性
    public static List<int> unitShowAttrList = new List<int>();

    // 属性图标
    public static string[] attrIconArr =
        {"ui://qqeb7ivjbo8xeaaa46", "ui://qqeb7ivjbo8xeaaa45", "ui://qqeb7ivjbo8xeaaa44", "ui://qqeb7ivjbo8xeaaa47"};

    public void onInit()
    {
        AttributePackageTools.initConfig();

        var allAttributes = GAttributeConfig.getGDic();
        int len = allAttributes.Length;
        for (int i = 0; i < len; i++)
        {
            var attributeCfg = allAttributes[i];
            if (attributeCfg == null)
            {
                continue;
            }

            attributeTypeDic.Add(attributeCfg.name, attributeCfg.id);
        }

        unitAttrList = unitAttrArr.ToList();
        unitShowAttrList = unitShowAttrArr.ToList();
    }

    public static GAttributeConfig getByName(string name)
    {
        foreach (var attrConfig in GAttributeConfig.getGDic())
        {
            if (attrConfig != null && attrConfig.name == name) return attrConfig;
        }

        return null;
    }
}