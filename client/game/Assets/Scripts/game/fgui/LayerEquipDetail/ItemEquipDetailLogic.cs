/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemEquipDetailLogic : ItemLogic
{
    private int _index;
    private int _heroId;
    private EquipData _equipData;
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.strengthenBtn.onClick.Set(() =>
        {
            var equipList = new List<EquipData> {_equipData};
            LayerEquipStrengthenLogic.show(new LayerEquipStrengthenData()
            {
                equipList = equipList
            });
        });
        
        // 穿戴
        model.putOnBtn.onClick.Set(onPutOn);
        
        // 取下
        model.takeOffBtn.onClick.Set(onTakeOff);
        
        // 替换
        model.replaceBtn.onClick.Set(onPutOn);
    }

    public void refreshUI(int index, int heroId, EquipData equipData)
    {
        _index = index;
        _heroId = heroId;
        _equipData = equipData;
        var equipConfig = GEquipmentConfig.getG(equipData.configId);
        
        model.equipComp.logic.refreshUI(equipData);
        model.nameLb.text = equipConfig.name;
        model.qualityLoader.url = GUnitQualityConfig.getG(equipConfig.quality).textIcon;

        // 主属性
        var mainAttrStrList = EquipSystemUtils.getEquipMainAttrStrList(equipData);
        model.mainAttrList.itemRenderer = (i, item) =>
        {
            var attrArr = mainAttrStrList[i];
            var textItem = (ItemEquipDetailText) item;
            textItem.textLb.text = $"{attrArr.Item1}：{attrArr.Item2}";
        };
        model.mainAttrList.numItems = mainAttrStrList.Count;

        // 副属性
        var minorAttrList = EquipSystemUtils.getEquipMinorAttrStrList(equipData);
        model.minorAttrList.itemRenderer = (index, item) =>
        {
            var attrArr = minorAttrList[index];
            var textItem = (ItemEquipDetailText1) item;
            textItem.textLb.text = $"{attrArr.Item1}：{attrArr.Item2}";
            textItem.numLb.text = $"{attrArr.Item3}";
            textItem.levelGroup.visible = attrArr.Item3 > 0;
            textItem.descLb.text = attrArr.Item4;
        };
        model.minorAttrList.numItems = minorAttrList.Count;
    }

    /// <summary>
    /// 穿戴
    /// </summary>
    private void onPutOn()
    {
        var evt = EventEquipPutOnData.create();
        evt.type = evt.putOnType();
        evt.indexList.Add(_index);
        evt.heroId = _heroId;
        evt.uniqueId = _equipData.uniqueId;
        evt.dispatch();
    }

    /// <summary>
    /// 取下
    /// </summary>
    private void onTakeOff()
    {
        var evt = EventEquipPutOnData.create();
        evt.type = evt.takeOffType();
        evt.indexList.Add(_index);
        evt.heroId = _heroId;
        evt.uniqueId = _equipData.uniqueId;
        evt.dispatch();
    }
}