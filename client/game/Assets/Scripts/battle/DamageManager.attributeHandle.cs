using System;
using System.Collections.Generic;
using ShineEngine;
public  class DPHResultData
{
    //是否命中
    public bool isHitSucess = false;

    //是否暴击
    public bool isCrit = false;

    //是否连击
    public bool isCombo = false;

    //是否闪避
    public bool isDodge = false;

    //是否格挡
    public bool isParry = false;


    //伤害和治疗不能同时在一个伤害帧发生
    //最终伤害值
    public double damageValue = 0;
    public double damageFire = 0;
    public double damageIce = 0;
    public double damagePoison = 0;
    public double damageShield = 0;

    //治疗
    public double recoverHp = 0; // 生命
    public double recoverMp = 0; // 法力
    public double shield = 0; // 护盾
    public bool isRecover = false;
}


public partial class DamageManager
{
    public DPHResultData getAttributeDPH(AttributePackage attsATK,
        AttributePackage attsDEF,
        int damageOrigin = DamageOrgin.generalDamage,bool isPvP = false, DamageInfo dinfo = null)
    {
        DPHResultData dphResultData = new DPHResultData();

        //buff 护盾伤害
        if (dinfo != null && dinfo.damageVal.damageShield > 0)
        {
            dphResultData.isHitSucess = true;
            dphResultData.damageShield = dinfo.damageVal.damageShield;
            return dphResultData;
        }

        double pvpDamageAdd = 0;

       

        bool[] opposeFlags = new bool[GAttributeType.size];

        AttributePackage.handleOpposeMerge(attsATK, attsDEF, () =>
        {
            //命中处理--闪避
            handleHitRate(ref dphResultData, ref attsATK, ref attsDEF, damageOrigin);

            //如果成功命中，计算伤害
            if (dphResultData.isHitSucess)
            {
                dphResultData.damageValue = attsATK[GAttributeType.Physics] * attsATK[GAttributeType.Damage];
            }
            
            // 暴击
            if (damageOrigin != DamageOrgin.effectDamage && damageOrigin != DamageOrgin.comboDamage)
            {
                handleCrit(ref dphResultData, ref attsATK, ref attsDEF);
            }
            
            // 近战/远战伤害
            if (dinfo != null && dinfo.unitRange > 1)
            {
                var tmpRate = dinfo.unitRange == 1 ? attsATK[GAttributeType.ShortDamage] : attsATK[GAttributeType.LongDamage];
                if (tmpRate > 0)
                {
                    dphResultData.damageValue *= tmpRate;
                }
            }

            // 格挡
            if (damageOrigin != DamageOrgin.buffDamage && damageOrigin != DamageOrgin.effectDamage)
            {
                handleParry(ref dphResultData, ref attsATK, ref attsDEF);
            }
        }, AttributePackage.EnumAttributeOpposeMargeType.all, opposeFlags);

        return dphResultData;
    }


    /// <summary>
    /// 处理 - 闪避
    /// </summary>
    /// <param name="dphResultData"></param>
    /// <param name="attsATK"></param>
    /// <param name="attsDEF"></param>
    public void handleHitRate(ref DPHResultData dphResultData, ref AttributePackage attsATK,
        ref AttributePackage attsDEF, int damageOrigin)
    {
        if (damageOrigin == DamageOrgin.effectDamage)
        {
            //buff伤害无法闪避
            dphResultData.isHitSucess = true;
        }
        else
        {
            //处理闪避
            double dodge = attsDEF[GAttributeType.Dodge];

            double absDodge = Math.Abs(dodge);
            double randomValue = sceneVariants.randomFloat();
            

            //Ctrl.log($"pvpbug - 当前闪避{dodge} 闪避率{dodgeRate} 闪避基准{randomValue}");
            dphResultData.isHitSucess = randomValue > absDodge;
        }

        dphResultData.isDodge = !dphResultData.isHitSucess;
        // Ctrl.log("命中dodge:", dodge, " random:", randomValue, " result:", dphResultData.isHitSucess);
    }

