/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemBattleAreaNodeLogic : ItemLogic
{
    private int id = 0;

    public override void onParseFromParent()
    {
        base.onParseFromParent();
        id = int.Parse(model.data.ToString());
        refreshInfo();
    }

    private void refreshInfo()
    {
        var placeCfg = GAdventurePlaceConfigEx.getAdvPlaceCfg(AdventureSystemUtils.getAdvChapterId(), id - 1);
        if (placeCfg == null)
        {
            // Ctrl.log("[ItemBattleAreaNodeLogic.refreshInfo] 战斗节点刷新失败，不存在该地点,chapterId" +
            //               AdventureSystemUtils.getAdvChapterId() + ",id:" + (id - 1));
            return;
        }

        model.placeLb.text = placeCfg.chapter + "-" + placeCfg.place % 100;
        var state = AdventureSystemUtils.getAdvPlaceState(placeCfg.place);
        model.stateController.selectedIndex = state;
        model.typeController.selectedIndex = placeCfg.type == 1 ? EnumAdvPlaceType.small : EnumAdvPlaceType.big;
        model.onClick.Set(() =>
        {
            BoardBattlePlaceInfoLogic.show(new BoardBattlePlaceInfoData() {placeId = placeCfg.place});
        });
    }

    [BindSysEvent]
    public void onEventBattleResultData(EventBattleResultData evt)
    {
        refreshInfo();
    }
}