/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleEndStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();

        DYBattleData.shareData().isUIBattleStart = false;
        
        if (DYBattleData.shareData().battleResult == 1)
        {
            DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
            {
                type = Scene2UIType.showBattleWin
            });            
        }
        else if (DYBattleData.shareData().battleResult == 2)
        {
            DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
            {
                type = Scene2UIType.showBattleOver
            });  
        }
    }
}