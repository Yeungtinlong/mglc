/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Linq;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardHeroReplaceSelectData : IShowData
{
    public int heroId;
}
public partial class BoardHeroReplaceSelectLogic : BaseLogic
{
    private int selectedHeroId;
    
    public override void onShow()
    {
        // Ctrl.log("[BoardHeroReplaceSelect] model 显示 ...");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.closeBtn.onClick.Set(dispose);
        
        model.heroList.onClickItem.Set((context) =>
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
            var headItem = (ItemHeroReplaceHead) context.data;
            selectedHeroId = headItem.logic.heroId;
        });
        
        model.confirmBtn.onClick.Set(() =>
        {
            if (selectedHeroId > 0)
            {
                ItemHeroReplaceLogic.instance.selectedHeroId = selectedHeroId;
                ItemHeroReplaceLogic.instance.refreshReplaceHeroUI();
                dispose();
            }
            else
            {
                if (ItemHeroReplaceLogic.instance.selectedHeroId > 0)
                {
                    dispose();
                }
                else
                {
                    TopTextInfoLogic.show("请先选择英魂");
                }
            }
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
    }

    private void refreshUI()
    {
        var heroIdList = HeroSystemUtils.getHasHeroIdList();
        heroIdList = heroIdList.Where(heroId => heroId != showData.heroId).ToList();
        
        model.heroList.itemRenderer = (index, item) =>
        {
            var heroData = HeroSystemUtils.getHeroDataById(heroIdList[index]);
            var headItem = (item as ItemHeroReplaceHead);
            headItem?.logic.refreshUI(heroData);
            if (heroData.configId == ItemHeroReplaceLogic.instance.selectedHeroId)
            {
                headItem.selected = true;
            }
        };
        model.heroList.numItems = heroIdList.Count;
    }
}