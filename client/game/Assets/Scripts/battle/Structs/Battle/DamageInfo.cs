using System.Collections;
using System.Collections.Generic;
using ShineEngine;


///<summary>
///游戏中任何一次伤害、治疗等逻辑，都会产生一条damageInfo，由此开始正常的伤害流程，而不是直接改写hp
///值得一提的是，在类似“攻击时产生额外一次伤害”这种效果中，额外一次伤害也应该是一个damageInfo。
///</summary>
public class DamageInfo
{
    ///<summary>
    ///造成伤害的攻击者，当然可以是null的
    ///</summary>
    public ChaState attacker;

    ///<summary>
    ///造成攻击伤害的受击者，这个必须有
    ///</summary>
    public ChaState defender;

    ///<summary>
    ///这次伤害的类型Tag，这个会被用于buff相关的逻辑，是一个极其重要的信息
    ///这里是策划根据游戏设计来定义的，比如游戏中可能存在"frozen" "fire"之类的伤害类型，还会存在"directDamage" "period" "reflect"之类的类型伤害
    ///根据这些伤害类型，逻辑处理可能会有所不同，典型的比如"reflect"，来自反伤的，那本身一个buff的作用就是受到伤害的时候反弹伤害，如果双方都有这个buff
    ///并且这个buff没有判断damageInfo.tags里面有reflect，则可能造成“短路”，最终有一下有一方就秒了。
    ///</summary>
    public DamageInfoTag[] tags;

    ///<summary>
    ///伤害值，其实伤害值是多元的，通常游戏都会有多个属性伤害，所以会用一个struct，否则就会是一个int
    ///尽管起名叫Damage，但实际上治疗也是这个，只是负数叫做治疗量，这个起名看似不严谨，对于游戏（这个特殊的业务）而言却又是严谨的
    ///</summary>
    //public Damage damage;

    // 攻击者属性包
    public AttributePackage accterAG;

    // 被攻击者属性包
    public AttributePackage defenderAG;

    public DPHResultData dphResultData;


    ///<summary>
    ///伤害来源，普攻，连击，技能直接伤害，buff伤害
    public int damageOrigin;

    ///<summary>
    ///伤害过后，给角色添加的buff
    ///</summary>
    public List<AddBuffInfo> addBuffs = new List<AddBuffInfo>();

    public bool isUseDamage = false;
    public Damage damageVal;

    // 近战/远战 0未知 1近战 2远战
    public int unitRange = 0;
    
    public DamageInfo()
    {
        // Console.WriteLine("构建数量：" + ++createCount);

    }

    public DamageInfo(ChaState attacker, ChaState defender, int damageOrigin_param, DamageInfoTag[] tags)
    {
        // Console.WriteLine("构建数量：" + ++createCount);

        if (attacker == null || defender == null) return;
        this.attacker = attacker;
        this.defender = defender;

        this.accterAG = attacker.property.pkg;
        this.defenderAG = defender.property.pkg;
        this.damageOrigin = damageOrigin_param;
        this.isUseDamage = false;

        this.tags = new DamageInfoTag[tags.Length];
        for (int i = 0; i < tags.Length; i++)
        {
            this.tags[i] = tags[i];
        }
    }

    private static int createCount = 0;
    
    public DamageInfo(ChaState attacker, ChaState defender, Damage damage, int damageOrigin_param,
        DamageInfoTag[] tags)
    {
        // Console.WriteLine("构建数量：" + ++createCount);
        this.attacker = attacker;
        this.defender = defender;

        this.accterAG = attacker.property.pkg;
        this.defenderAG = defender.property.pkg;
        this.damageOrigin = damageOrigin_param;
        this.isUseDamage = true;
        this.damageVal = damage;

        this.tags = new DamageInfoTag[tags.Length];
        for (int i = 0; i < tags.Length; i++)
        {
            this.tags[i] = tags[i];
        }
    }

