/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class pageHeroInfoStarLogic : ItemLogic
{
    public int _heroId;

    public List<int> _skillList;
    
    private long clickTime;
    
    private const string upEffectUrl = "effects/prefabs/effect_star_up.prefab";

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 升星
        model.upStarBtn.onClick.Set(() =>
        {
            if (TimeUtils.getLocalTimeSeconds() - clickTime >= 1)
            {
                EventHeroStarUpData.create(_heroId).dispatch();
            }
        });
        
        model.skill1.onClick.Set(() =>
        {
            BoardHeroSkillDetailLogic.show(new BoardHeroSkillDetailData() {skillId = _skillList[0]});
        });
        
        model.skill2.onClick.Set(() =>
        {
            BoardHeroSkillDetailLogic.show(new BoardHeroSkillDetailData() {skillId = _skillList[1]});
        });
        
        model.skill3.onClick.Set(() =>
        {
            BoardHeroSkillDetailLogic.show(new BoardHeroSkillDetailData() {skillId = _skillList[2]});
        });
        
        model.skill4.onClick.Set(() =>
        {
            if (_skillList.Count > 3)
            {
                BoardHeroSkillDetailLogic.show(new BoardHeroSkillDetailData() {skillId = _skillList[3]});
            }
            else
            {
                MainC.audio.playSound(AudioUtils.uiClickSound);
            }
        });
    }

    public void refreshUI(int heroId, bool isShowEffect = false)
    {
        //技能列表
        var skillList = HeroSystemUtils.getHeroSkillList(heroId);
        
        _heroId = heroId;
        _skillList = skillList;
        
        model.skill1.logic.refreshUI(skillList[0]);
        model.skill2.logic.refreshUI(skillList[1]);
        model.skill3.logic.refreshUI(skillList[2]);
        model.skill4.logic.refreshUI(skillList.Count > 3 ? skillList[3] : 0);
        
        model.light1.stateController.selectedIndex = HeroSystemUtils.isUnlockSkill(heroId, 2) ? 1 : 0;
        model.light2.stateController.selectedIndex = HeroSystemUtils.isUnlockSkill(heroId, 3) ? 1 : 0;
        model.light3.stateController.selectedIndex = HeroSystemUtils.isUnlockSkill(heroId, 4) ? 1 : 0;

        var nextSkillId = HeroSystemUtils.getNextUnlockSkill(heroId);
        if (nextSkillId > 0)
        {
            var nextConfig = GBattleSkillConfig.getG(nextSkillId);
            model.tipLb.setTextParams(nextConfig.name, "Lv." + nextConfig.level);
        }
        else
        {
            model.tipLb.text = "技能已全部激活";
        }
        
        // 星星列表
        var heroData = HeroSystemUtils.getHeroDataById(heroId);
        model.starGroup.logic.refreshUI(heroData.starLevel, true, isShowEffect);
        
        var stage = heroData.starLevel / 5;
        var starNum = heroData.starLevel % 5;
        model.starLb.text = $"{stage}星{starNum}阶";

        // 升星加成
        var key = 1000 + heroData.starLevel;
        var starConfig = GUnitStarConfig.getG(key + 1);
        if (starConfig == null)
        {
            starConfig = GUnitStarConfig.getG(key);
        }
        
        // 升星加成
        float attrVal = 0;
        float upAttrVal = 0;
        GUnitStarConfig.getGDic().forEachValue(starConfig =>
        {
            if (starConfig.starSmall <= heroData.starLevel)
            {
                attrVal += starConfig.attribute[0][1];
            } 
            else if (starConfig.starSmall == heroData.starLevel + 1)
            {
                upAttrVal = starConfig.attribute[0][1];
            }
        });
        model.attrValLb.text = "+" + CommonUtils.doubleToPerStr1(attrVal);
        model.attrUpLb.setTextParams(CommonUtils.doubleToPerStr1(upAttrVal));
        model.attrUpGroup.visible = upAttrVal > 0;

        // 进度条
        var unitConfig = GUnitConfig.getG(heroId);
        var starResNum =ResSystemUtils.getResCount(unitConfig.starResId);
        model.progressLb.text = $"{starResNum}/{starConfig.piece}";
        model.progressBar.fillAmount = Math.Min((float) starResNum / starConfig.piece, 1);
        model.pieceBtn.logic.setInfo(unitConfig.starResId,(int)starResNum);
        
        // 特效
        if (isShowEffect)
        {
            model.upEffect.logic.loadEffect(upEffectUrl, () => { model.upEffect.logic.playEffect(); });
        }

        // 红点
        model.redPoint.visible = HeroSystemUtils.isShowHeroStarRedPoint(heroId);
    }
    
    
    /// <summary>
    /// 升星
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onHeroStarUp(EventHeroStarUpData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            MainC.audio.playSound(AudioUtils.uiUpgradeSound);
            refreshUI(_heroId, true);
            
            var skillId = HeroSystemUtils.getUnlockOrUpgradeSkill(_heroId);
            if (skillId > 0)
            {
                clickTime = TimeUtils.getLocalTimeSeconds();
                addTimeOutFunc(() =>
                {
                    BoardHeroInfoSkillUpLogic.show(new BoardHeroInfoSkillUpData {skillId = skillId});
                }, 1000);
            }
        }
        else if (evt.code != ErrorCode.ERROR_CODE_RES_NOT_ENOUGH)
        {
            MainC.audio.playSound(AudioUtils.uiClickSound);
        }
    }

    [BindSysEvent]
    private void onSendReward(EventSendRewardData evt)
    {
        refreshUI(_heroId);
    }
}