using System;

/// <summary>
/// ui2场景
/// </summary>
public partial class DYBattleData
{
    // UI2场景类型
    public Action<UI2SceneParam> ui2SceneAction;
    
    /// <summary>
    /// 更新场景到UI类型
    /// </summary>
    /// <param name="battle2UIType"></param>
    /// <param name="param"></param>
    public void updateScene2UIType(UI2SceneParam param)
    {
        ui2SceneAction?.Invoke(param);
    }
}

/// <summary>
/// UI2场景类型
/// </summary>
public class UI2SceneType
{
    public const int none = 0;

    // 暂停
    public const int pauseBattle = 1;
    
    // 继续
    public const int continueBattle = 2;
    
    // 退出战斗
    public const int exitBattle = 3;
    
    // 开始战斗
    public const int startBattle = 4;
    
    // 英雄技能释放
    public const int heroCastSkill = 5;
    
    // 惊吓完成
    public const int rageOver = 6;
    
    // 火车完全停下
    public const int trainStopOver = 7;
    
    // 技能自动释放
    public const int skillAutoCast = 8;
    
    // 放炮台开始
    public const int putPedestalStart = 9;
    
    // 放炮台结束
    public const int putPedestalOver = 10;

    // 战斗UI状态
    public const int alterHelperState = 11;

    // 关闭统计
    public const int closeStat = 12;
    
    // 关闭怪物
    public const int closeMonster = 13;
    
    // 使用卡牌buff
    public const int selectCardUse = 14;

    // 刷新资源
    public const int refreshRes = 15;
    
    // 进入游戏
    public const int enterGame = 16;
}

/// <summary>
/// UI2场景参数
/// </summary>
public class UI2SceneParam
{
    // 类型
    public int type;

    // 英雄Id
    public int heroId;

    // 唯一标识
    public int serialId;

    // 是否可释放技能
    public bool isCanCastSkill;

    // 是否技能自动释放
    public bool isSkillAutoCast;

    // 战斗状态
    public int helperState;
}