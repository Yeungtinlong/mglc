/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroInfoLogic : ItemLogic
{
    public long powerNum = -1;

    private string[] effectUrl = new string[5]
    {
        "effects/prefabs/effect_levelUp_1.prefab", "effects/prefabs/effect_attribute_1.prefab",
        "effects/prefabs/effect_attribute_2.prefab", "effects/prefabs/effect_attribute_3.prefab",
        "effects/prefabs/effect_attribute_4.prefab"
    };

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        refreshPowerNum();
    }

    public void refreshUI()
    {
        var mainHeroData = HeroSystemUtils.getMainHeroData();
        if (mainHeroData == null)
        {
            model.lvLb.text = "0";
            model.nameLb.text = "";
            model.hpLb.text = "0";
            model.atkLb.text = "0";
            model.defLb.text = "0";
            model.speedLb.text = "0";
            model.critLb.text = "0";
            var lvCfg = GUnitLevelConfig.getG(ConstantUtils.defauleMainHeroId * 1000 + 1);
            model.expLb.text = "0/" + lvCfg.exp;
            model.expProgress.fillAmount = 0;
            return;
        }

        model.lvLb.text = $"{mainHeroData.level}";
        var unitConfig = GUnitConfig.getG(mainHeroData.configId);
        model.nameLb.text = unitConfig.name;
        model.heroAnim.logic.bindAnim(unitConfig.animation);
        model.heroAnim.logic.playAnim(BattleAnimationName.idle, true);

        List<AttributeKVData> attributeKvDatas = new List<AttributeKVData>();
        BattleTools.initAttributeKvData(mainHeroData, ref attributeKvDatas);
        AttributePackage attributePackage = BattleTools.getAttributeKvDatasToAttributePackage(attributeKvDatas);
        model.hpLb.text = Math.Ceiling(attributePackage[GAttributeType.Hp]).ToString();
        model.atkLb.text = Math.Ceiling(attributePackage[GAttributeType.Physics]).ToString();
        model.defLb.text = Math.Ceiling(attributePackage[GAttributeType.Def]).ToString();
        model.speedLb.text = CommonUtils.doubleToPerStr1(attributePackage[GAttributeType.Haste]);
        model.critLb.text = CommonUtils.doubleToPerStr1(attributePackage[GAttributeType.Crit]);

        var nextLevelKey = mainHeroData.configId * 1000 + mainHeroData.level + 1;
        var nextLevelConfig = GUnitLevelConfig.getG(nextLevelKey);
        if (nextLevelConfig == null)
        {
            nextLevelConfig = GUnitLevelConfig.getG(nextLevelKey - 1);
        }

        model.expLb.text = mainHeroData.exp + "/" + nextLevelConfig.exp;
        model.expProgress.fillAmount = Math.Min((float) mainHeroData.exp / nextLevelConfig.exp, 1f);
    }

    [BindSysEvent]
    private void onEventEquipPutOnData(EventEquipPutOnData evt)
    {
        refreshUI();
    }

    [BindSysEvent]
    private void onEventEquipPutOnData(EventEquipUpgradeData evt)
    {
        refreshUI();
    }

    [BindSysEvent]
    private void onEventHeroLevelUpgradeData(EventHeroLevelUpgradeData evt)
    {
        refreshUI();
    }

    public void playEffect(int index)
    {
        model.effectObj.logic.reLoadEffect(effectUrl[index], () => { model.effectObj.logic.playEffect(); });
    }

    [BindSysEvent]
    private void onEventCloseLayerPrayHeroData(EventCloseLayerPrayHeroData evt)
    {
        addTimeOutFunc(() => { refreshUI(); }, 500);
    }

    [BindSysEvent]
    private void onEventPrayEndData(EventPrayEndData evt)
    {
        if (evt.prayInfo.type != GEventType.Unit)
        {
            refreshUI();
        }
    }

    [BindSysEvent]
    private void onEventCloseHeroAttrChangeData(EventCloseHeroAttrChangeData evt)
    {
        refreshPowerNum();
    }

    /// <summary>
    /// 刷新战力
    /// </summary>
    private void refreshPowerNum()
    {
        var heroData = HeroSystemUtils.getHeroDataById(ConstantUtils.defauleMainHeroId);
        if (heroData == null)
        {
            return;
        }

        // 战力
        var power = BattleTools.getHeroPower(heroData);
        TopPowerLogic.showTopPower(new TopPowerData() {curPower = this.powerNum, afterPower = power});
        this.powerNum = power;
    }
}