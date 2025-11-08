public partial class NoThxBtnLogic : ItemLogic
{
    public override void onShow()
    {
        model.thxLb.text = GLanguageConfig.getText("fangqifuhuo");
    }
}