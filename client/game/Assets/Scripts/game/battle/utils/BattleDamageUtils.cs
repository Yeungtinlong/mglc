using System;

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
            
            //计算伤害
            dphResultData.damageVal = param.atkVal;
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
        dphResultData.isHit = true;
    }
    
    /// <summary>
    /// 处理防御减伤(最少伤害是1)
    /// </summary>
    /// <param name="dphResultData"></param>
    /// <param name="defPkg"></param>
    public static void handleDef(DPHBattleResultData dphResultData, AttributePackage defPkg)
    {
        double def = Math.Abs(defPkg[GAttributeType.Def]);
        var damageVal = dphResultData.damageVal;
        dphResultData.damageVal = MathF.Max(1, (int)(damageVal - def));
    }
}

// 伤害解锁
public class DPHBattleResultData
{
    // 是否命中
    public bool isHit = false;
    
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