    /// <summary>
    /// 处理减伤（防御 & 抗性）
    /// </summary>
    /// <param name="dphResultData"></param>
    /// <param name="attsATK"></param>
    /// <param name="attsDEF"></param>
    public void handleDefDamage(ref DPHResultData dphResultData, ref AttributePackage attsAtk,
        ref AttributePackage attsDEF
    )
    {
        #region 防御减伤

        double defValue = attsDEF[GAttributeType.Def];
        double absDefValue = Math.Abs(defValue);
        int symbol = defValue >= 0 ? 1 : -1;
        double defRatio = (absDefValue / (1 + absDefValue)) * symbol;

        if (dphResultData.damageValue > 0)
        {
            dphResultData.damageValue *= (1 - defRatio);
        }

        if (dphResultData.damageFire > 0)
        {
            dphResultData.damageFire *= (1 - defRatio);
        }

        if (dphResultData.damageIce > 0)
        {
            dphResultData.damageIce *= (1 - defRatio);
        }

        if (dphResultData.damagePoison > 0)
        {
            dphResultData.damagePoison *= (1 - defRatio);
        }

        #endregion


        #region 抗性减伤

        if (dphResultData.damageValue > 0 && attsDEF[GAttributeType.PhysicsDef] > 0)
        {
            defValue = attsDEF[GAttributeType.PhysicsDef];
            absDefValue = Math.Abs(defValue);
            symbol = defValue >= 0 ? 1 : -1;
            defRatio = (absDefValue / (1 + absDefValue)) * symbol;
            dphResultData.damageValue *= (1 - defRatio);
        }

        if (dphResultData.damageFire > 0 && attsDEF[GAttributeType.FireDef] > 0)
        {
            defValue = attsDEF[GAttributeType.FireDef];
            absDefValue = Math.Abs(defValue);
            symbol = defValue >= 0 ? 1 : -1;
            defRatio = (absDefValue / (1 + absDefValue)) * symbol;
            dphResultData.damageFire *= (1 - defRatio);
        }

        if (dphResultData.damageIce > 0 && attsDEF[GAttributeType.IceDef] > 0)
        {
            defValue = attsDEF[GAttributeType.IceDef];
            absDefValue = Math.Abs(defValue);
            symbol = defValue >= 0 ? 1 : -1;
            defRatio = (absDefValue / (1 + absDefValue)) * symbol;
            dphResultData.damageIce *= (1 - defRatio);
        }

        if (dphResultData.damagePoison > 0 && attsDEF[GAttributeType.PoisonDef] > 0)
        {
            defValue = attsDEF[GAttributeType.PoisonDef];
            absDefValue = Math.Abs(defValue);
            symbol = defValue >= 0 ? 1 : -1;
            defRatio = (absDefValue / (1 + absDefValue)) * symbol;
            dphResultData.damagePoison *= (1 - defRatio);
        }

        #endregion
    }

    /// <summary>
    /// 处理增伤（精准）
    /// </summary>
    /// <param name="dphResultData"></param>
    /// <param name="attsAtk"></param>
    public void handleIncreaseDamage(ref DPHResultData dphResultData, ref AttributePackage attsAtk,
        ref AttributePackage attsDEF)
    {
        #region 伤害增加

        double hitValue = attsAtk[GAttributeType.DamageAdd];
        hitValue = Math.Abs(hitValue);

        if (hitValue == 0) return;

        double hitRatio = 1 + hitValue;
        dphResultData.damageValue *= hitRatio;
        dphResultData.damageFire *= hitRatio;
        dphResultData.damageIce *= hitRatio;
        dphResultData.damagePoison *= hitRatio;

        #endregion
    }

    /// <summary>
    /// 处理减伤
    /// </summary>
    /// <param name="dphResultData"></param>
    /// <param name="attsAtk"></param>
    /// <param name="attsDEF"></param>
    public void handleReduceDamage(ref DPHResultData dphResultData, ref AttributePackage attsAtk,
        ref AttributePackage attsDEF)
    {
        #region 受伤减少

        if (attsDEF[GAttributeType.DamageReduce] > 0)
        {
            var defValue = attsDEF[GAttributeType.DamageReduce];
            var absDefValue = Math.Abs(defValue);
            var symbol = defValue >= 0 ? 1 : -1;
            var defRatio = (absDefValue / (1 + absDefValue)) * symbol;

            if (dphResultData.damageValue > 0)
            {
                dphResultData.damageValue *= (1 - defRatio);
            }

            if (dphResultData.damageFire > 0)
            {
                dphResultData.damageFire *= (1 - defRatio);
            }

            if (dphResultData.damageIce > 0)
            {
                dphResultData.damageIce *= (1 - defRatio);
            }

            if (dphResultData.damagePoison > 0)
            {
                dphResultData.damagePoison *= (1 - defRatio);
            }
        }

        #endregion
    }

