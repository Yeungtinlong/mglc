/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class LayerEquipListData : IShowData
{
}

public partial class LayerEquipListLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isNotFullScreen = true;
        model.backBtn.onClick.Set(dispose);

        // 装备列表
        model.equipList.onClickItem.Set((context) =>
        {
            var clickEquipData = (context.data as ItemEquip)?.logic._equipData;
            var equipList = new List<EquipData>();
            equipList.Add(clickEquipData);
            // 展示装备详情页
            BoardEquipDetailLogic.show(new BoardEquipDetailData()
            {
                _equipData = clickEquipData
            });
            // 展示装备强化页
            // LayerEquipStrengthenLogic.show(new LayerEquipStrengthenData()
            // {
            //     equipList = equipList
            // });

            if (clickEquipData.isShowRedPoint())
            {
                clickEquipData.updateRedPointState();
                EventRefreshRedPointData.create(GRedPointType.Equip).dispatch();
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
        var equipList = EquipSystemUtils.getEquipDataList();
        model.equipList.SetVirtual();
        model.equipList.itemRenderer = (index, item) =>
        {
            (item as ItemEquip)?.logic.refreshUI(equipList[index], true);
            (item as ItemEquip).redPoint.visible = equipList[index].isShowRedPoint();
        };
        model.equipList.numItems = equipList.Count;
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
    
    /// <summary>
    /// 刷新红点
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEventRefreshRedPoint(EventRefreshRedPointData evt)
    {
        if (evt.redPointId == GRedPointType.Equip)
        {
            refreshUI();
        }
    }
}