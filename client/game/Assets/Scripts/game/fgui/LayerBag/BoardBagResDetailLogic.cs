/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using System.Linq;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardBagResDetailData : IShowData
{
    public ResData resData;
}

public partial class BoardBagResDetailLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.backBtn.onClick.Set(dispose);
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
    }

    private void refreshUI()
    {
        if (showData.resData.count == -2)
        {
            showData.resData.count = ResSystemUtils.getResCount(showData.resData.resID);
        }

        var resConfig = GResConfig.getG(showData.resData.resID);
        model.resComp.logic.refreshUI(showData.resData);
        model.resComp.numLb.visible = false;
        model.nameLb.text = resConfig.describe;
        model.numLb.text = showData.resData.count.ToString();
        model.descLb.text = resConfig.content;

        var getWayArr = resConfig.getWay;

        model.gotoList.itemRenderer = (index, item) =>
        {
            var btnItem = (ItemBagResDetailFrom) item;
            btnItem.titleLb.text = getWayArr[index];

            btnItem.typeController.selectedIndex = getWayArr[index] switch
            {
                "拔萝卜" => 1,
                "挂机奖励" => 2,
                "祈愿" => 3,
                "章节奖励" => 4,
                "广告" => 5,
                _ => 0
            };
        };
        model.gotoList.numItems = getWayArr.Length;

        var adType = getAdTypeByRes();
        if (adType != 0)
        {
            var count = GameC.ad.haveTimes(adType);
            if (count > 0)
            {
                ItemBagResDetailFrom item = ItemBagResDetailFrom.create();
                if (adType == GAdvertType.ResUnitPiece)
                {
                    var icon = GResConfig.getG(showData.resData.resID).icon;
                    item.titleLb.text = "获得<img src='" + icon + "' width='50' height='50'/>x" + GConstant.resUnitPiece;
                }
                else
                {
                    item.titleLb.text = GAdvertTypeConfig.getG(adType).content;
                }

                item.typeController.selectedIndex = 5;
                item.adBtn.logic.initAD(adType, (result) =>
                {
                    if (result.resultData.code == ResultData.OK)
                    {
                        var rewardData = getRewardDataByRes();
                        if (rewardData != null)
                        {
                            dispose();
                            EventSendRewardData.create(new List<RewardData>() {rewardData}).dispatch();
                        }
                    }
                });
                model.gotoList.AddChildAt(item, 0);
            }
        }

        model.gNum.visible = showData.resData.count >= 0;
    }

    public RewardData getRewardDataByRes()
    {
        if (showData.resData.resID == GResType.Shell)
        {
            return ResSystemUtils.GenRewardData(GConstant.resShell);
        }
        else if (showData.resData.resID == GResType.Copper)
        {
            return ResSystemUtils.GenRewardData(GConstant.resCopper);
        }
        else if (showData.resData.resID == GResType.PrayerRune)
        {
            return ResSystemUtils.GenRewardData(GConstant.resPrayerRune);
        }
        else if (showData.resData.resID == GResType.GinsengFruit)
        {
            return ResSystemUtils.GenRewardData(GConstant.resGinsengFruit);
        }
        else if (showData.resData.resID == GResType.UnitPiece_1 ||
                 showData.resData.resID == GResType.UnitPiece_101 ||
                 showData.resData.resID == GResType.UnitPiece_102 ||
                 showData.resData.resID == GResType.UnitPiece_103 ||
                 showData.resData.resID == GResType.UnitPiece_201 ||
                 showData.resData.resID == GResType.UnitPiece_202 ||
                 showData.resData.resID == GResType.UnitPiece_301 ||
                 showData.resData.resID == GResType.UnitPiece_302 ||
                 showData.resData.resID == GResType.UnitPiece_303
                )
        {
            RewardData rewardData = new RewardData();
            rewardData.rewardResId = showData.resData.resID;
            rewardData.rewardNum = GConstant.resUnitPiece;
            rewardData.rewardType = EnumRewardType.res;
            return rewardData;
        }
        else if (showData.resData.resID == GResType.SpiritStone)
        {
            return ResSystemUtils.GenRewardData(GConstant.resSpiritStone);
        }
        else if (showData.resData.resID == GResType.UnionStone)
        {
            return ResSystemUtils.GenRewardData(GConstant.resUnionStone);
        }

        return null;
    }

    public int getAdTypeByRes()
    {
        if (showData.resData.resID == GResType.Shell)
        {
            return GAdvertType.ResShell;
        }
        else if (showData.resData.resID == GResType.Copper)
        {
            return GAdvertType.ResCopper;
        }
        else if (showData.resData.resID == GResType.PrayerRune)
        {
            return GAdvertType.ResPrayerRune;
        }
        else if (showData.resData.resID == GResType.GinsengFruit)
        {
            return GAdvertType.ResGinsengFruit;
        }
        else if (showData.resData.resID == GResType.UnitPiece_1 ||
                 showData.resData.resID == GResType.UnitPiece_101 ||
                 showData.resData.resID == GResType.UnitPiece_102 ||
                 showData.resData.resID == GResType.UnitPiece_103 ||
                 showData.resData.resID == GResType.UnitPiece_201 ||
                 showData.resData.resID == GResType.UnitPiece_202 ||
                 showData.resData.resID == GResType.UnitPiece_301 ||
                 showData.resData.resID == GResType.UnitPiece_302 ||
                 showData.resData.resID == GResType.UnitPiece_303
                )
        {
            return GAdvertType.ResUnitPiece;
        }
        else if (showData.resData.resID == GResType.SpiritStone)
        {
            return GAdvertType.ResSpiritStone;
        }
        else if (showData.resData.resID == GResType.UnionStone)
        {
            return GAdvertType.ResUnionStone;
        }

        return 0;
    }
}