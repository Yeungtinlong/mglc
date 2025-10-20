public partial class UIBattleNewData : IShowData
{

}
public partial class UIBattleNewLogic : BaseLogic
{
    public void onViewBattleInfoShow()
    {
        hideViewBattleInfo();

        model.infoComp.viewBtn.selected = true;
        
        // 返回选择
        model.infoComp.viewBtn.title = ConstantUtils.returnSelectCardTxt;
    }

    public void onViewBattleInfoBindUIEvent()
    {
        // 显示三选一
        model.infoComp.viewBtn.onClick.Set(() =>
        {
            hideViewBattleInfo();
            DYBattleData.shareData().ui2BattleAction?.Invoke(new UI2BattleParam()
            {
                type = UI2BattleType.alterHelperState,
                helperState = EnumSysBattleState.selectCard,
            });
        });
    }

    /// <summary>
    /// 显示战斗信息
    /// </summary>
    public void showViewBattleInfo()
    {
        model.infoComp.visible = true;
    }

    /// <summary>
    /// 隐藏战斗信息
    /// </summary>
    public void hideViewBattleInfo()
    {
        model.infoComp.visible = false;
    }
}