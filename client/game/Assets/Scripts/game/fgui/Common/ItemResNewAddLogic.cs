public partial class ItemResNewAddLogic : ItemLogic
{
    public int resId;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        model.addBtn.onClick.Set(() => { });
    }

    public void refreshUI(int resId)
    {
        this.resId = resId;
        model.resComp.iconLoader.url = GItemConfig.getG(resId).icon1;
        model.resComp.numLb.text = ResSystemUtils.getResCount(resId).ToString();
    }
}