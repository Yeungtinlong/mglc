public partial class BoardGiftCodeData : IShowData
{

}
public partial class BoardGiftCodeLogic : BaseLogic
{
    public override void onShow()
    {
        model.okBtn.title = GLanguageConfig.getText("queren");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 关闭
        model.closeBtn.onClick.Set(dispose);
        
        // 确定
        model.okBtn.onClick.Set(() =>
        {
            TopTextInfoLogic.show("兑换码无效");
        });
    }
}