    /// <summary>
    /// 处理 - 暴击
    /// </summary>
    /// <param name="dphResultData"></param>
    /// <param name="attsATK"></param>
    /// <param name="attsDEF"></param>
    public void handleCrit(ref DPHResultData dphResultData, ref AttributePackage attsATK,
        ref AttributePackage attsDEF)
    {
        double crit = attsATK[GAttributeType.Crit];
        double absCrit = Math.Abs(crit);

        double randomValue = sceneVariants.randomFloat();
        double critDamageVal = attsATK[GAttributeType.CritDamage];
        ;
        // Ctrl.log($"pvpbug - 当前暴击{crit} 暴击率{critRatio} 暴击基准{randomValue}");
        bool isCrit = absCrit >= randomValue;

        if (isCrit)
        {
            if (dphResultData.damageValue > 0)
            {
                dphResultData.damageValue = dphResultData.damageValue * critDamageVal;
            }

            dphResultData.isCrit = true;
        }

    }

    //处理连击
    public void handleCombo(ref DPHResultData dphResultData, ref AttributePackage attsATK,
        ref AttributePackage attsDEF)
    {
        double comb = attsATK[GAttributeType.Combo];
        double absComb = Math.Abs(comb);
        int symbol = comb >= 0 ? 1 : -1;
        double combRatio = (absComb / (1 + absComb)) * symbol;
        double randomValue = sceneVariants.randomFloat();
        ;
        bool isComb = combRatio > randomValue;

        if (isComb)
        {
            dphResultData.isCombo = true;
        }

        //Ctrl.log("连击ratio:", comb, " random: ", randomValue, " combRatio:", combRatio);
    }


    //处理格挡
    public void handleParry(ref DPHResultData dphResultData, ref AttributePackage attsATK,
        ref AttributePackage attsDEF)
    {
        double parry = attsDEF[GAttributeType.Block];
        double absParry = Math.Abs(parry);
        double randomValue = sceneVariants.randomFloat();
        bool isParry = absParry > randomValue;
        
        if (isParry)
        {
            double rate = 0.5; // 格挡减免50%伤害
            dphResultData.damageValue *= rate;
            dphResultData.isParry = true;
        }
    }
    
    /// <summary>
    /// 处理pvp减伤
    /// </summary>
    /// <param name="dphResultData"></param>
    /// <param name="attsAtk"></param>
    /// <param name="attsDEF"></param>
    public void handlePvPReduceDamage(ref DPHResultData dphResultData, ref AttributePackage attsAtk,
        ref AttributePackage attsDEF)
    {
        #region 受伤减少

        if (attsDEF[GAttributeType.PvpDamageReduce] > 0)
        {
             var reduceDamageVal = attsDEF[GAttributeType.PvpDamageReduce];
                reduceDamageVal /= (1+reduceDamageVal);

            if (dphResultData.damageValue > 0)
            {
                dphResultData.damageValue *= (1 - reduceDamageVal);
            }

            if (dphResultData.damageFire > 0)
            {
                dphResultData.damageFire *= (1 - reduceDamageVal);
            }

            if (dphResultData.damageIce > 0)
            {
                dphResultData.damageIce *= (1 - reduceDamageVal);
            }

            if (dphResultData.damagePoison > 0)
            {
                dphResultData.damagePoison *= (1 - reduceDamageVal);
            }
        }

        #endregion
    }
    
    public void handlePvPAddDamage(ref DPHResultData dphResultData, ref AttributePackage attsAtk,
        ref AttributePackage attsDEF)
    {

        if (attsDEF[GAttributeType.PvpDamageAdd] > 0)
        {
            var addDamageVal = attsDEF[GAttributeType.PvpDamageAdd];
            if (dphResultData.damageValue > 0)
            {
                dphResultData.damageValue *= (1 + addDamageVal);
            }

            if (dphResultData.damageFire > 0)
            {
                dphResultData.damageFire *= (1 + addDamageVal);
            }

            if (dphResultData.damageIce > 0)
            {
                dphResultData.damageIce *= (1 + addDamageVal);
            }

            if (dphResultData.damagePoison > 0)
            {
                dphResultData.damagePoison *= (1 + addDamageVal);
            }
        }

    }

