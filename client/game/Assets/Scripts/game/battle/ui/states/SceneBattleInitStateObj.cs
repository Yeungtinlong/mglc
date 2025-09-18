/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleInitStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();

        // 最大层级就是是32767
        targetObject.monsterSortIndex = 30000;
        
        targetObject.stateHelper.alterState(EnumBattleState.load);
    }
}