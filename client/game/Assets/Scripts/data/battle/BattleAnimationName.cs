using System;
using ShineEngine;
public class BattleAnimationName
{
    // 动作
    public const string idle = "idle";
    public const string attack = "attack";
    public const string attack2 = "attack2";
    public const string cast0 = "cast0";
    public const string cast = "cast";
    public const string cast2 = "cast2";
    public const string cast3 = "cast3";
    public const string run = "run";
    public const string dead = "dead";
    
    private static string[] animationNames = new[]
    {
        idle,
        attack,
        attack2,
        cast0,
        cast,
        cast2,
        cast3,
        run,
        dead,
    };

    public static int getAniIndex(string aniName)
    {
        for (int i = 0; i < animationNames.Length; i++)
        {
            if (animationNames[i] == aniName)
            {
                return i;
            }
        }

        if (aniName != "")
        {
            Ctrl.errorLog($"没有找到这个动作名：{aniName}");
        }

        return -1;
    }


    public static string getAniName(int index)
    {
        if (index < 0 || index >= animationNames.Length)
        {
            return "";
        }

        return animationNames[index];
    }
}