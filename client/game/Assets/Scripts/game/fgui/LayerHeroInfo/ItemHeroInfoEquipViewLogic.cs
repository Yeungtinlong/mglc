/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroInfoEquipViewLogic : ItemLogic
{
    
    private List<ItemHeroInfoEquip> equipBtnList = new List<ItemHeroInfoEquip>();
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        equipBtnList.Add(model.equip1);
        equipBtnList.Add(model.equip2);
        equipBtnList.Add(model.equip3);
        equipBtnList.Add(model.equip4);
        equipBtnList.Add(model.equip5);
        equipBtnList.Add(model.equip6);
    }

    public void refreshUI(int heroId)
    {
        var heroData = HeroSystemUtils.getHeroDataById(heroId);
        foreach (var item in equipBtnList)
        {
            var key = int.Parse((string) item.data);
            heroData.equipDict.TryGetValue(key, out var uniqueId);
            var equipData = EquipSystemUtils.getEquipDataByUniqueId(uniqueId);
            if (equipData != null)
            {
                item.equipComp.logic.refreshUI(equipData);
                item.levelLb.text = item.equipComp.levelLb.text;
                item.levelLb.visible = equipData.level > 0;
                item.equipComp.levelLb.visible = false;
            }
            item.stateController.selectedIndex = equipData == null ? 0 : 1;
            item.redPoint.visible = HeroSystemUtils.canPutOnEquip(heroData.configId, key);
            item.selectIcon.visible = false;
            
            item.onClick.Set(() =>
            {
                setSelected(item);
                LayerHeroInfoLogic.instance.getHeroInfoEquipPage().logic.refreshEquipList(key);
            });
        }

        refreshEquipAttrUI(heroData);

        // 有生效的共鸣才播放动效
        if (EquipSystemUtils.hasValidEquipUnion(heroData))
        {
            model.t0.Play();
            model.t2.Play();
            model.unionController.selectedIndex = 1;
        }
        else
        {
            model.t0.Stop();
            model.t2.Stop();
            model.unionController.selectedIndex = 0;
        }

        model.unionRedPoint.visible = EquipSystemUtils.isShowEquipUnionRedPoint(heroId);
        var unionLevel = EquipSystemUtils.getValidEquipUnionLevel(heroData);
        model.unionLb.text = "共鸣" + (unionLevel > 0 ? $"{unionLevel}层" : "");
        
        // 共鸣
        model.unionBtn.onClick.Set(() =>
        {
            BoardEquipUnionLogic.show(new BoardEquipUnionData() {heroId = heroId});
        });
    }


    public void refreshEquipAttrUI(HeroData heroData)
    {
        model.attrList.visible = !heroData.isNotPutOnEquip();
        if (heroData.isNotPutOnEquip())
        {
            return;
        }
        
        var nameList = new List<string> {"法宝属性"};
        var attrList = new List<List<(int, float)>>();
        
        var equipAttrList = HeroSystemUtils.getHeroEquipAttrList(heroData);
        attrList.Add(equipAttrList);

        var equipUnionAttrList = HeroSystemUtils.getHeroEquipUnionAttrList(heroData);
        if (equipUnionAttrList != null)
        {
            nameList.Add("共鸣属性");
            attrList.Add(equipUnionAttrList);
        }
        
        model.attrList.itemRenderer = (index, item) =>
        {
            (item as ItemHeroInfoEquipAttr)?.logic.refreshUI(nameList[index], attrList[index]);
        };
        model.attrList.numItems = attrList.Count;
    }
    
    
    public void setSelected(ItemHeroInfoEquip item)
    {
        foreach (var itemHeroInfoEquip in equipBtnList)
        {
            itemHeroInfoEquip.selectIcon.visible = itemHeroInfoEquip == item;
        }
    }
}