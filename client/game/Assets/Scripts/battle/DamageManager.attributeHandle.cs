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
            }
            
            // 暴击
            if (damageOrigin != DamageOrgin.effectDamage && damageOrigin != DamageOrgin.comboDamage)
            {
                handleCrit(ref dphResultData, ref attsATK, ref attsDEF);
            }
            
            // 近战/远战伤害
            if (dinfo != null && dinfo.unitRange > 1)
            {
                var tmpRate = 1F;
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

    //处理格挡
    public void handleParry(ref DPHResultData dphResultData, ref AttributePackage attsATK,
        ref AttributePackage attsDEF)
    {
        double parry = 1F;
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
}