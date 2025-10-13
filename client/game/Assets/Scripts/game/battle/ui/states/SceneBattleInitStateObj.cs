/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleInitStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        targetObject.stateHelper.alterState(EnumBattleState.load);
    }
}