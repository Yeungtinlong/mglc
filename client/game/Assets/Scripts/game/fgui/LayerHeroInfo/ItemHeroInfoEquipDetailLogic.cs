/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroInfoEquipDetailLogic : ItemLogic
{
    private int _index;
    private int _heroId;
    private EquipData _equipData;
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.strengthenBtn.onClick.Set(() =>
        {

            var equipDataList = HeroSystemUtils.getHeroEquipDataList(_heroId);
            var equipIndex = -1;
            for (var i = 0; i < equipDataList.Count; i++)
            {
                if (_equipData.uniqueId.Equals(equipDataList[i].uniqueId))
                {
                    equipIndex = i;
                    break;
                }
            }

            if (equipIndex < 0)
            {
                equipIndex = 0;
                equipDataList = new List<EquipData> {_equipData};
            }
            LayerEquipStrengthenLogic.show(new LayerEquipStrengthenData()
            {
                equipList = equipDataList,
                equipIndex = equipIndex,
                heroId = _heroId
            });
        });
        
        // 穿戴
        model.putOnBtn.onClick.Set(onPutOn);
        
        // 取下
        model.takeOffBtn.onClick.Set(onTakeOff);
        
        // 替换
        model.replaceBtn.onClick.Set(onPutOn);
    }

    public void refreshUI(int index, int heroId, EquipData equipData, EquipData compareEquipData = null)
    {
        _index = index;
        _heroId = heroId;
        _equipData = equipData;
        var equipConfig = GEquipmentConfig.getG(equipData.configId);
        
        model.equipComp.logic.refreshUI(equipData);
        model.nameLb.text = equipConfig.name;
        model.qualityLoader.url = GUnitQualityConfig.getG(equipConfig.quality).textIcon;
        model.typeController.selectedIndex = equipConfig.type - 1;

        // 主属性
        var mainAttrList = EquipSystemUtils.getEquipMainAttrList(equipData);
        List <ValueTuple<int, float, float>> compareMainAttrList = null;
        if (compareEquipData != null)
        {
            compareMainAttrList = EquipSystemUtils.getEquipMainAttrList(compareEquipData);
        }
        model.mainAttrList.itemRenderer = (i, item) =>
        {
            var attrTuple = mainAttrList[i];
            var textItem = (ItemHeroInfoEquipDetailText) item;
            var strValue = EquipSystemUtils.getAttrStrValue(attrTuple.Item1, attrTuple.Item2);
            textItem.textLb.text = $"{strValue.Item1}：{strValue.Item2}";

            if (compareMainAttrList != null)
            {
                var compareAttrTuple = compareMainAttrList[i];
                var diff = attrTuple.Item2 - compareAttrTuple.Item2;
                textItem.stateController.selectedIndex = diff == 0 ? 0 : diff > 0 ? 1 : 2;
            }
        };
        model.mainAttrList.numItems = mainAttrList.Count;

        // 副属性
        var minorAttrList = EquipSystemUtils.getEquipMinorAttrList(equipData);
        model.minorAttrList.itemRenderer = (index, item) =>
        {
            var attrTuple = minorAttrList[index];
            var textItem = (ItemHeroInfoEquipDetailText1) item;
            var strValue = EquipSystemUtils.getAttrStrValue(attrTuple.Item1, attrTuple.Item2);
            textItem.textLb.text = $"{strValue.Item1}：{strValue.Item2}";

            // textItem.numLb.text = $"{attrArr.Item3}";
            // textItem.levelGroup.visible = attrArr.Item3 > 0;
            textItem.descLb.text = GAttributeConfig.getG(attrTuple.Item1).attributeDesc;
            textItem.gradeController.selectedIndex = getMinorAttrGraderIndex(equipData.minorAttrRateDict[attrTuple.Item1]);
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

    /// <summary>
    /// 获取副属性评级
    /// </summary>
    /// <param name="minorAttrRate"></param>
    /// <returns></returns>
    private int getMinorAttrGraderIndex(float minorAttrRate)
    {
        var graderNum = 1;
        foreach (var graderArr in GConstant.equipmentGrade)
        {
            if (minorAttrRate >= graderArr[0] && minorAttrRate <= graderArr[1])
            {
                graderNum = (int) graderArr[2];
            }
        }

        return graderNum - 1;
    }
}