/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class LayerEquipDetailData : IShowData
{
    //英雄id
    public int heroId;
    
    //英雄装备索引
    public int equipIndex;
    
    //装备数据
    public EquipData _equipData;
}
public partial class LayerEquipDetailLogic : BaseLogic
{

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isNotFullScreen = true;
        model.backBtn.onClick.Set(dispose);
        
        model.equipList.onClickItem.Set((context) =>
        {
            var equipItem = (ItemEquipDetailEquip) context.data;
            onEquipClick(equipItem);
        });
        
        model.clickImg.onClick.Set(dispose);
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
    }

    private void refreshUI()
    {
        var equipType = getEquipType();
        var uniqueId = showData._equipData == null ? "" : showData._equipData.uniqueId;
        
        var heroData = HeroSystemUtils.getHeroDataById(showData.heroId);
        var curPower = BattleTools.getHeroPower(heroData);
        var tmpHeroData = heroData.clone();
        
        var equipList = EquipSystemUtils.getDetailEquipDataList(equipType, uniqueId, showData.equipIndex, showData.heroId);
        model.equipList.itemRenderer = (index, item) =>
        {
            var equipItem = (item as ItemEquipDetailEquip);
            equipItem.logic.refreshUI(equipList[index]);
            tmpHeroData.putOnEquip(showData.equipIndex, equipList[index].uniqueId);
            var afterPower = BattleTools.getHeroPower(tmpHeroData);
            var diff = afterPower - curPower;
            equipItem.powerController.selectedIndex = diff > 0 ? 0 : 1;
            equipItem.valLb.text = Math.Abs(afterPower - curPower).ToString();
        };
        model.equipList.numItems = equipList.Count;

        refreshDetailUI(showData._equipData);

        model.maskController.selectedIndex = showData.equipIndex - 1;
    }

    /// <summary>
    /// 刷新装备详情
    /// </summary>
    /// <param name="equipData"></param>
    private void refreshDetailUI(EquipData equipData, bool isShowCompareView = false)
    {
        var tmpEquipData = showData._equipData;
        if (tmpEquipData == null)
        {
            tmpEquipData = equipData;
        }

        model.detailComp1.visible = tmpEquipData != null;
        if (tmpEquipData != null)
        {
            model.detailComp1.logic.refreshUI(showData.equipIndex, showData.heroId, tmpEquipData);
            model.detailComp1.putOnBtn.visible = showData._equipData == null;
            model.detailComp1.takeOffBtn.visible = showData._equipData != null;
        }
        
        if (isShowCompareView && showData._equipData != null)
        {
            model.detailComp2.visible = true;
            model.detailComp2.logic.refreshUI(showData.equipIndex, showData.heroId, equipData);
            model.detailComp2.replaceBtn.visible = true;
        }
        else
        {
            model.detailComp2.visible = false;
        }
    }


    /// <summary>
    /// 刷新战力
    /// </summary>
    /// <param name="equipData"></param>
    private void refreshPowerUI(EquipData equipData)
    {
        model.powerGroup.visible = equipData != null;
        if (equipData != null)
        {
            var heroData = HeroSystemUtils.getHeroDataById(showData.heroId);
            var tmpHeroData = heroData.clone();
            tmpHeroData.putOnEquip(showData.equipIndex, equipData.uniqueId);
            //当前战力
            var curPower = BattleTools.getHeroPower(heroData);
            //穿戴后战力
            var afterPower = BattleTools.getHeroPower(tmpHeroData);
            model.colorController.selectedIndex = afterPower >= curPower ? 0 : 1;
            model.curPowerValLb.text = $"{curPower}";
            model.afterPowerValLb.text = $"{afterPower}";
        }
    }

    /// <summary>
    /// 点击装备
    /// </summary>
    private void onEquipClick(ItemEquipDetailEquip equipItem)
    {
        refreshDetailUI(equipItem.logic._equipData, true);
        refreshPowerUI(equipItem.logic._equipData);
    }
    
    /// <summary>
    /// 获取装备类型
    /// </summary>
    /// <returns></returns>
    private int getEquipType()
    {
        return showData.equipIndex > 3 ? 2 : 1;
    }
    
    
    /// <summary>
    /// 装备穿戴/取下
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEquipPutOn(EventEquipPutOnData evt)
    {
        // if (evt.isPutOnType())
        // {
        //     var equipData = EquipSystemUtils.GetEquipDataByUniqueId(evt.uniqueId);
        //     showData._equipData = equipData;
        // } 
        // else if (evt.isTakeOffType())
        // {
        //     showData._equipData = null;
        // }
        // refreshUI();
        
        dispose();
    }
    
    /// <summary>
    /// 装备升级
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEquipUpgrade(EventEquipUpgradeData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refreshUI();
        }
    }

    public override void onDispose()
    {
        dispose(-1);
    }
}