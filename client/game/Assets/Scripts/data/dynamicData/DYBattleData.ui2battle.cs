using System;

/// <summary>
/// ui2战斗
/// </summary>
public partial class DYBattleData
{
    // UI2场景类型
    public Action<UI2BattleParam> ui2BattleAction;
}

/// <summary>
/// UI2战斗类型
/// </summary>
public class UI2BattleType
{
    public const int none = 0;
    
    // 切换战斗状态
    public const int alterHelperState = 1;

    // 使用卡牌buff
    public const int selectCardUse = 2;

    // 更新炮台加成
    public const int updateTurretCardAdd = 3;
    
    // 宝箱鬼吐动作完成
    public const int bxgTuAniOver = 4;
}

/// <summary>
/// UI2战斗参数
/// </summary>
public class UI2BattleParam
{
    public int type;

    // 战斗状态
    public int helperState;

    // 卡牌Id
    public int cardId;

    // 是否复活
    public bool isRelive;

    // 唯一标识
    public int unitSerialId;
}