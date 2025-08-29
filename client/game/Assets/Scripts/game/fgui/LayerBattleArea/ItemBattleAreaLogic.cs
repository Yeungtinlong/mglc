/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class ItemBattleAreaLogic : ItemLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();

        addIntervalFunc(onUpdateHandle);
    }

    public override void onShow()
    {
        // Ctrl.log("[ItemBattleArea] model 显示完成 ...");
        
        refreshUI();
    }


    public void refreshUI()
    {
        var mainHeroId = HeroSystemUtils.getMainHeroData().configId;
        var heroIdList = AdventureSystemUtils.getHeroIdList();
        var refreshHeroList = new List<int>();
        var len = heroIdList.Count;
        for (int i = 0; i < len; i++)
        {
            var heroId = heroIdList[i];
            if (heroId >0 && heroId != mainHeroId)
            {
                refreshHeroList.Add(heroId);
            }
        }
        refreshHeroList.Add(mainHeroId);//主角在最后
        model.heroList.itemRenderer = (index, obj) =>
        {
            var roleItem = obj as ItemSpineAnim;
            var unitConfig = GUnitConfig.getG(refreshHeroList[index]);
            roleItem.logic.bindAnim(unitConfig.animation,scale: unitConfig.key == mainHeroId?1:0.8f);
            roleItem.logic.playAnim(BattleAnimationName.run, true);
        };
        model.heroList.numItems = refreshHeroList.Count;
    }

    public void onUpdateHandle(int delay)
    {
        moveBg(model.bg1);
        moveBg(model.bg2);
        moveBg(model.tree1,0.5f);
        moveBg(model.tree2,0.5f);
    }

    public void moveBg(GObject bgImage, float speed = 1)
    {
        bgImage.x -= speed;
        if(bgImage.x <= -1500) bgImage.x = 1500;
    }
    
    [BindSysEvent]
    private void onEventBattleArraySelectHeroData(EventBattleArraySelectHeroData evt)
    {
       refreshUI();
    }
}