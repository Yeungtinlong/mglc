/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class pageHeroInfoEquipLogic : ItemLogic
{
    private int _heroId;

    private int selectedIndex = 0;

    // 装备列表选中的index
    private int equipListSelectedIndex = -1;
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 一键穿戴
        model.putOnAllBtn.onClick.Set(putOnAll);
        
        // 一键取下
        model.takeOffAllBtn.onClick.Set(takeOffAll);
        
        model.equipList.onClickItem.Set((context) =>
        {
            var equipItem = (ItemHeroInfoEquip1) context.data;
            onEquipClick(equipItem);
        });
        
        model.mask.onClick.Set(() =>
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
            refreshUI(_heroId);
        });
    }

    public void refreshUI(int heroId)
    {
        _heroId = heroId;
        selectedIndex = 0;
        equipListSelectedIndex = -1;
        var heroData = HeroSystemUtils.getHeroDataById(heroId);
        
        // 战力
        var power = BattleTools.getHeroPower(heroData);
        model.powerComp.valLb.text = $"{power}";
        
        // 装备
        model.equipView.logic.refreshUI(heroId);

        refreshEquipListUI();
        
        hideEquipDetailView();
    }


    private void refreshEquipListUI()
    {
        var equipList = EquipSystemUtils.getDetailEquipDataList(0);
        model.equipList.itemRenderer = (index, item) =>
        {
            var equipItem = (item as ItemHeroInfoEquip1);
            equipItem.logic.refreshUI(equipList[index]);
        };
        model.equipList.numItems = equipList.Count;
    }
    
    /// <summary>
    /// 一键穿戴
    /// </summary>
    private void putOnAll()
    {
        var physicsEquipList = EquipSystemUtils.getDetailEquipDataList(EnumEquipType.physics);
        var hpEquipList = EquipSystemUtils.getDetailEquipDataList(EnumEquipType.hp);

        if (physicsEquipList.Count == 0 && hpEquipList.Count == 0)
        {
            TopTextInfoLogic.show("没有可穿戴的法宝");
            return;
        }

        var evt = EventEquipPutOnData.create();
        evt.type = evt.putOnAllType();
        evt.heroId = _heroId;
        evt.dispatch();
    }
    
    /// <summary>
    /// 一键取下
    /// </summary>
    private void takeOffAll()
    {
        var heroData = HeroSystemUtils.getHeroDataById(_heroId);
        if (heroData.equipDict.Count == 0)
        {
            TopTextInfoLogic.show("已取下所有法宝");
            return;
        }
        
        var evt = EventEquipPutOnData.create();
        evt.type = evt.takeOffAllType();
        evt.heroId = _heroId;
        evt.dispatch();
    }


    /// <summary>
    /// 刷新装备列表
    /// </summary>
    public void refreshEquipList(int equipIndex)
    {
        if (selectedIndex == equipIndex)
        {
            refreshUI(_heroId);
            return;
        }
        selectedIndex = equipIndex;
        var heroData = HeroSystemUtils.getHeroDataById(_heroId);
        heroData.equipDict.TryGetValue(equipIndex, out var uniqueId);
        var equipType = EquipSystemUtils.getEquipType(equipIndex);
        
        var curPower = BattleTools.getHeroPower(heroData);
        var tmpHeroData = heroData.clone();
        
        var equipList = EquipSystemUtils.getDetailEquipDataList(equipType, uniqueId, equipIndex, _heroId);
        model.equipList.itemRenderer = (index, item) =>
        {
            var equipItem = (item as ItemHeroInfoEquip1);
            equipItem.logic.refreshUI(equipList[index]);
            tmpHeroData.putOnEquip(equipIndex, equipList[index].uniqueId);
            var afterPower = BattleTools.getHeroPower(tmpHeroData);
            var diff = afterPower - curPower;
            equipItem.powerController.selectedIndex = diff > 0 ? 1 : diff < 0 ? 2 : 0;
            equipItem.valLb.text = Math.Abs(afterPower - curPower).ToString();
        };
        model.equipList.numItems = equipList.Count;

        var equipData = EquipSystemUtils.getEquipDataByUniqueId(uniqueId);
        if (equipData != null)
        {
            refreshDetailUI(equipData);
        }
    }
    
    /// <summary>
    /// 点击装备
    /// </summary>
    private void onEquipClick(ItemHeroInfoEquip1 equipItem)
    {
        if (model.equipList.selectedIndex == equipListSelectedIndex)
        {
            equipListSelectedIndex = -1;
            if (selectedIndex > 0)
            {
                equipItem.selected = false;
                var heroData = HeroSystemUtils.getHeroDataById(_heroId);
                heroData.equipDict.TryGetValue(selectedIndex, out var uniqueId);
                if (string.IsNullOrEmpty(uniqueId))
                {
                    hideEquipDetailView();
                }
                else
                {
                    refreshDetailUI(equipItem.logic._equipData);
                }
            }
            else
            {
                refreshUI(_heroId);
            }
        }
        else
        {
            equipListSelectedIndex = model.equipList.selectedIndex;
            refreshDetailUI(equipItem.logic._equipData, true);
        }
    }
    
    
    /// <summary>
    /// 刷新装备详情
    /// </summary>
    /// <param name="equipData"></param>
    private void refreshDetailUI(EquipData equipData, bool isShowCompareView = false)
    {
        var heroData = HeroSystemUtils.getHeroDataById(_heroId);
        model.equipDetailController.selectedIndex = 0;
        if (selectedIndex == 0)
        {
            model.detailComp1.visible = true;
            model.detailComp1.logic.refreshUI(selectedIndex, _heroId, equipData);

            var equipmentConfig = GEquipmentConfig.getG(equipData.configId);
            model.detailComp1.putOnBtn.visible = heroData.getEmptyEquipIndex(equipmentConfig.type) > 0;
            model.detailComp1.takeOffBtn.visible = false;
            model.mask.visible = true;
            model.detailComp1.currentLb.visible = false;
            EventShowHeroInfoArrowData.create(false).dispatch();
            return;
        }
        
        heroData.equipDict.TryGetValue(selectedIndex, out var uniqueId);
        // 已穿戴装备
        var putOnEquipData = EquipSystemUtils.getEquipDataByUniqueId(uniqueId);
        
        var tmpEquipData = putOnEquipData;
        if (tmpEquipData == null)
        {
            tmpEquipData = equipData;
        }
        
        model.detailComp1.visible = tmpEquipData != null;
        if (tmpEquipData != null)
        {
            model.detailComp1.logic.refreshUI(selectedIndex, _heroId, tmpEquipData);
            model.detailComp1.putOnBtn.visible = putOnEquipData == null;
            model.detailComp1.takeOffBtn.visible = putOnEquipData != null;
            model.detailComp1.currentLb.visible = isShowCompareView && putOnEquipData != null;
            model.mask.visible = true;
        }

        if (tmpEquipData != null)
        {
            EventShowHeroInfoArrowData.create(false).dispatch();
        }
        else
        {
            if (isShowCompareView && putOnEquipData != null)
            {
                EventShowHeroInfoArrowData.create(false).dispatch();
            }
            else
            {
                EventShowHeroInfoArrowData.create(true).dispatch();
            }
        }

        if (isShowCompareView && putOnEquipData != null)
        {
            model.detailComp2.visible = true;
            model.detailComp2.logic.refreshUI(selectedIndex, _heroId, equipData, putOnEquipData);
            model.detailComp2.replaceBtn.visible = true;
            model.equipDetailController.selectedIndex = 1;
        }
        else
        {
            model.detailComp2.visible = false;
        }
    }


    /// <summary>
    /// 隐藏装备详情
    /// </summary>
    public void hideEquipDetailView()
    {
        if (model.detailComp1.visible)
        {
            model.detailComp1.visible = false;
            EventShowHeroInfoArrowData.create(true).dispatch();
        }
        if (model.detailComp2.visible)
        {
            model.detailComp2.visible = false;
            EventShowHeroInfoArrowData.create(true).dispatch();
        }
        if (model.mask.visible)
        {
            model.mask.visible = false;
        }
    }
    
    
    /// <summary>
    /// 装备穿戴/取下
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEquipPutOn(EventEquipPutOnData evt)
    {
        if (evt.isPutOnAllType() && evt.isChange == false)
        {
            TopTextInfoLogic.show("已穿戴最高战力法宝");
        }
        else
        {
            refreshUI(_heroId);
        }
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
            refreshUI(_heroId);
        }
    }
    
    /// <summary>
    /// 法器共鸣
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEquipUnion(EventEquipUnionData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refreshUI(_heroId);
        }
    }
}