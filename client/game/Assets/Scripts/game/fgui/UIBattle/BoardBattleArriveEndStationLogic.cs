public partial class BoardBattleArriveEndStationData : IShowData
{

}
public partial class BoardBattleArriveEndStationLogic : BaseLogic
{
    public override void onShow()
    {
        model.desc1Lb.text = ConstantUtils.arriveTxt;
        model.desc2Lb.text = ConstantUtils.monsterLeftTxt;
        model.desc2Lb.setTextParams(DYBattleData.shareData().monsterNum.ToString());
    }
    
    public override void onDispose()
    {
        base.onDispose();
        
        BoardBattleWinLogic.show();
    }
}