    /// <summary>
    /// 处理有链接关系的俩条属性
    /// </summary>
    /// <param name="attribute"></param>
    /// <param name="linkAttribute"></param>
    /// <param name="CalcType"></param>
    //private static void attriuteMerge(DYAttributeData attribute, DYAttributeData linkAttribute, string CalcType)
    //{
    //    float newValue;
    //    switch (CalcType)
    //    {
    //        case EnumAttrbuteMergeCalcType.addValue:
    //            newValue = linkAttribute._baseValue + attribute.value;
    //            setAttributes(linkAttribute, newValue);
    //            break;
    //        case EnumAttrbuteMergeCalcType.subValue:
    //            newValue = linkAttribute._baseValue - attribute.value;
    //            setAttributes(linkAttribute, newValue);
    //            break;
    //        case EnumAttrbuteMergeCalcType.mulValue:
    //            newValue = linkAttribute._baseValue * (1 + attribute.value);
    //            setAttributes(linkAttribute, newValue);
    //            break;
    //        case EnumAttrbuteMergeCalcType.addMax:
    //            newValue = linkAttribute._maxValue + attribute.value;
    //            setAttributes(linkAttribute, linkAttribute._baseValue, newValue);
    //            break;
    //        case EnumAttrbuteMergeCalcType.mulMax:
    //            newValue = linkAttribute._maxValue * (1 + attribute.value);
    //            setAttributes(linkAttribute, linkAttribute._baseValue, newValue);
    //            break;
    //    }
    //}

    /// <summary>
    ///
    /// </summary>
    /// <param name="attributeData"></param>
    /// <param name="baseValue"></param>
    /// <param name="maxValue"></param>
    /// <param name="minValue"></param>
    //public static void setAttributes(DYAttributeData attributeData, float baseValue, float maxValue = -1,
    //    float minValue = -1)
    //{
    //    if (maxValue == -1)
    //    {
    //        maxValue = attributeData._maxValue;
    //    }

    //    if (minValue == -1)
    //    {
    //        minValue = attributeData._minValue;
    //    }

    //    attributeData._baseValue = baseValue;
    //    attributeData._maxValue = maxValue;
    //    attributeData._minValue = minValue;
    //    updateAttributes(attributeData);
    //}

    //public static void updateAttributes(DYAttributeData attributeData)
    //{
    //    // Ctrl.log("updateAttributes更新前：", JsonMapper.ToJson(attributeData));
    //    float targetAdd = attributeData._baseValue;
    //    float targetMul = 1;
    //    float targetMax = attributeData._maxValue;
    //    float targetMin = attributeData._minValue;
    //    attributeData._actionDict.forEach((long opSerialID, DYAttributeActionData action) =>
    //    {
    //        switch (action.actionType)
    //        {
    //            case AttributePackage.EnumAttributesAction.ADD:
    //                targetAdd += action.value;
    //                break;
    //            case AttributePackage.EnumAttributesAction.MUL:
    //                targetMul *= action.value;
    //                break;
    //            case AttributePackage.EnumAttributesAction.MAX:
    //                targetMax += action.value;
    //                break;
    //        }
    //    });

    //    attributeData._value = targetAdd * targetMul;
    //    attributeData.value = attributeData._value;
    //    if (targetMax >= 0 && attributeData.value > targetMax)
    //    {
    //        attributeData.value = targetMax;
    //    }

    //    if (targetMin >= 0 && attributeData.value < targetMin)
    //    {
    //        attributeData.value = targetMin;
    //    }

    //    // Ctrl.log("updateAttributes更新后：", JsonMapper.ToJson(attributeData));
    //}

    /// <summary>
    /// 合并压缩所有属性到最最终属性
    /// </summary>
    /// <param name="atts"></param>
    /// <returns></returns>
    //public static AttributePackage compressionAttribute2(SList<DYAttributeItemData> atts)
    //{
    //    return null;
    //}
}

/// <summary>
/// 属性计算方式 TODO:修改到配置表
/// </summary>
/// 
//public class EnumAttrbuteMergeCalcType
//{
//    public const string mulValue = "mulValue"; //乘改变当前值
//    public const string addValue = "addValue"; //加改变当前值
//    public const string subValue = "subValue"; //减改变当前值
//    public const string mulMax = "mulMax"; //乘法最大值
//    public const string addMax = "addMax"; //加法最大值
//}