/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroReplaceLogic : ItemLogic
{
    private int heroId;

    public int selectedHeroId;
    
    public static ItemHeroReplaceLogic instance;
    
    public override void onShow()
    {
        // Ctrl.log("[ItemHeroReplace] model 显示完成 ...");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        instance = this;
        model.replaceHero.onClick.Set(() =>
        {
            BoardHeroReplaceSelectLogic.show(new BoardHeroReplaceSelectData() {heroId = heroId});
        });
    }

    public void refreshUI(int heroId)
    {
        this.heroId = heroId;
        var heroData = HeroSystemUtils.getHeroDataById(heroId);
        model.curHero.logic.refreshUI(heroData);
        model.curHero.selectIcon.visible = false;
        model.replaceHero.selectIcon.visible = false;
    }

    public void refreshReplaceHeroUI()
    {
        if (selectedHeroId > 0)
        {
            var heroData = HeroSystemUtils.getHeroDataById(selectedHeroId);
            model.replaceHero.logic.refreshUI(heroData);
        }
    }
}