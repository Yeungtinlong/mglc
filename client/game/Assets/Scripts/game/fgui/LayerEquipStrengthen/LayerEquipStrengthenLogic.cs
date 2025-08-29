/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.Collections.Generic;
using System.Linq;
using ShineEngine;

public partial class LayerEquipStrengthenData : IShowData
{
    public List<EquipData> equipList;

    public int equipIndex;

    public int heroId;
}

public partial class LayerEquipStrengthenLogic : BaseLogic
{
    //当前装备数据
    public EquipData curEquipData;

    // 灵石数量
    public int spiritStoneNum;

    /// <summary>
    /// 当前法宝穿戴角色的战力
    /// </summary>
    private long powerNum = -1;

    public static LayerEquipStrengthenLogic instince;
    
    // 动画地址
    public string aniUrl = "generated/unit/uiAnimation_guide_finger.prefab";

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isNotFullScreen = true;
        model.backBtn.onClick.Set(dispose);
        instince = this;

        model.resList.onClickItem.Set(context =>
        {
            var item = (ItemEquipStrenthtenRes) context.data;
            onResClick(item);
        });

        // 强化
        model.strengthenBtn.onClick.Set((context) =>
        {
            context.StopPropagation();
            onStrengthenClick();
        });

        // 一键强化
        model.addBtn.onClick.Set(onAddClick);

        model.addEffectObj.logic.loadEffect("effects/prefabs/effect_equipment_add.prefab");
        model.upgradeEffectObj.logic.loadEffect("effects/prefabs/effect_equipment_levelUp.prefab");
        
        model.previousBtn.onClick.Set(() =>
        {
            if (showData.equipIndex == 0)
            {
                showData.equipIndex = showData.equipList.Count;
            }
            showData.equipIndex -= 1;
            onRefreshData();
        });
        
        model.nextBtn.onClick.Set(() =>
        {
            showData.equipIndex = (showData.equipIndex + 1) % showData.equipList.Count;
            onRefreshData();
        });
        
