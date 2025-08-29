/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardBattlePlaceInfoData : IShowData
{
    public int placeId;
}

public partial class BoardBattlePlaceInfoLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();

        model.boardComp.backBtn.onClick.Set(dispose);

        var placeCfg = GAdventurePlaceConfig.getG(showData.placeId);
        model.boardComp.infoLb.text = "关卡：" + placeCfg.chapter + "-" + showData.placeId % 100;
        var waveCfg = GAdventureWaveConfigEx.getAdvWaveList(showData.placeId)[0];
        List<int> unitList = new List<int>();
        for (var i = 0; i < waveCfg.unitId.Length; i++)
        {
            if (waveCfg.unitId[i] > 0)
            {
                unitList.Add(waveCfg.unitId[i]);
            }
        }

        model.heroList.itemRenderer = (index, item) =>
        {
            ItemHero itemHero = item as ItemHero;
            itemHero.logic.refreshMonsterUI(GUnitConfig.getG(unitList[index]),  showData.placeId);
        };
        model.heroList.numItems = unitList.Count;

        var resList = ResSystemUtils.genResDataList(waveCfg.reward);
        model.rewardList.itemRenderer = (index, item) =>
        {
            ItemRes itemRes = item as ItemRes;
            itemRes.logic.refreshUI(resList[index]);
            itemRes.onClick.Set(() =>
            {
                BoardBagResDetailLogic.show(new BoardBagResDetailData() {resData = resList[index]});
            });
        };
        model.rewardList.numItems = resList.Count;
    }
}