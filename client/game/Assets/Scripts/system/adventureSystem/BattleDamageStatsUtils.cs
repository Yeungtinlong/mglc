using System;
using System.Collections.Generic;
using ShineEngine;

/// <summary>
/// 战斗统计
/// </summary>
public static partial class BattleDamageStatsUtils
{
    public static double getTotalDamageVal(List<BattleDamageStatsData> battleDamageStatsDatas)
    {
        double damageVal = 0;
        foreach (var statsData in battleDamageStatsDatas)
        {
            damageVal += BattleDamageStatsUtils.getTotalDamageVal(statsData);
        }
        return damageVal;
    }
    
    public static double getTotalDamageVal(BattleDamageStatsData battleDamageStatsData)
    {
        double damageVal = battleDamageStatsData.damageVal + battleDamageStatsData.otherDamageVal + battleDamageStatsData.petDamageVal;
        damageVal += getDamageVal(battleDamageStatsData,EnumBattleDamageStatsType.skillDamageType);
        damageVal += getDamageVal(battleDamageStatsData,EnumBattleDamageStatsType.buffDamageType);
        damageVal += getDamageVal(battleDamageStatsData,EnumBattleDamageStatsType.petSkillDamageType);
        return damageVal;
    }
    
    public static double getTotalHealVal(BattleDamageStatsData battleDamageStatsData)
    {
        double damageVal = battleDamageStatsData.otherHealVal;
        damageVal += getDamageVal(battleDamageStatsData,EnumBattleDamageStatsType.skillHealType);
        damageVal += getDamageVal(battleDamageStatsData,EnumBattleDamageStatsType.buffHealType);
        damageVal += getDamageVal(battleDamageStatsData,EnumBattleDamageStatsType.petSkillHealType);
        return damageVal;
    }
    
    public static double getTotalBeDamageVal(BattleDamageStatsData battleDamageStatsData)
    {
        double damageVal = battleDamageStatsData.beDamageVal + battleDamageStatsData.beOtherDamageVal + battleDamageStatsData.bePetDamageVal;
        damageVal += getDamageVal(battleDamageStatsData,EnumBattleDamageStatsType.beSkillDamageType);
        damageVal += getDamageVal(battleDamageStatsData,EnumBattleDamageStatsType.beBuffDamageType);
        return damageVal;
    }

    private static double getMapDamageValue(Dictionary<int, double> damageMap)
    {
        double damageVal = 0;

        foreach (var damageValue in damageMap)
        {
            damageVal += damageValue.Value;
        }

        return damageVal;
    }
    
    public static Dictionary<int, Dictionary<int, double>> getBuffDamage(Dictionary<int, double> damageMap)
    {
        Dictionary<int, Dictionary<int, double>> battleDamageStatsDic = new ();

        foreach (var damageValue in damageMap)
        {
            GBuffModelConfig modelConfig = GBuffModelConfig.getG(damageValue.Key);
            if (modelConfig == null)
            {
                Ctrl.errorLog("[页面伤害统计显示] 未找到buffid:" + damageValue.Key);
                continue;
            }

            if (modelConfig.buffOrigin.Length == 0)
            {
                Ctrl.errorLog("[页面伤害统计显示] 没有配置buff来源 buffid:" + damageValue.Key);
                continue;
            }

            int type = modelConfig.buffOrigin[0];
            int valueId = modelConfig.buffOrigin[1];

            if (!battleDamageStatsDic.ContainsKey(type))
            {
                battleDamageStatsDic.Add(type,new());
            }

            var damageDic = battleDamageStatsDic[type];
            if (!damageDic.ContainsKey(valueId))
            {
                damageDic.Add(valueId,damageValue.Value);
            }
            else
            {
                damageDic[valueId] += damageValue.Value;
            }
        }

        return battleDamageStatsDic;
    }

    public static double getDamageVal(BattleDamageStatsData battleDamageStatsData,int type)
    {
        if (battleDamageStatsData.damageMap.TryGetValue(type, out var value3))
        {
            return getMapDamageValue(value3);
        }
        return 0;
    }


}