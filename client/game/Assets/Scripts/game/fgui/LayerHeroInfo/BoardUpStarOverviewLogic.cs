/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardUpStarOverviewData : IShowData
{
    public int heroId;
}
public partial class BoardUpStarOverviewLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.closeBtn.onClick.Set(dispose);
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
    }

    private void refreshUI()
    {
        var heroData = HeroSystemUtils.getHeroDataById(showData.heroId);
        
        var attrDict = new Dictionary<int, float>();
        GUnitStarConfig.getGDic().forEachValue(starConfig =>
        {
            if (starConfig.starSmall <= heroData.starLevel)
            {
                foreach (var attrArr in starConfig.attribute)
                {
                    attrDict.TryGetValue((int) attrArr[0], out var attrVal);
                    attrDict[(int) attrArr[0]] = attrVal + attrArr[1];
                }
            }
        });

        var attrIdList = new List<int>() {GAttributeType.HpUp,  GAttributeType.PhysicsUp, GAttributeType.DefUp};
        model.attrList.itemRenderer = (index, item) =>
        {
            var attrId = attrIdList[0];
            attrDict.TryGetValue(attrId, out var attrVal);
            var strValue = EquipSystemUtils.getAttrStrValue(attrId, attrVal);
            
            var textItem = item as ItemHeroInfoStarText;
            textItem.nameLb.text = strValue.Item1;
            textItem.valLb.text = "+" + strValue.Item2;
        };
        model.attrList.numItems = attrIdList.Count;
    }
}