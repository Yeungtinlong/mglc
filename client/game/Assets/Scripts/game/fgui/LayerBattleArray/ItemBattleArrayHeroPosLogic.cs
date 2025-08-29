/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemBattleArrayHeroPosLogic : ItemLogic
{
    private int pos;

    public override void onParseFromParent()
    {
        base.onParseFromParent();
        pos = int.Parse(model.data.ToString());

        model.onClick.Set(() =>
        {
            if (pos > 10)
            {
                return;
            }
            MainC.audio.playSound(AudioUtils.uiClickSound);
            var evt = EventBattleArraySelectHeroData.create();
            evt.pos = pos - 1;
            evt.unitId = 0;
            evt.dispatch();
        });
        refreshInfo();
    }

    private void refreshInfo()
    {
        if (pos < 10)
        {
            refreshHeroPos();
        }
        else
        {
            var placeId = AdventureSystemUtils.getAdvPalceId();
            var waveCfg = GAdventureWaveConfigEx.getAdvWaveList(placeId)[0];
            var unitId = waveCfg.unitId[pos % 10 - 1];
            if (unitId > 0)
            {
                model.stateController.selectedIndex = 1;
            }
            else
            {
                model.stateController.selectedIndex = 0;
            }
        }
    }

    [BindSysEvent]
    private void onEventBattleArraySelectHeroData(EventBattleArraySelectHeroData evt)
    {
        if (pos > 10)
        {
            return;
        }

        refreshHeroPos();
    }

    private void refreshHeroPos()
    {
        var heroIdList = AdventureSystemUtils.getHeroIdList();
        if (heroIdList.Count >= pos)
        {
            if (heroIdList[pos - 1] > 0)
            {
                model.stateController.selectedIndex = 1;
            }
            else
            {
                model.stateController.selectedIndex = 0;
            }
        }
        else
        {
            model.stateController.selectedIndex = 0;
        }
    }
}