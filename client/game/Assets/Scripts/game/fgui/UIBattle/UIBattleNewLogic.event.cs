using ShineEngine;

public partial class UIBattleNewData : IShowData
{

}
public partial class UIBattleNewLogic : BaseLogic
{

    [BindSysEvent]
    public void onCardRefresh(EventCardRefreshData evt)
    {
        showSelectCard();
    }
}