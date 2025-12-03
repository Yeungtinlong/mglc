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
            UIContentScaler.ScreenMatchMode.MatchWidth);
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

		// auto add pkg Common
		ItemRedPoint.KEYS.registFGUI();
		NoThxBtn.KEYS.registFGUI();
		ItemEffectObj.KEYS.registFGUI();
		ItemRes.KEYS.registFGUI();
		ItemResAdd.KEYS.registFGUI();
		ItemDiamondBuyBtn.KEYS.registFGUI();
		ItemAdBuyBtn.KEYS.registFGUI();
		ItemOverBuyBtn.KEYS.registFGUI();
		ItemShopDiamonBuyBtn.KEYS.registFGUI();
		ItemShopShareBtn.KEYS.registFGUI();
		ItemShopAdBuyBtn.KEYS.registFGUI();
		ItemResNewAdd.KEYS.registFGUI();
		ItemResNew.KEYS.registFGUI();
		ItemShareBtn.KEYS.registFGUI();
		ItemReward.KEYS.registFGUI();
		ItemHead.KEYS.registFGUI();
		ItemPower.KEYS.registFGUI();
		TopLoading.KEYS.registFGUI();
		ItemRes1.KEYS.registFGUI();
		ItemFuncBtn.KEYS.registFGUI();
		ItemResEnergyAdd.KEYS.registFGUI();
		ItemStar.KEYS.registFGUI();
		ItemNullBtn.KEYS.registFGUI();

		// auto add pkg LayerHero
		LayerHero.KEYS.registFGUI();

		// auto add pkg UIBattle
		BoardBattleFail.KEYS.registFGUI();
		ItemBattleExitBtn.KEYS.registFGUI();
		ItemBattleRetryBtn.KEYS.registFGUI();
		BoardBattleWin.KEYS.registFGUI();
		ItemBattleDamageRankContent.KEYS.registFGUI();
		ItemBattleReward.KEYS.registFGUI();
		ItemBattleExp.KEYS.registFGUI();
		ItemBattleDamageRank.KEYS.registFGUI();
		ItemBattleTurretSelect.KEYS.registFGUI();
		ItemBattleSkill.KEYS.registFGUI();
		BoardBattleArriveEndStation.KEYS.registFGUI();
		BoardBattlePerfect.KEYS.registFGUI();
		BoardBattleRelive.KEYS.registFGUI();
		ItemBattleReliveBtn.KEYS.registFGUI();
		UIBattle.KEYS.registFGUI();
		ItemBattleContent.KEYS.registFGUI();
		ItemBattleStat.KEYS.registFGUI();
		ItemBattleStatUnit.KEYS.registFGUI();
		BoardBattleOver.KEYS.registFGUI();
		ItemCardChangeAd1Btn.KEYS.registFGUI();
		ItemBattleLoading.KEYS.registFGUI();
		ItemBattleStation.KEYS.registFGUI();
		ItemBattleBossIcon.KEYS.registFGUI();
		ItemBattleWarn.KEYS.registFGUI();
		ItemBattleWarnContent.KEYS.registFGUI();
		ItemBattleRed.KEYS.registFGUI();
		ItemBattleOverMonster.KEYS.registFGUI();
		BoardBattlePause.KEYS.registFGUI();
		ItemSelectCardContent.KEYS.registFGUI();
		ItemBattleInfo.KEYS.registFGUI();
		ItemSelectCardPutContent.KEYS.registFGUI();
		ItemCardReselectBtn.KEYS.registFGUI();
		UIBattleNew.KEYS.registFGUI();
		ItemBattleSelectPedestal.KEYS.registFGUI();
		ItemSelectCard.KEYS.registFGUI();
		ItemBattleViewBtn.KEYS.registFGUI();
		ItemCardChangeBtn.KEYS.registFGUI();
		ItemCardChangeAdBtn.KEYS.registFGUI();
		ItemSelectCardTarget.KEYS.registFGUI();

		// auto add pkg LayerMain
		LayerMain.KEYS.registFGUI();
		ItemMainGoBtn.KEYS.registFGUI();
		ItemMainGo.KEYS.registFGUI();
		ItemMainLevelRewardInfo.KEYS.registFGUI();
		ItemMainArrow.KEYS.registFGUI();
		ItemChapterLevelBtn.KEYS.registFGUI();
		ItemMainLevelPass.KEYS.registFGUI();
		ItemMainContent.KEYS.registFGUI();
		BoardLevelPerfectTip.KEYS.registFGUI();

		// auto add pkg UINavigation
		ItemNavigation.KEYS.registFGUI();
		UINavigation.KEYS.registFGUI();
		ItemNavigationContent.KEYS.registFGUI();

		// auto add pkg LayerGame
		LayerGame.KEYS.registFGUI();

		// auto add pkg LayerShop
		ItemShopDayRewardBtn.KEYS.registFGUI();
		ItemShopDayReward.KEYS.registFGUI();
		ItemShopReward.KEYS.registFGUI();
		LayerShop.KEYS.registFGUI();

		// auto add pkg LayerTurret
		ItemTurret.KEYS.registFGUI();
		ImteTurretLevelBtn.KEYS.registFGUI();
		BoardTurretInfo.KEYS.registFGUI();
		ItemTurretDesc.KEYS.registFGUI();
		ItemTurretAttr.KEYS.registFGUI();
		LayerTurret.KEYS.registFGUI();

		// auto add pkg LayerTrain
		LayerTrain.KEYS.registFGUI();

		// auto add pkg BoardMonster
		BoardNewMonster.KEYS.registFGUI();
		ItemNewMonsterDesc.KEYS.registFGUI();
		BoardMonster.KEYS.registFGUI();
		ItemMonsterInfo.KEYS.registFGUI();
		BoardLevelMonsterInfo.KEYS.registFGUI();
		ItemLevelMonsterInfo.KEYS.registFGUI();

		// auto add pkg BoardTicketShop
		BoardTicketShop.KEYS.registFGUI();
		ItemTicketShop.KEYS.registFGUI();
		BoardTicketBuy.KEYS.registFGUI();

		// auto add pkg BoardResDetail
		BoardResDetail.KEYS.registFGUI();

		// auto add pkg BoardRewardGet
		BoardRewardGet.KEYS.registFGUI();

		// auto add pkg BoardTask
		BoardTask.KEYS.registFGUI();
		ItemSign.KEYS.registFGUI();
		ItemTaskNavBtn.KEYS.registFGUI();
		ItemSignPage.KEYS.registFGUI();
		ItemTaskExp.KEYS.registFGUI();
		ItemTask.KEYS.registFGUI();
		ItemTaskPage.KEYS.registFGUI();
		ItemSignDay7.KEYS.registFGUI();

		// auto add pkg BoardSetting
		BoardGiftCode.KEYS.registFGUI();
		BoardFeedback.KEYS.registFGUI();
		BoardSetting.KEYS.registFGUI();
		ItemSettingBar.KEYS.registFGUI();

		// auto add end
    }
}