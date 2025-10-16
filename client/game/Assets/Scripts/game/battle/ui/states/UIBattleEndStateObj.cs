using ShineEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleInEndStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();

        BoardBattleOverLogic.show();
    }
}