public partial class BoardSettingData : IShowData
{
}
public partial class BoardSettingLogic : BaseLogic
{
    public override void onShow()
    {
        model.feedbackBtn.title = GLanguageConfig.getText("wentifankui");
        model.giftCodeBtn.title = GLanguageConfig.getText("duihuanma");
        
        model.copyLb.text = GLanguageConfig.getText("yijianfuzhi");
        model.musicComp.titleLb.text = GLanguageConfig.getText("yinyue");
        model.soundComp.titleLb.text = GLanguageConfig.getText("yinxiao");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        // 关闭
        model.closeBtn.onClick.Set(dispose);
        
        // 反馈
        model.feedbackBtn.onClick.Set(() =>
        {
            BoardFeedbackLogic.show();
        });
        
        // 兑换码
        model.giftCodeBtn.onClick.Set(() =>
        {
            BoardGiftCodeLogic.show();
        });
    }
}