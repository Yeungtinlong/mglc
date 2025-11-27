using System;
using ShineEngine;

/// <summary>
/// 战斗伤害
/// </summary>
public partial class BattleDamageUtils
{ 
    /// <summary>
    /// 伤害
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public static DPHBattleResultData getAttributeDPH(DPHBattleDamageParam param)
    {
        var dphResultData = new DPHBattleResultData();

        bool[] opposeFlags = new bool[GAttributeType.size];

        var atkPkg = param.atkPkg;
        var defPkg = param.defPkg;
        AttributePackage.handleOpposeMerge(atkPkg, defPkg, () =>
        {
            //命中处理
            handleHit(dphResultData, defPkg);
            if (!dphResultData.isHit)
            {
                dphResultData.damageVal = 0;
                return;
            }

            dphResultData.damageVal = param.atkVal;
            
            //暴击处理
            handleCrit(dphResultData, atkPkg, defPkg);
            
            //格挡处理
            handleParry(dphResultData, atkPkg, defPkg);
        }, AttributePackage.EnumAttributeOpposeMargeType.all, opposeFlags);

        return dphResultData;
    }
    
    /// <summary>
    /// 处理命中
    /// </summary>
    /// <param name="dphResultData"></param>
    /// <param name="defPkg"></param>
    public static void handleHit(DPHBattleResultData dphResultData, AttributePackage defPkg)
    {
        double dodgeRate = defPkg[GAttributeType.Dodge];
        double randomValue = MathUtils.randomRange2(0, 100);

        bool isDodge = dodgeRate > randomValue;
        dphResultData.isDodge = isDodge;
        dphResultData.isHit = !isDodge;
    }
    
    /// <summary>
    /// 处理 - 暴击
    /// </summary>
    /// <param name="dphResultData"></param>
    /// <param name="atkPkg"></param>
    /// <param name="defPkg"></param>
    public static void handleCrit(DPHBattleResultData dphResultData, AttributePackage atkPkg, AttributePackage defPkg)
    {
        double critRatio = atkPkg[GAttributeType.Crit];
        double randomValue = MathUtils.randomRange2(0, 100);

        dphResultData.isCrit = critRatio > randomValue;
        if (dphResultData.isCrit && dphResultData.damageVal > 0)
        {
            dphResultData.damageVal *= (GConstant.CritHit / 100F);
        }
    }
    
    /// <summary>
    /// 处理 - 格挡
    /// </summary>
    /// <param name="dphResultData"></param>
    /// <param name="attsATK"></param>
    /// <param name="attsDEF"></param>
    public static void handleParry(DPHBattleResultData dphResultData, AttributePackage atkPkg, AttributePackage defPkg)
    {
        double parryRatio = defPkg[GAttributeType.Parry];
        double randomValue = MathUtils.randomRange2(0, 100);
        
        dphResultData.isParry = parryRatio > randomValue;
        if (dphResultData.isParry && dphResultData.damageVal > 0)
        {
            dphResultData.damageVal *= (GConstant.BlockHit / 100F);
        }
    }
}

// 伤害解锁
public class DPHBattleResultData
{
    // 是否命中
    public bool isHit = false;
    
    //是否闪避
    public bool isDodge = false;

    //是否格挡
    public bool isParry = false;

    // 是否暴击
    public bool isCrit = false;
    
    // 伤害值
    public double damageVal = 0;
}

// 伤害参数
public class DPHBattleDamageParam
{
    // 攻击者属性
    public AttributePackage atkPkg;
    
    // 防御者属性
    public AttributePackage defPkg;

    // 伤害源
    public int damageOrigin;

    // 伤害值
    public int atkVal;
}