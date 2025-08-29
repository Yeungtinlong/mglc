/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class pageHeroInfoAttrLogic : ItemLogic
{
    private int _heroId;

    private bool isInitRedPoint;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();

        // 技能点击
        model.attrView.skillList.onClickItem.Set((context) =>
        {
            var skillItem = (ItemHeroInfoSkill) context.data;
            var index = model.attrView.skillList.GetChildIndex(skillItem);
            
            if (model.skillDetailView.visible && model.skillDetailView.stateController.selectedIndex == index)
            {
                hideSkillDetailUI();
                return;
            }

            showSkillDetailUI(skillItem.logic._skillId, index);
        });

        model.attrView.skillList.onClick.Set((context) => { context.StopPropagation(); });

        // 隐藏技能详情
        model.onClick.Set(hideSkillDetailUI);

        // 升级
        model.upgradeBtn.onClick.Set(() => { EventHeroLevelUpgradeData.create(_heroId).dispatch(); });

        model.resetBtn.onClick.Set(() => { BoardHeroResetLogic.show(new BoardHeroResetData() {heroId = _heroId}); });
    }

    public void refreshUI(int heroId)
    {
        _heroId = heroId;
        var heroData = HeroSystemUtils.getHeroDataById(heroId);
        if (heroData.isShowRedPoint())
        {
            heroData.updateRedPointState();
            EventRefreshRedPointData.create(GRedPointType.Hero).dispatch();
        }

        var unitConfig = GUnitConfig.getG(heroId);

        model.heroAnim.logic.bindAnim(unitConfig.animation);
        model.heroAnim.logic.playAnim(BattleAnimationName.idle, true);

        var power = BattleTools.getHeroPower(heroData);
        model.powerComp.valLb.text = $"{power}";

        // 星星
        model.starGroup.logic.refreshUI(heroData.starLevel, true);

        // 属性
        model.attrView.logic.refreshUI(unitConfig);
        model.upgradeBtn.visible = unitConfig.type == EnumBattleUnitType.hero;

        if (!isInitRedPoint)
        {
            initRedPoint();
            isInitRedPoint = true;
        }

        // 重生按钮
        model.resetBtn.visible = !heroData.isMainHero() && HeroSystemUtils.getHeroResetResList(_heroId).Count > 0;

        refreshRedPoint();
    }

    /// <summary>
    /// 显示技能详情
    /// </summary>
    /// <param name="skillId"></param>
    /// <param name="index"></param>
    private void showSkillDetailUI(int skillId, int index)
    {
        model.skillDetailView.visible = true;
        model.skillDetailView.logic.refreshUI(skillId);
        model.skillDetailView.stateController.selectedIndex = index;
    }

    /// <summary>
    /// 隐藏技能详情
    /// </summary>
    private void hideSkillDetailUI()
    {
        if (model.skillDetailView.visible)
        {
            model.skillDetailView.visible = false;
        }
    }

    /// <summary>
    /// 初始化红点
    /// </summary>
    private void initRedPoint()
    {
        // 升级按钮红点
        model.redPoint.logic.initConfigData(GRedPointType.HeroUpgrade);
        model.redPoint.logic.addRefreshConditionFunc(() =>
        {
            var heroData = HeroSystemUtils.getHeroDataById(_heroId);
            return HeroSystemUtils.canHeroUpgrade(heroData) ? 1 : 0;
        });
    }

    /// <summary>
    /// 刷新红点
    /// </summary>
    private void refreshRedPoint()
    {
        model.redPoint.logic.refreshRed();
    }

    /// <summary>
    /// 英雄升级事件
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onHeroLevelUpgrade(EventHeroLevelUpgradeData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            MainC.audio.playSound(AudioUtils.uiUpgradeSound);
            refreshUI(_heroId);
            model.attrView.effectObj.logic.playEffect();
        }
        else if (evt.code != ErrorCode.ERROR_CODE_RES_NOT_ENOUGH)
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
        }
    }


    /// <summary>
    /// 英雄重生
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onHeroReset(EventHeroResetData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refreshUI(_heroId);
        }
    }

    /// <summary>
    /// 英雄替换
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onHeroReplace(EventHeroReplaceData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refreshUI(_heroId);
        }
    }
    
    [BindSysEvent]
    private void onSendReward(EventSendRewardData evt)
    {
        refreshUI(_heroId);
    }
}