    ///<summary>
    ///最终的伤害值
    ///</summary>
    public double DamageValue(bool asHeal)
    {
        if (asHeal == false)
        {
            double damgeVal = dphResultData.damageValue + dphResultData.damageFire +
                                   dphResultData.damageIce +
                                   dphResultData.damagePoison +
                                   dphResultData.damageShield;
            if (damageOrigin == DamageOrgin.comboDamage)
            {
                ChaState chaState = attacker;
                double comboVal = chaState.property.pkg[GAttributeType.Combo];
                double comboDamageVal = chaState.property.pkg[GAttributeType.ComboDamage];
                if (comboVal > 0)
                {
                    return damgeVal * (1 + comboVal + comboDamageVal);
                }
            }

            return damgeVal;
        }
        else
        {
            return dphResultData.recoverHp > 0 ? dphResultData.recoverHp : dphResultData.recoverMp;
        }
    }

    ///<summary>
    ///根据tag判断，这是否是一次治疗，那些tag算是治疗，当然是策划定义了才算数的
    ///</summary>
    public bool isHeal()
    {
        for (int i = 0; i < this.tags.Length; i++)
        {
            if (tags[i] == DamageInfoTag.directHeal || tags[i] == DamageInfoTag.periodHeal ||
                tags[i] == DamageInfoTag.directMP || tags[i] == DamageInfoTag.directShield)
            {
                return true;
            }
        }

        return false;
    }

    ///<summary>
    ///根据tag决定是否要播放受伤动作，当然你还可以是根据类型决定不同的受伤动作
    ///</summary>
    public bool requireDoHurt()
    {
        for (int i = 0; i < this.tags.Length; i++)
        {
            if (tags[i] == DamageInfoTag.directDamage)
            {
                return true;
            }
        }

        return false;
    }

    ///<summary>
    ///将添加buff信息添加到伤害信息中来
    ///buffOnHit\buffBeHurt\buffOnKill\buffBeKilled等伤害流程张的buff添加通常走这里
    ///<param name="info">要添加的buff的信息</param>
    ///</summary>
    public void AddBuffToCha(AddBuffInfo buffInfo)
    {
        this.addBuffs.Add(buffInfo);
    }

    /// <summary>
    /// 按百分比消减当前伤害
    /// </summary>
    public void reduceDamageVal(float reduceRate)
    {
        dphResultData.damageValue *= reduceRate;
        dphResultData.damageFire *= reduceRate;
        dphResultData.damageIce *= reduceRate;
        dphResultData.damagePoison *= reduceRate;
    }
}

///<summary>
///游戏中伤害值的struct，这游戏的伤害类型包括物理伤害（治疗），火（治疗），冰（治疗），毒（治疗），护盾（治疗）
///但是游戏的逻辑可能会依赖于这个伤害做一些文章，比如“受到物理伤害减少90%”之类的
///</summary>
public struct Damage
{
    public int battleSkillId;//技能id

    public int equipId;
    public int stoneId;

    //伤害和治疗不能同时在一个伤害帧发生
    //最终伤害值
    public double damageValue;
    public double damageFire;
    public double damageIce;
    public double damagePoison;
    public double damageShield; //护盾伤害，只针对护盾，如果目标没有护盾则不生效 

    public double Accurate;
    public double Crit;

    //治疗
    public int hp;
    public int mp;
    public int shield;

    public bool isRecover;

    /// <summary>
    /// 技能buffID
    /// </summary>
    public SList<int> changeSkillBuffIDList;

    /// <summary>
    /// 时间线ID
    /// </summary>
    public int timeLinePointID;

    /// <summary>
    /// buff伤害ID
    /// </summary>
    public int buffDamageID;


    public Damage(bool isrecover, int physVal, int fire, int ice, int poison, int recHp, int recMp, int shield,
        SList<int> changeSkillBuffIDList, int timeLinePointID, int buffDamageID)
    {
        this.isRecover = isrecover;
        this.damageValue = physVal;
        this.damageFire = fire;
        this.damageIce = ice;
        this.damagePoison = poison;
        this.hp = recHp;
        this.mp = recMp;
        this.shield = shield;
        this.Accurate = 0;
        this.Crit = 0;
        this.changeSkillBuffIDList = changeSkillBuffIDList;
        this.timeLinePointID = timeLinePointID;
        this.buffDamageID = buffDamageID;
        this.equipId = 0;
        this.stoneId = 0;
        this.battleSkillId = 0;
        this.damageShield = 0;
    }

