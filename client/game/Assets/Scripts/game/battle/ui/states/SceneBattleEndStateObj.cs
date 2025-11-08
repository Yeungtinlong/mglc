/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleEndStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();

        var dyBattleData = DYBattleData.shareData();
        dyBattleData.isUIBattleStart = false;
        
        // 胜利
        if (dyBattleData.battleResult == 1)
        {
            dyBattleData.scene2UIAction?.Invoke(new Scene2UIParam()
            {
                type = Scene2UIType.showBattleWin
            });            
        }
        else if (dyBattleData.battleResult == 2) // 失败
        {
            if (dyBattleData.reliveCount > 0)
            {
                dyBattleData.scene2UIAction?.Invoke(new Scene2UIParam()
                {
                    type = Scene2UIType.showBattleOver
                });
            }
            else { // 复活
                dyBattleData.reliveCount += 1;
                dyBattleData.scene2UIAction?.Invoke(new Scene2UIParam()
                {
                    type = Scene2UIType.showBattleRelive
                });
            }
        }
    }
}