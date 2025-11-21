/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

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
        
        model.feedbackBtn.onClick.Set(() =>
        {
            BoardFeedbackLogic.show();
        });
        
        model.giftCodeBtn.onClick.Set(() =>
        {
            BoardGiftCodeLogic.show();
        });
    }
}