    public void AddVal(string type, float val, ChaProperty prop)
    {
        if (type == "all")
        {
            if (prop.pkg[GAttributeType.Physics] > 0) damageValue += (prop.pkg[GAttributeType.Physics] * val /*/ 100*/);
            if (prop.pkg[GAttributeType.Fire] > 0) damageFire += (prop.pkg[GAttributeType.Fire] * val);
            if (prop.pkg[GAttributeType.Ice] > 0) damageIce += (prop.pkg[GAttributeType.Ice] * val);
            if (prop.pkg[GAttributeType.Poison] > 0) damagePoison += (prop.pkg[GAttributeType.Poison] * val);

            return;
        }

        switch (AttributeChangePackage.getAttributeType(type))
        {
            case GAttributeType.Physics:
                damageValue += (prop.pkg[GAttributeType.Physics] * val);
                break;

            case GAttributeType.Fire:
                damageFire += (prop.pkg[GAttributeType.Fire] * val);
                break;
            case GAttributeType.Ice:
                damageIce += (prop.pkg[GAttributeType.Ice] * val);
                break;
            case GAttributeType.Poison:
                damagePoison += (prop.pkg[GAttributeType.Poison] * val);
                break;
        }
    }

    public void AddHPVal(string type, double val, ChaProperty prop)
    {
        if (type == "all")
        {
            if (prop.pkg[GAttributeType.Physics] > 0)
            {
                hp = (int)(hp + (prop.pkg[GAttributeType.Physics] * val));
            }

            if (prop.pkg[GAttributeType.Fire] > 0)
            {
                hp = (int)(hp + (prop.pkg[GAttributeType.Fire] * val));
            }

            if (prop.pkg[GAttributeType.Ice] > 0)
            {
                hp = (int)(hp + (prop.pkg[GAttributeType.Ice] * val));
            }

            if (prop.pkg[GAttributeType.Poison] > 0)
            {
                hp = (int)(hp + (prop.pkg[GAttributeType.Poison] * val));
            }
        }
        else
        {
            switch (AttributeChangePackage.getAttributeType(type))
            {
                case GAttributeType.Physics:
                    hp = (int)(hp + (prop.pkg[GAttributeType.Physics] * val));
                    break;

                case GAttributeType.Fire:
                    hp = (int)(hp + (prop.pkg[GAttributeType.Fire] * val));
                    break;
                case GAttributeType.Ice:
                    hp = (int)(hp + (prop.pkg[GAttributeType.Ice] * val));
                    break;
                case GAttributeType.Poison:
                    hp = (int)(hp + (prop.pkg[GAttributeType.Poison] * val));
                    break;
                case GAttributeType.Hp:
                    hp = (int)(hp + (prop.pkg[GAttributeType.Hp] * val));
                    break;
                case GAttributeType.Mp:
                    hp = (int)(hp + (prop.pkg[GAttributeType.Mp] * val));
                    break;
            }
        }
    }

    public void AddMPVal(string type, double val, ChaProperty prop)
    {
        if (type == "all")
        {
            if (prop.pkg[GAttributeType.Physics] > 0)
            {
                mp =(int)(mp + (prop.pkg[GAttributeType.Physics] * val));
            }

            if (prop.pkg[GAttributeType.Fire] > 0)
            {
                mp =(int)(mp + (prop.pkg[GAttributeType.Fire] * val));
            }

            if (prop.pkg[GAttributeType.Ice] > 0)
            {
                mp =(int)(mp + (prop.pkg[GAttributeType.Ice] * val));
            }

            if (prop.pkg[GAttributeType.Poison] > 0)
            {
                mp =(int)(mp + (prop.pkg[GAttributeType.Poison] * val));
            }
        }
        else
        {
            switch (AttributeChangePackage.getAttributeType(type))
            {
                case GAttributeType.Physics:
                    mp =(int)(mp + (prop.pkg[GAttributeType.Physics] * val));
                    break;

                case GAttributeType.Fire:
                    mp =(int)(mp + (prop.pkg[GAttributeType.Fire] * val));
                    break;
                case GAttributeType.Ice:
                    mp =(int)(mp + (prop.pkg[GAttributeType.Ice] * val));
                    break;
                case GAttributeType.Poison:
                    mp =(int)(mp + (prop.pkg[GAttributeType.Poison] * val));
                    break;
                case GAttributeType.Hp:
                    mp =(int)(mp + (prop.pkg[GAttributeType.Hp] * val));
                    break;
                case GAttributeType.Mp:
                    mp =(int)(mp + (prop.pkg[GAttributeType.Mp] * val));
                    break;
            }
        }
    }