        model.onClick.Set(() =>
        {
            var curAin = model.fingerAniComp.logic.getCurrentAnim();
            if (!string.IsNullOrEmpty(curAin))
            {
                model.fingerAniComp.logic.resetAnim();
            }
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        spiritStoneNum = 0;
        curEquipData = showData.equipList[showData.equipIndex];
        refreshUI(curEquipData);
        refreshResUI();
    }

    private void refreshUI(EquipData equipData)
    {
        model.topView.equipComp.logic.refreshUI(equipData);
        refreshIndicatorUI();
        
        // 是否满级
        var isFullLevel = EquipSystemUtils.isFullLevel(equipData);

        model.previousBtn.visible = showData.equipList.Count > 1;
        model.nextBtn.visible = showData.equipList.Count > 1;

        model.nextLevelGroup.visible = !isFullLevel;
        if (!isFullLevel)
        {
            model.curLevelLb.setTextParams(equipData.level.ToString());
            model.nextLevelLb.text = (equipData.level + 1).ToString();
        }

        // 进度条
        if (!isFullLevel)
        {
            var upgradeExp = getUpgradeExp(equipData);
            model.expLb.text = $"{equipData.exp}/{upgradeExp}";
            model.progressBar.fillAmount = Math.Min(equipData.exp / (float) upgradeExp, 1);
        }
        else
        {
            model.expLb.text = "已满级";
            model.progressBar.fillAmount = 1f;
        }

        // 主属性
        var mainAttrStrList = EquipSystemUtils.getEquipMainAttrStrList(equipData);
        model.mainAttrList.itemRenderer = (index, item) =>
        {
            var mainAttrArr = mainAttrStrList[index];
            var textItem = item as ItemEquipStrengthenText;
            textItem.textLb.text = $"{mainAttrArr.Item1}: +{mainAttrArr.Item2}";
            textItem.nextController.selectedIndex = isFullLevel ? 0 : 1;
            if (!isFullLevel)
            {
                textItem.addVal.text = $"{mainAttrArr.Item3}";
            }
        };
        model.mainAttrList.numItems = mainAttrStrList.Count;

        // 副属性
        var minorAttrList = EquipSystemUtils.getEquipMinorAttrList(equipData);
        model.minorAttrList.itemRenderer = (index, item) =>
        {
            var attrTuple = minorAttrList[index];
            var textItem = item as ItemEquipStrengthenText;
            var strValue = EquipSystemUtils.getAttrStrValue(attrTuple.Item1, attrTuple.Item2);
            textItem.textLb.text = $"{strValue.Item1}: +{strValue.Item2}";
            textItem.stateController.selectedIndex = 1;
            // textItem.levelGroup.visible = attrArr.Item3 > 0;
            // textItem.numLb.text = attrArr.Item3.ToString();
            textItem.gradeController.selectedIndex = getMinorAttrGraderIndex(equipData.minorAttrRateDict[attrTuple.Item1]);
        };
        model.minorAttrList.numItems = minorAttrList.Count;
        model.tipsLb.visible = minorAttrList.Count < 4;
        if (model.tipsLb.visible)
        {
            // model.tipsLb.setTextParams(((equipData.level / 3 + 1) * 3).ToString());
        }
    }

    /// <summary>
    /// 刷新资源UI
    /// </summary>
    private void refreshResUI()
    {
        var equipDataList = EquipSystemUtils.getStrengthEquipDataList(curEquipData.uniqueId);
        model.resList.itemRenderer = (index, item) =>
        {
            (item as ItemEquipStrenthtenRes)?.logic.refreshUI(index, equipDataList[index]);
        };
        model.resList.numItems = equipDataList.Count;
        
        var stoneNum = ResSystemUtils.getResCount(GResType.SpiritStone);
        if (stoneNum > 0)
        {
            var resItem = (ItemEquipStrenthtenRes) model.resList.GetChildAt(0);
            resItem.subtractBtn.visible = spiritStoneNum > 0;
        }
    }

    
    /// <summary>
    /// 刷新指示器UI
    /// </summary>
    private void refreshIndicatorUI()
    {
        model.indicatorGroup.visible = showData.equipList.Count > 1;
        if (showData.heroId <= 0)
        {
            return;
        }

        var heroData = HeroSystemUtils.getHeroDataById(showData.heroId);
        var indicatorList = new List<ItemEquipStrengthenIndicator>
        {
            model.indic1, model.indic2, model.indic3, model.indic4, model.indic5, model.indic6
        };
        
        // selectedIndex, 0-未选中，1-无装备，2-选中
        for (var i = 0; i < indicatorList.Count; i++)
        {
            var indicatorItem = indicatorList[i];
            heroData.equipDict.TryGetValue(i + 1, out var equipId);
            
            var selectedIndex = string.IsNullOrEmpty(equipId) ? 1 : equipId.Equals(curEquipData.uniqueId) ? 2 : 0;
            indicatorItem.stateController.selectedIndex = selectedIndex;
        }
        
        model.heroLoader.url = GUnitConfig.getG(showData.heroId).head;
    }

    /// <summary>
    /// 添加灵石数量
    /// </summary>
    public void addSpiritStoneNum(int addNum = 1)
    {
        var num = ResSystemUtils.getResCount(GResType.SpiritStone);
        spiritStoneNum += addNum;
        if (spiritStoneNum > num)
        {
            spiritStoneNum = (int) num;
        }
    }
    
    /// <summary>
    /// 减少灵石数量
    /// </summary>
    public void subtractSpiritStoneNum()
    {
        if (spiritStoneNum > 0)
        {
            spiritStoneNum -= 1;
            var resItem = (ItemEquipStrenthtenRes) model.resList.GetChildAt(0);
            var total = ResSystemUtils.getResCount(GResType.SpiritStone);
            resItem.resComp.numLb.text = spiritStoneNum <= 0 ? $"{total}" : $"{spiritStoneNum}/{total}";
            resItem.subtractBtn.visible = spiritStoneNum > 0;
            
            var previewEquipData = curEquipData.clone();
            var selectedExp = countSelectedExp(resItem);
            EquipSystemUtils.addEquipExp(previewEquipData, selectedExp, true);
            refreshUI(previewEquipData);
        }
    }

    /// <summary>
    /// 点击资源
    /// </summary>
    private void onResClick(ItemEquipStrenthtenRes resItem)
    {
        var previewEquipData = curEquipData.clone();
        // 已选中的经验
        var selectedExp = countSelectedExp(resItem);
        if (selectedExp > 0)
        {
            EquipSystemUtils.addEquipExp(previewEquipData, selectedExp);
        }

        if (resItem.stateController.selectedIndex == 0 || resItem.typeContrlller.selectedIndex == 1)
        {
            var isFullLevel = EquipSystemUtils.isFullLevel(previewEquipData);
            if (isFullLevel)
            {
                TopTextInfoLogic.show("已满级");
                return;
            }
        }

        var mainHeroData = HeroSystemUtils.getMainHeroData();
        // 装备
        if (resItem.typeContrlller.selectedIndex == 0)
        {
            if (resItem.stateController.selectedIndex == 0)
            {
                var exp = EquipSystemUtils.countEquipSplitExp(resItem.logic._equipData);
                EquipSystemUtils.addEquipExp(previewEquipData, exp);
                if (previewEquipData.level > mainHeroData.level)
                {
                    showNotSurpassTips();
                    return;
                }
            }
            resItem.stateController.selectedIndex = resItem.stateController.selectedIndex == 0 ? 1 : 0;
        }
        // 资源
        else
        {
            EquipSystemUtils.addEquipExp(previewEquipData, 1);
            if (previewEquipData.level > mainHeroData.level)
            {
                showNotSurpassTips();
                return;
            }
            
            addSpiritStoneNum();
            var total = ResSystemUtils.getResCount(GResType.SpiritStone);
            resItem.resComp.numLb.text = $"{spiritStoneNum}/{total}";
            resItem.subtractBtn.visible = spiritStoneNum > 0;
        }

        selectedExp = countSelectedExp();
        previewEquipData = curEquipData.clone();
        EquipSystemUtils.addEquipExp(previewEquipData, selectedExp, true);
        refreshUI(previewEquipData);
    }


    /// <summary>
    /// 点击强化
    /// </summary>
    private void onStrengthenClick()
    {
        var isFullLevel = EquipSystemUtils.isFullLevel(curEquipData);
        if (isFullLevel)
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
            TopTextInfoLogic.show("已满级");
            return;
        }

        if (model.resList.numItems == 0)
        {
            EventShowResDetailData.create(GResType.SpiritStone).dispatch();
            return;
        }

        var equipList = getSelectedEquip();
        if (equipList.Count == 0 && spiritStoneNum <= 0)
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
            
            // 播放小手动画
            var curAin = model.fingerAniComp.logic.getCurrentAnim();
            if (string.IsNullOrEmpty(curAin))
            {
                model.fingerAniComp.logic.bindAnim(aniUrl);
                model.fingerAniComp.logic.playAnim("uiAnimation_guide_finger", true);
            }
            return;
        }

