/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class TopInfoData : IShowData
{
}

public partial class TopInfoLogic : BaseLogic
{
    public override void onShow()
    {
        // Ctrl.log("[TopInfo] model 显示 ...");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.copperCoin.logic.showInfo(GResType.Copper);
        model.shell.logic.showInfo(GResType.Shell); 
        model.itemHead.onClick.Set(() => { BoardSettingLogic.show(); });
        model.copperCoin.onClick.Set(() =>
        {
            BoardBagResDetailLogic.show(new BoardBagResDetailData()
            {
                resData = new ResData()
                {
                    resID = GResType.Copper,
                    count = -2,
                }
            });
        });
        model.shell.onClick.Set(() =>
        {
            BoardBagResDetailLogic.show(new BoardBagResDetailData()
            {
                resData = new ResData()
                {
                    resID = GResType.Shell,
                    count = -2,
                }
            });
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
    }

    private void refreshUI()
    {
        if (HeroSystemUtils.getMainHeroData() == null)
        {
            return;
        }
        
        var heroIdList = AdventureSystemUtils.getHeroIdList();
        long heroPower = 0;
        var len = heroIdList.Count;
        for (int i = 0; i < len; i++)
        {
            int unitId = heroIdList[i];
            if (unitId > 0)
            {
                var heroData = HeroSystemUtils.getHeroDataById(unitId);
                if (heroData != null) heroPower += BattleTools.getHeroPower(heroData);
            }
        }
        
        model.valueLb.text = heroPower.ToString();
    }

    [BindSysEvent]
    private void onEventCloseHeroAttrChangeData(EventCloseHeroAttrChangeData evt)
    {
        refreshUI();
    }

    [BindSysEvent]
    private void onEventEquipPutOnData(EventEquipPutOnData evt)
    {
        refreshUI();
    }

    [BindSysEvent]
    private void onEventEquipPutOnData(EventEquipUpgradeData evt)
    {
        refreshUI();
    }
    
    
    [BindSysEvent]
    private void onEventBattleArraySelectHeroData(EventBattleArraySelectHeroData evt)
    {
        refreshUI();
    }
    
    [BindSysEvent]
    private void onEventHeroLevelUpgradeData(EventHeroLevelUpgradeData evt)
    {
        refreshUI();
    }
    
    [BindSysEvent]
    private void onEventHeroStarUpData(EventHeroStarUpData evt)
    {
        refreshUI();
    }
    
    [BindSysEvent]
    private void onEventEquipUnionData(EventEquipUnionData evt)
    {
        refreshUI();
    }
}