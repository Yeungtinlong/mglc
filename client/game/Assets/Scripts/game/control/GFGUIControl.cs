/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using FairyGUI;
using ShineEngine;
using UnityEngine;
/// <summary>
/// 主程FGUI相关组件资源
/// </summary>
public class GFGUIControl : FGUIControl
{
    public override void init()
    {
        base.init();
        UIObjectFactory.SetTextExtension(() => new GFGUITextField());
        //FGUI多语言关联
        getlanguage = (text) =>
        {
            GLanguageConfig lc = GLanguageConfig.getG(text);
            if (lc == null)
            {
                return text;
            }
            return lc.getStr(CommonSetting.languageType);
        };
#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK || SHINE_SDK_DYSDK)
#if DY_MINI_GAME
	Stage.keyboardInput = true;
	Stage.inst.keyboard = new DyKeyboard();
#else
	Stage.keyboardInput = true;
	Stage.inst.keyboard = new WeChatKeyboard();
#endif
		
#endif
    }
    public override Vector2 getResolutionInfo()
    {
        return new Vector2(750, 1667);
    }
    public override void onAdapterScreen()
    {
        Vector2 info = getResolutionInfo();
        GRoot.inst.SetContentScaleFactor((int) info.x, (int) info.y,
            UIContentScaler.ScreenMatchMode.MatchHeight);
    }
    /// <summary>
    /// 预缓存FGUI
    /// </summary>
    /// <param name="list"></param>
    public override void onPreLoadPackage(SList<string> list)
    {
        // auto load start
        // list.add(nameof(TopBox));
    }
    /**
     *显示一个新的view
     */
    protected override void onShowView(BaseLogic logic)
    {
        base.onShowView(logic);
        // Ctrl.log("[GFGUIControl] 显示:" + logic.name);
    }
    /**
     * 删除一个新的view
     */
    protected override void onDisposeView(BaseLogic logic)
    {
        base.onDisposeView(logic);
        // Ctrl.log("[GFGUIControl] 销毁:" + logic.name);
    }
    /**
	 * 此方法内容由FGUI工具生成不需要手动修改
	 */
    protected override void onRegisteredCom()
    {
        // base.onRegisteredCom();
        // auto add start

		// auto add pkg Expand
		itemDebugCtrlGroup.KEYS.registFGUI();
		DebugPanel.KEYS.registFGUI();

		// auto add pkg LayerHero
		ItemBattleEntry.KEYS.registFGUI();
		LayerHero.KEYS.registFGUI();
		ItemHeroInfo.KEYS.registFGUI();
		ItemFuncBtn.KEYS.registFGUI();
		ItemRune.KEYS.registFGUI();

		// auto add pkg Shine
		SystemAccountInput.KEYS.registFGUI();
		BoardKefu.KEYS.registFGUI();
		SystemRealName.KEYS.registFGUI();
		itemRealNameTIps.KEYS.registFGUI();
		SystemMessage.KEYS.registFGUI();
		SystemLoading.KEYS.registFGUI();
		SystemTransformScene.KEYS.registFGUI();

		// auto add pkg TopGame
		TopEffect.KEYS.registFGUI();

		// auto add pkg SystemMask
		SystemMask.KEYS.registFGUI();

		// auto add pkg TopTextInfo
		TopTextInfo.KEYS.registFGUI();

		// auto add pkg UIBattle
		ItemBattleSkillBtn.KEYS.registFGUI();
		ItemBattleRoleGroup.KEYS.registFGUI();
		ItemBattleRole.KEYS.registFGUI();
		BoardBattleEventSelect.KEYS.registFGUI();
		ItemBattleBloodPro.KEYS.registFGUI();
		ItemBattleRoleSkill.KEYS.registFGUI();
		ItemBattleRoleInfo.KEYS.registFGUI();

		// auto add pkg TopInfo
		ItemHead.KEYS.registFGUI();
		ItemResAdd.KEYS.registFGUI();
		TopInfo.KEYS.registFGUI();

		// auto add pkg Common
		ItemRedPoint.KEYS.registFGUI();
		ItemSpineAnim.KEYS.registFGUI();
		ItemResBtn.KEYS.registFGUI();
		ItemRoleAni.KEYS.registFGUI();
		ItemRes.KEYS.registFGUI();
		ItemHeroInfoNavButton.KEYS.registFGUI();
		ItemPower.KEYS.registFGUI();
		ItemHeroInfoSkill.KEYS.registFGUI();
		ItemResText.KEYS.registFGUI();
		ItemHeroInfoSkillDetail.KEYS.registFGUI();
		ItemHeroInfoSkillText.KEYS.registFGUI();
		ItemEffectObj.KEYS.registFGUI();
		ItemStarGroup.KEYS.registFGUI();
		ItemBoardComp.KEYS.registFGUI();
		ItemAttrTxt2.KEYS.registFGUI();
		ItemHero.KEYS.registFGUI();
		ItemSelectHero.KEYS.registFGUI();
		ItemStar.KEYS.registFGUI();
		ItemHeroInfoText.KEYS.registFGUI();
		ItemRes1.KEYS.registFGUI();
		ItemAttrTxt.KEYS.registFGUI();

		// auto add pkg LayerHeroInfo
		pageHeroInfoAttr.KEYS.registFGUI();
		pageHeroInfoEquip.KEYS.registFGUI();
		ItemHeroInfoEquip1.KEYS.registFGUI();
		ItemHeroInfoEquipDetail.KEYS.registFGUI();
		ItemHeroInfoEquipDetailText.KEYS.registFGUI();
		ItemHeroInfoEquipDetailText1.KEYS.registFGUI();
		ItemHeroInfoEquipAttr.KEYS.registFGUI();
		ItemHeroInfoEquip.KEYS.registFGUI();
		ItemHeroInfoEquipView.KEYS.registFGUI();
		ItemHeroInfoAttrView.KEYS.registFGUI();
		ItemHeroInfoAttrText.KEYS.registFGUI();
		ItemHeroInfoEquipAttrText.KEYS.registFGUI();
		pageHeroInfoStar.KEYS.registFGUI();
		ItemHeroInfoStarSkill.KEYS.registFGUI();
		ItemHeroInfoStarLight.KEYS.registFGUI();
		BoardUpStarOverview.KEYS.registFGUI();
		ItemHeroInfoStarText.KEYS.registFGUI();
		BoardHeroInfoAttrDetail.KEYS.registFGUI();
		BoardHeroInfoSkillUp.KEYS.registFGUI();
		LayerHeroInfo.KEYS.registFGUI();

		// auto add pkg LayerMagic
		ItemMagic.KEYS.registFGUI();

		// auto add pkg LayerHeroList
		LayerHeroList.KEYS.registFGUI();

		// auto add pkg LayerBag
		LayerBag.KEYS.registFGUI();
		pageRes.KEYS.registFGUI();
		pagePiece.KEYS.registFGUI();
		BoardBagResUpDetail.KEYS.registFGUI();
		BoardBagResDetail.KEYS.registFGUI();
		ItemBagResDetailFrom.KEYS.registFGUI();

		// auto add pkg LayerEquipList
		LayerEquipList.KEYS.registFGUI();
		ItemEquip.KEYS.registFGUI();

		// auto add pkg LayerEquipStrengthen
		LayerEquipStrengthen.KEYS.registFGUI();
		ItemEquipStrengthenTop.KEYS.registFGUI();
		ItemEquipStrengthenText.KEYS.registFGUI();
		ItemEquipStrengthenIndicator.KEYS.registFGUI();
		ItemEquipStrenthtenRes.KEYS.registFGUI();

		// auto add pkg LayerBattleArea
		ItemBattleArea.KEYS.registFGUI();
		ItemBattleArenaChapterBtn.KEYS.registFGUI();
		LayerBattleArea.KEYS.registFGUI();
		ItemBattleAreaNode.KEYS.registFGUI();
		ItemBattleAreaBoxBtn.KEYS.registFGUI();

		// auto add pkg LayerBattleArray
		LayerBattleArray.KEYS.registFGUI();
		ItemBattleArrayRemoveBtn.KEYS.registFGUI();
		ItemBattleArrayHeroPos.KEYS.registFGUI();

		// auto add pkg LayerEquipDetail
		LayerEquipDetail.KEYS.registFGUI();
		ItemEquipDetail.KEYS.registFGUI();
		ItemEquipDetailText.KEYS.registFGUI();
		ItemEquipDetailText1.KEYS.registFGUI();
		ItemEquipDetailEquip.KEYS.registFGUI();
		BoardEquipDetail.KEYS.registFGUI();

		// auto add pkg BoardGetSelectCard
		ItemSelectCardFly.KEYS.registFGUI();
		BoardGetSelectCard.KEYS.registFGUI();
		ItemSelectCard.KEYS.registFGUI();

		// auto add pkg CommonFloatingText
		ItemFloatingTextGroup.KEYS.registFGUI();
		ItemFloatingTextInfo.KEYS.registFGUI();
		ItemFloatingText.KEYS.registFGUI();

		// auto add pkg BoardBattlePlaceInfo
		BoardBattlePlaceInfo.KEYS.registFGUI();

		// auto add pkg LayerBattle
		ItemBattleNavBtn.KEYS.registFGUI();
		ItemBattleSkillBtn.KEYS.registFGUI();
		ItemBattleRoleGroup.KEYS.registFGUI();
		LayerBattle.KEYS.registFGUI();
		ItemBattleRole.KEYS.registFGUI();
		BoardBattleEventSelect.KEYS.registFGUI();
		ItemBattleCard.KEYS.registFGUI();
		ItemBattleCardSkillBtn.KEYS.registFGUI();
		ItemBattleCardDetail.KEYS.registFGUI();
		ItemBattleBloodPro.KEYS.registFGUI();
		ItemBattleRoleSkill.KEYS.registFGUI();
		ItemBattleRoleInfo.KEYS.registFGUI();
		ItemBattleRoleShowSkill.KEYS.registFGUI();
		ItemBattleSpineEffectGroup.KEYS.registFGUI();

		// auto add pkg BoardMonsterInfo
		BoardMonsterInfo.KEYS.registFGUI();

		// auto add pkg BoardBattleFail
		ItemBattlefail.KEYS.registFGUI();
		BoardBattleFail.KEYS.registFGUI();

		// auto add pkg BoardBattleWin
		ItemBattleResultHero.KEYS.registFGUI();
		BoardBattleWin.KEYS.registFGUI();

		// auto add pkg BoardSetting
		BoardSetting.KEYS.registFGUI();
		ItemMusicSlider.KEYS.registFGUI();
		ItemSoundSlider.KEYS.registFGUI();

		// auto add pkg TopPower
		TopPower.KEYS.registFGUI();

		// auto add pkg BoardPrayInfo
		ItemMask.KEYS.registFGUI();
		BoardPrayInfo.KEYS.registFGUI();

		// auto add pkg LayerHeroAttrChange
		LayerHeroAttrChange.KEYS.registFGUI();
		ItemHeroAttrChange.KEYS.registFGUI();

		// auto add pkg BoardPrayHero
		BoardPrayHero.KEYS.registFGUI();

		// auto add pkg BoardPrayItem
		BoardPrayItem.KEYS.registFGUI();

		// auto add pkg BoardIdle
		ItemIdlePlaceNav.KEYS.registFGUI();
		BoardIdle.KEYS.registFGUI();
		ItemIdlePlaceBtn.KEYS.registFGUI();
		ItemIdleResSpeed.KEYS.registFGUI();
		BoardIdleFast.KEYS.registFGUI();
		ItemIdleResBtn.KEYS.registFGUI();

		// auto add pkg BoardAd
		ItemAdBtn.KEYS.registFGUI();

		// auto add pkg BoardEquipUnion
		ItemEquipUnion.KEYS.registFGUI();
		BoardEquipUnion.KEYS.registFGUI();

		// auto add pkg BoardCommonReward
		BoardCommonReward.KEYS.registFGUI();

		// auto add pkg BoardHeroReset
		BoardHeroReset.KEYS.registFGUI();
		ItemHeroReset.KEYS.registFGUI();
		ItemHeroReplace.KEYS.registFGUI();
		ItemHeroReplaceHead.KEYS.registFGUI();
		ItemHeroResetNavBtn.KEYS.registFGUI();
		BoardHeroReplaceSelect.KEYS.registFGUI();

		// auto add pkg BoardBattlePause
		BoardBattlePause.KEYS.registFGUI();

		// auto add pkg BoardHeroSkillDetail
		BoardHeroSkillDetail.KEYS.registFGUI();

		// auto add pkg BoardChapterReward
		BoardChapterReward.KEYS.registFGUI();
		ItemChapterRewardRes.KEYS.registFGUI();
		ItemChapterRewardList.KEYS.registFGUI();
		ItemChapterReward.KEYS.registFGUI();

		// auto add end
    }
}