        EventEquipUpgradeData.create(curEquipData, equipList, spiritStoneNum).dispatch();
    }

    /// <summary>
    /// 点击一键添加
    /// </summary>
    private void onAddClick()
    {
        if (model.resList.numItems == 0)
        {
            EventShowResDetailData.create(GResType.SpiritStone).dispatch();
            return;
        }
        
        // 已选中的经验
        var selectedExp = countSelectedExp();

        var previewEquipData = curEquipData.clone();
        EquipSystemUtils.addEquipExp(previewEquipData, selectedExp);
        if (EquipSystemUtils.isFullLevel(previewEquipData))
        {
            TopTextInfoLogic.show("已满级");
            MainC.audio.playSound(AudioUtils.uiClickSound);
            return;
        }

        // 升级经验
        int upgradeExp = getUpgradeExp(previewEquipData);
        var needExp = upgradeExp - previewEquipData.exp;

        var mainHeroData = HeroSystemUtils.getMainHeroData();
        if (needExp > 0)
        {
            var tmpExp = 0;
            foreach (var gObject in model.resList.GetChildren())
            {
                var tmpItem = (ItemEquipStrenthtenRes) gObject;
                // 资源类型
                if (tmpItem.typeContrlller.selectedIndex == 1)
                {
                    var stoneNum = ResSystemUtils.getResCount(GResType.SpiritStone);
                    var leftNum = stoneNum - spiritStoneNum;
                    tmpExp = leftNum >= needExp ? needExp : (int) leftNum;
                    
                    EquipSystemUtils.addEquipExp(previewEquipData, tmpExp);
                    if (previewEquipData.level > mainHeroData.level)
                    {
                        if (tmpExp > 1)
                        {
                            tmpExp -= 1;
                        } 
                        else if (tmpExp == 1)
                        {
                            refreshPorgressUI(previewEquipData);
                            showNotSurpassTips();
                            return;
                        }
                    }

                    addSpiritStoneNum(tmpExp);
                    tmpItem.resComp.numLb.text = $"{spiritStoneNum}/{stoneNum}";
                    tmpItem.subtractBtn.visible = spiritStoneNum > 0;
                    if (tmpExp >= needExp)
                    {
                        break;
                    }
                }
                // 装备类型
                else if (tmpItem.typeContrlller.selectedIndex == 0 && tmpItem.stateController.selectedIndex == 0)
                {
                    var exp = EquipSystemUtils.countEquipSplitExp(tmpItem.logic._equipData);
                    EquipSystemUtils.addEquipExp(previewEquipData, exp);
                    if (previewEquipData.level > mainHeroData.level)
                    {
                        refreshPorgressUI(previewEquipData);
                        showNotSurpassTips();
                        return;
                    }
                    
                    tmpExp += EquipSystemUtils.countEquipSplitExp(tmpItem.logic._equipData);
                    tmpItem.stateController.selectedIndex = 1;
                    if (tmpExp >= needExp)
                    {
                        break;
                    }
                }
            }
        }

        var temSelectedExp = countSelectedExp();
        if (temSelectedExp > 0)
        {
            if (temSelectedExp - selectedExp == 0)
            {
                EventShowResDetailData.create(GResType.SpiritStone).dispatch();
                return;
            }
            previewEquipData = curEquipData.clone();
            EquipSystemUtils.addEquipExp(previewEquipData, temSelectedExp, true);
            refreshUI(previewEquipData);
            model.addEffectObj.logic.playEffect();
        }
        MainC.audio.playSound(AudioUtils.uiClickSound);
    }

    /// <summary>
    /// 刷新进度UI
    /// </summary>
    /// <param name="previewEquipData"></param>
    private void refreshPorgressUI(EquipData previewEquipData)
    {
        previewEquipData = curEquipData.clone();
        EquipSystemUtils.addEquipExp(previewEquipData, countSelectedExp(), true);
        refreshUI(previewEquipData);
    }

    /// <summary>
    /// 获取升级经验
    /// </summary>
    /// <returns></returns>
    private int getUpgradeExp(EquipData equipData)
    {
        var equipConfig = GEquipmentConfig.getG(equipData.configId);
        var qualityConfig = GEquipmentQualityConfig.getG(equipConfig.quality);
        var nextId = equipData.level + 1;
        var nextLevelConfig = GEquipmentLevelConfig.getG(nextId);
        if (nextId > qualityConfig.maxLevel || nextLevelConfig == null)
        {
            return 0;
        }

        var upgradeExp = (int) Math.Round(nextLevelConfig.exp * qualityConfig.expRate);
        return upgradeExp;
    }


    /// <summary>
    /// 获取选中的装备
    /// </summary>
    /// <returns></returns>
    private List<EquipData> getSelectedEquip()
    {
        var equipList = new List<EquipData>();
        foreach (var gObject in model.resList.GetChildren())
        {
            var tmpItem = (ItemEquipStrenthtenRes) gObject;
            // 选中状态
            if (tmpItem.stateController.selectedIndex == 1)
            {
                equipList.Add(tmpItem.logic._equipData);
            }
        }

        return equipList;
    }

    /// <summary>
    /// 获取选中经验
    /// </summary>
    /// <returns></returns>
    private int countSelectedExp(ItemEquipStrenthtenRes item = null)
    {
        var expNum = spiritStoneNum;
        foreach (var gObject in model.resList.GetChildren())
        {
            var tmpItem = (ItemEquipStrenthtenRes) gObject;
            var tmpEquipData = tmpItem.logic._equipData;
            if (tmpItem.stateController.selectedIndex == 1
                && (item == null || !tmpEquipData.uniqueId.Equals(item.logic._equipData?.uniqueId)))
            {
                expNum += EquipSystemUtils.countEquipSplitExp(tmpItem.logic._equipData);
            }
        }

        return expNum;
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

    private void showNotSurpassTips()
    {
        EventShowResUpDetailData.create(1).dispatch();
        MainC.audio.playSound(AudioUtils.uiClickSound);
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
            MainC.audio.playSound(AudioUtils.uiUpgradeSound);
            spiritStoneNum = 0;
            onRefreshData();
            model.upgradeEffectObj.logic.playEffect();
            
            if (curEquipData.heroId > 0)
            {
                long powerNum = BattleTools.getHeroPower(HeroSystemUtils.getHeroDataById(curEquipData.heroId));
                TopPowerLogic.showTopPower(new TopPowerData() {curPower = this.powerNum, afterPower = powerNum});
                this.powerNum = powerNum;
            }
        }
        else
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
        }
    }

    [BindSysEvent]
    private void onSendReward(EventSendRewardData evt)
    {
        refreshResUI();
    }
}