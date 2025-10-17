/// <summary>
/// 炮台
/// </summary>
public partial class UIBattleLogic : BaseLogic
{
    public void onViewInfoShow()
    {
        hideViewInfo();

        model.contentComp.infoComp.viewBtn.selected = true;
    }

    public void onViewInfoBindUIEvent()
    {
        model.contentComp.infoComp.viewBtn.onClick.Set(() =>
        {
            hideViewInfo();
            viewInfoShowCard();
        });
    }

    /// <summary>
    /// 显示战斗信息
    /// </summary>
    public void showViewInfo()
    {
        model.contentComp.infoComp.visible = true;
    }

    /// <summary>
    /// 隐藏战斗信息
    /// </summary>
    public void hideViewInfo()
    {
        model.contentComp.infoComp.visible = false;
    }
}