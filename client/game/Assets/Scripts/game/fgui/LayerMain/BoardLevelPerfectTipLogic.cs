public partial class BoardLevelPerfectTipData : IShowData
{

}
public partial class BoardLevelPerfectTipLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 继续挑战
        model.continueBtn.onClick.Set(() =>
        {
            LayerMainLogic.logic.startBattle();
            dispose();
        });
        
        // 前往最新
        model.goBtn.onClick.Set(() =>
        {
            LayerMainLogic.logic.goNewChapterBtn();
            dispose();
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
    }
    
    public void refreshUI()
    {
        model.descLb.text = GLanguageConfig.getText("yisanxingtongguan");
        model.continueBtn.text = GLanguageConfig.getText("jixutiaozhan");
        model.goBtn.text = GLanguageConfig.getText("qianwangzuixin");
    }
}