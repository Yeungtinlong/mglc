/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class ItemResLogic : ItemLogic
{
    public ResData _resData;
    public EquipData _equipData;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        // 资源点击
        model.onClick.Set(onClickRes);
    }


    /// <summary>
    /// 通用刷新资源
    /// </summary>
    /// <param name="resData"></param>
    public void refreshUI(ResData resData)
    {
        refreshResUI(resData);
    }

    /// <summary>
    /// 刷新奖励数据
    /// </summary>
    /// <param name="rewardData"></param>
    public void refreshRewardUI(RewardData rewardData)
    {
        _resData = null;
        _equipData = null;
        if (rewardData.rewardType == EnumRewardType.res)
        {
            refreshResUI(ResSystemUtils.getRewardDataToResData(rewardData));
        }
        else if (rewardData.rewardType == EnumRewardType.equip)
        {
            refreshEquipUI(rewardData.equipData);
        }
    }

    /// <summary>
    /// 刷新资源
    /// </summary>
    /// <param name="resData"></param>
    public void refreshResUI(ResData resData)
    {
        _resData = resData;
        var resConfig = GResConfig.getG(resData.resID);
        model.nameLb.text = resConfig.describe;
        model.iconLoader.url = resConfig.icon;
        model.numLb.text = resData.count.ToString();
        model.qualityLoader.url = GUnitQualityConfig.getG(resConfig.quality).frame;
        model.numLb.visible = true;
        model.levelLb.visible = false;
    }
    
    /// <summary>
    /// 刷新装备
    /// </summary>
    /// <param name="equipData"></param>
    public void refreshEquipUI(EquipData equipData)
    {
        _equipData = equipData;
        var equipConfig = GEquipmentConfig.getG(equipData.configId);

        model.qualityLoader.url = GUnitQualityConfig.getG(equipConfig.quality).frame;
        model.iconLoader.url = equipConfig.icon;
        model.nameLb.text = equipConfig.name;
        model.numLb.visible = false;
        model.levelLb.visible = equipData.level > 0;
        model.levelLb.setTextParams("" + equipData.level);
    }

    /// <summary>
    /// 点击资源
    /// </summary>
    public void onClickRes()
    {
        if (_resData != null)
        {
            BoardBagResDetailLogic.show(new BoardBagResDetailData()
            {
                resData = _resData
            });
            if (_resData.isShowRedPoint())
            {
                _resData.updateRedPointState();
                EventRefreshRedPointData.create(GRedPointType.BagEntry).dispatch();
            }
        }
        else if (_equipData!= null)
        {
            // 展示装备详情页
            BoardEquipDetailLogic.show(new BoardEquipDetailData()
            {
                _equipData = _equipData,
                isHideUpgradeBtn = true
            });
        }
    }
}