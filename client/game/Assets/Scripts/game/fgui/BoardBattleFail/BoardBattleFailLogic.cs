/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardBattleFailData : IShowData
{
    public long battleSerialId;
    public List<int> heroList;
}

public partial class BoardBattleFailLogic : BaseLogic
{
    private const string effectUrl1 = "effects/ui_battle_fail_1.prefab";
    private const string effectUrl2 = "effects/ui_battle_fail_2.prefab";

    private bool topEffectLoaded = false;
    private bool bottomEffectLoaded = false;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isNotFullScreen = true;
        model.backBtn.onClick.Set(clickBackBtn);
        model.goBtn.onClick.Set(nextBtn);

        model.topEffectObj.logic.loadEffect(effectUrl1, () =>
        {
            topEffectLoaded = true;
            refreshUI();
        });
        model.bottomEffectObj.logic.loadEffect(effectUrl2, () =>
        {
            bottomEffectLoaded = true;
            refreshUI();
        });
    }

    public void refreshUI()
    {
        if (!topEffectLoaded || !bottomEffectLoaded)
        {
            return;
        }

        var rewardList = DYBattleData.serialData(showData.battleSerialId).battleResultRewardList;
        model.typeControl.selectedIndex = rewardList.Count > 0 ? 1 : 0;
        model.topEffectObj.logic.playEffect();
        model.bottomEffectObj.logic.playEffect();
        model.showAni.Play(() =>
        {
            model.rewardList.itemRenderer = (index, item) =>
            {
                ItemRes itemRes = item as ItemRes;
                itemRes.logic.refreshRewardUI(rewardList[index]);
            };
            model.rewardList.numItems = rewardList.Count;

            var mainHeroId = HeroSystemUtils.getMainHeroData().configId;
            var refreshHeroList = new List<int>();
            var len = showData.heroList.Count;
            for (int i = 0; i < len; i++)
            {
                var heroId = showData.heroList[i];
                if (heroId > 0 && heroId != mainHeroId)
                {
                    refreshHeroList.Add(heroId);
                }
            }

            refreshHeroList.Add(mainHeroId); //主角在最后
            model.heroList.itemRenderer = (index, item) =>
            {
                addTimeOutFunc(() =>
                {
                    ItemBattleResultHero itemHero = item as ItemBattleResultHero;
                    var unitCfg = GUnitConfig.getG(refreshHeroList[index]);
                    itemHero.heroComp.logic.refreshHeroDataUI(unitCfg);
                    itemHero.alpha = 0;
                    var tmpUnitId = BattleDamageStatsUtils.getMaxDamageUnit(showData.battleSerialId);
                    if (unitCfg.key == tmpUnitId)
                    {
                        itemHero.effectObj.logic.loadEffect("effects/prefabs/effect_battleMvp.prefab",
                            () => { itemHero.effectObj.logic.playEffect(); });
                    }

                    Tween.normal.create(0, 1, 400, (alpha) =>
                    {
                        if (IsDisposed() || itemHero.IsDisposed())
                        {
                            return;
                        }

                        itemHero.alpha = alpha;
                    });
                }, index * 70);
            };
            model.heroList.numItems = refreshHeroList.Count;
        });

        var count = GameC.ad.haveTimes(GAdvertType.DoubleReward);
        model.gAd.visible = rewardList.Count > 0 && count > 0;
        model.adCountLb.text = "今日次数：[color=#A0C635]" + count + "[/color]/" +
                               GAdvertTypeConfig.getG(GAdvertType.DoubleReward).dayCount;
        model.adBtn.logic.initAD(GAdvertType.DoubleReward, (result) =>
        {
            if (result.resultData.code == ResultData.OK)
            {
                model.gAd.visible = false;
                EventSendRewardData.create(rewardList, EnumSendRewardType.doubleReward).dispatch();
            }
        });

        var battleData = GPlayer.data.adventure.runningBattleDict[showData.battleSerialId];
        var placeCfg = GAdventurePlaceConfig.getG(battleData.placeId);
        model.itemBg.proLb.setTextParams((battleData.progress).ToString(), placeCfg.waveArr.Length.ToString());
    }

    public void clickBackBtn()
    {
        dispose();
        LayerBattleLogic.dispose();
        LayerBattleArrayLogic.dispose();
    }

    public void nextBtn()
    {
        dispose();
        LayerBattleLogic.dispose();
    }
}