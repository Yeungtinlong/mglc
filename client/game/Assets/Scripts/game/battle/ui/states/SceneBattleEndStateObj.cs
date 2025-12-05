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
            if (dyBattleData.starCount >= 3)
            {
                dyBattleData.scene2UIAction?.Invoke(new Scene2UIParam()
                {
                    type = Scene2UIType.showPerfeceWin
                });    
            }
            else
            {
                dyBattleData.scene2UIAction?.Invoke(new Scene2UIParam()
                {
                    type = Scene2UIType.showArriveWin
                });  
                
                AudioUtils.playUnitySound(AudioUtils.trainhonk);
            }         
        }
        else if (dyBattleData.battleResult == 2) // 失败
        {
            dyBattleData.scene2UIAction?.Invoke(new Scene2UIParam()
            {
                type = Scene2UIType.showBattleOver
            });
        }
    }
}