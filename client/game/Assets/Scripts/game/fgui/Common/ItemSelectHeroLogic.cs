/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemSelectHeroLogic : ItemLogic
{
    private int heroCfgId;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.onClick.Set(() =>
        {
            if (heroCfgId == 0)
            {
                return;
            }
            MainC.audio.playSound(AudioUtils.uiClickSound);
            if (model.selected)
            {
                var pos = isHaveEmptyPos();
                if (pos == -1)
                {
                    model.selected = false;
                    TopTextInfoLogic.show("位置已满!");
                    return;
                }
                var evt = EventBattleArraySelectHeroData.create();
                evt.pos = pos;
                evt.unitId = heroCfgId;
                evt.dispatch();
            }
            else
            {
                var heroIdList = AdventureSystemUtils.getHeroIdList();
                for (var i = 0; i < heroIdList.Count; i++)
                {
                    if (heroIdList[i] == heroCfgId)
                    {
                        var evt = EventBattleArraySelectHeroData.create();
                        evt.pos = i;
                        evt.unitId = 0;
                        evt.dispatch();
                        break;
                    }
                }
            }
        });
    }

    public void refreshInfo(int heroCfgId)
    {
        this.heroCfgId = heroCfgId;
        var heroIdList = AdventureSystemUtils.getHeroIdList();
        for (var i = 0; i < heroIdList.Count; i++)
        {
            if (heroIdList[i] == heroCfgId)
            {
                model.selected = true;
                return;
            }
        }
        model.selected = false;
    }

    private int isHaveEmptyPos()
    {
        var heroIdList = AdventureSystemUtils.getHeroIdList();

        for (var i = 0; i < heroIdList.Count; i++)
        {
            if (heroIdList[i] == 0)
            {
                return i;
            }
        }

        if (heroIdList.Count < 5)
        {
            return heroIdList.Count;
        }

        return -1;
    }
}