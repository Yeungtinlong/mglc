public partial class BoardBattlePerfectData : IShowData
{

}
public partial class BoardBattlePerfectLogic : BaseLogic
{
    public override void onShow()
    {
        model.desc1Lb.text = ConstantUtils.perfectTxt;
        model.desc2Lb.text = ConstantUtils.killAllMonsterTxt;
    }

    public override void onDispose()
    {
        base.onDispose();
        
        BoardBattleWinLogic.show();
    }
}