public partial class UIBattleNewData : IShowData
{

}
public partial class UIBattleNewLogic : BaseLogic
{
    public void onSelectPedestalShow()
    {
        model.selectPedestalComp.visible = false;
    }
    
    public void onSelectPedestalBindUIEvent()
    {
        // 重选能力
        model.selectPedestalComp.cardBtn.onClick.Set(() =>
        {
            DYBattleData.shareData().cardData.isReSelect = true;
            DYBattleData.shareData().ui2BattleAction?.Invoke(new UI2BattleParam()
            {
                type = UI2BattleType.alterHelperState,
                helperState = EnumSysBattleState.selectCard,
            });
        });
    }

    /// <summary>
    /// 显示选择基座
    /// </summary>
    public void showSelectPedestal()
    {
        model.selectPedestalComp.visible = true;

        model.selectPedestalComp.cardBtn.visible = DYBattleData.shareData().cardData.selectCardIdList.Count == 1;
    }
    
    /// <summary>
    /// 隐藏选择基座
    /// </summary>
    public void hideSelectPedestal()
    {
        model.selectPedestalComp.visible = false;
    }
    
}