    public void AddShieldVal(string type, double val, ChaProperty prop)
    {
        if (type == "all")
        {
            if (prop.pkg[GAttributeType.Physics] > 0)
            {
                shield =(int)(shield + (prop.pkg[GAttributeType.Physics] * val));
            }

            if (prop.pkg[GAttributeType.Fire] > 0)
            {
                shield =(int)(shield + (prop.pkg[GAttributeType.Fire] * val));
            }

            if (prop.pkg[GAttributeType.Ice] > 0)
            {
                shield =(int)(shield + (prop.pkg[GAttributeType.Ice] * val));
            }

            if (prop.pkg[GAttributeType.Poison] > 0)
            {
                shield =(int)(shield + (prop.pkg[GAttributeType.Poison] * val));
            }
        }
        else if (type == "reduceShield") // 护盾衰减
        {
            shield =(int)(shield + prop.resourece.shield * val);
        }
        else
        {
            switch (AttributeChangePackage.getAttributeType(type))
            {
                case GAttributeType.Physics:
                    shield =(int)(shield + (prop.pkg[GAttributeType.Physics] * val));
                    break;
                case GAttributeType.Fire:
                    shield =(int)(shield + (prop.pkg[GAttributeType.Fire] * val));
                    break;
                case GAttributeType.Ice:
                    shield =(int)(shield + (prop.pkg[GAttributeType.Ice] * val));
                    break;
                case GAttributeType.Poison:
                    shield =(int)(shield + (prop.pkg[GAttributeType.Poison] * val));
                    break;
                case GAttributeType.Hp:
                    shield =(int)(shield + (prop.pkg[GAttributeType.Hp] * val));
                    break;
                case GAttributeType.Mp:
                    shield =(int)(shield + (prop.pkg[GAttributeType.Mp] * val));
                    break;
            }
        }
    }
}

///<summary>
///伤害类型的Tag元素，因为DamageInfo的逻辑需要的严谨性远高于其他的元素，所以伤害类型应该是枚举数组的
///这个伤害类型不应该是类似 火伤害、水伤害、毒伤害之类的，如果是这种元素伤害，那么应该是在damage做文章，即damange不是int而是一个struct或者array或者dictionary，然后DamageValue函数里面去改最终值算法
///这里的伤害类型，指的还是比如直接伤害、反弹伤害、dot伤害等等，一些在逻辑处理流程会有不同待遇的东西，比如dot伤害可能不会触发一些效果等，当然这最终还是取决于策划设计的规则。
///</summary>
public enum DamageInfoTag
{
    directDamage = 0, //直接伤害
    periodDamage = 1, //间歇性伤害
    reflectDamage = 2, //反噬伤害
    directHeal = 10, //直接治疗
    periodHeal = 11, //间歇性治疗
    directShield = 12, //直接加护盾
    directMP = 13, //直接加蓝
    monkeyDamage = 9999
}


public struct DamageOrgin
{
    public const short generalDamage = 0; //普攻伤害 攻击/技能主动伤害（暴击：1 /被闪避：1 /被格挡：1）
    public const short skillGeneralDamage = 1; //技能直接伤害 攻击/技能主动伤害（暴击：1 /被闪避：1 /被格挡：1）
    public const short buffDamage = 2; //buff伤害 buff伤害（暴击：1 /被闪避：1 /被格挡：0）
    public const short effectDamage = 3; //连击 特效伤害（暴击：0 /被闪避：0 /被格挡：0 ）
    public const short comboDamage = 4; //连击 特效伤害（暴击：0 /被闪避：0 /被格挡：0 ）
}