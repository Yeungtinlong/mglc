using System;
using ShineEngine;

public class BattleEffectName
{
    /** 特效名 */
    public const string debuffDizziness = "effects/prefabs/effect_dizziness.prefab";
    public const string debuffWound = "effects/prefabs/debuff_wound.prefab";
    public const string debuffImprison = "effects/prefabs/debueff_imprison.prefab";
    public const string debuffSilence = "effects/prefabs/debuff_silence.prefab";
    public const string debuffInhibition = "effects/prefabs/debuff_inhibition.prefab";
    public const string attackWarrior = "effects/prefabs/attack_warrior.prefab";
    public const string attackAssassin = "effects/prefabs/attack_assassin.prefab";
    public const string attackMaster = "effects/prefabs/attack_master.prefab";
    public const string attackAssassin2 = "effects/prefabs/attack_assassin.prefab";
    public const string monsterAttack = "effects/prefabs/monster_attack.prefab";
    public const string buffUndead = "effects/prefabs/buff_undead.prefab";
    public const string uIBuffRelife = "effects/prefabs/ui_buffRelife.prefab";
    public const string dead = "generated/unit/dead.prefab";


    private static string[] effectNames = new[]
    {
        debuffDizziness,
        debuffWound,
        debuffImprison,
        debuffSilence,
        debuffInhibition,
        attackWarrior,
        attackAssassin,
        attackMaster,
        attackAssassin2,
        monsterAttack,
        buffUndead,
        uIBuffRelife,
        dead
    };

    public static int getEffectIndex(string aniName)
    {
        if (string.IsNullOrEmpty(aniName))
        {
            return -1;
        }

        for (int i = 0; i < effectNames.Length; i++)
        {
            if (effectNames[i] == aniName)
            {
                return i;
            }
        }

        if (aniName != "")
        {
            Ctrl.errorLog($"没有找到这个特效路今后：{aniName}");
        }

        return -1;
    }


    public static string getEffectName(int index)
    {
        if (index < 0 || index >= effectNames.Length)
        {
            return "";
        }

        return effectNames[index];
    }
}