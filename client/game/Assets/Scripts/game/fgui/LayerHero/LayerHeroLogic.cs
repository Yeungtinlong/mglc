using System;
using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using Spine;
using Spine.Unity;
using SprotoType;
using UnityEngine;
using EaseType = ShineEngine.EaseType;
using Object = UnityEngine.Object;

public partial class LayerHeroData : IShowData
{
    public int moduleType;
}

public partial class LayerHeroLogic : BaseLogic
{
    /// <summary>
    /// 背景特效
    /// </summary>
    private const string bgEffectUrl = "effects/effect_mainScreen_2.prefab";

    /// <summary>
    /// 背景文字特效
    /// </summary>
    private const string wordEffectUrl = "effects/effect_mainScreen_1.prefab";

    /// <summary>
    /// 萝卜spine动画
    /// </summary>
    private const string radishAnimUrl = "generated/unit/uiAnimation_1.prefab";

    /// <summary>
    /// 战斗spine动画
    /// </summary>
    private const string battleAnimUrl = "generated/unit/uiAnimation_battle_enter.prefab";

    /// <summary>
    /// 引导spine动画
    /// </summary>
    private const string uiAnimation_guide_1Url = "generated/unit/uiAnimation_guide_1.prefab";

    /// <summary>
    /// 拔萝卜引导动画
    /// </summary>
    private const string uiAnimation_guide_2Url = "generated/unit/uiAnimation_guide_2.prefab";

    // 小手动画地址
    public string fingerAniUrl = "generated/unit/uiAnimation_guide_finger.prefab";
    public string fingerAriName = "uiAnimation_guide_finger";

    public string battleBtnSaveKey = "battleBtnGuide";

    /// <summary>
    /// 萝卜待机动画
    /// </summary>
    private const string radishIdle1 = "idle1";

    private const string radishIdle2 = "idle2";
    private const string radishIdle3 = "idle3";
    private const string radishIdle4 = "idle4";

    /// <summary>
    /// 萝卜动画
    /// </summary>
    private SkeletonAnimation spineAnim;

    private TrackEntry _trackEntry1;
    private TrackEntry _trackEntry2;
    private TrackEntry _trackEntry3;

    /// <summary>
    /// 触发获得物品最小滑动距离
    /// </summary>
    public const float minMoveDis = -100;

    /// <summary>
    /// 触发获得物品滑动时间(毫秒)
    /// </summary>
    public const int minMoveTime = 100;

    /// <summary>
    /// 
    /// </summary>
    private Vector3 prayRuneInitPos = Vector3.zero;

    private Vector3 dragStartPos = Vector3.zero;
    private Vector3 dragCurPos = Vector3.zero;

    public int idleTime = 0;

    public const int idleMaxTime = 20000;

    public bool isPlayIdleSpineAnim = false;

    public float getMoveDis()
    {
        return dragCurPos.y - dragStartPos.y;
    }


    private bool isDragging = false;
    private bool isContinueDrag = false;


    /// <summary>
    /// 红点刷新规则
    /// </summary>
    public static int refreshIndex = 0;

    public Dictionary<int, Func<Vector3>> onPrayHandle = new Dictionary<int, Func<Vector3>>();


    public float flyTime = 0.8f;

    /// <summary>
    /// 飞资源的timeOut
    /// </summary>
    public int flyResTweenId1;

    /// <summary>
    /// 飞资源的timeOut
    /// </summary>
    public int flyResTweenId2;

    /// <summary>
    /// 按下时间
    /// </summary>
    public static int touchTime = 300;

    /// <summary>
    /// 滑动最大距离
    /// </summary>
    public static float moveDistance = 300;

    /// <summary>
    /// 是否主角升级
    /// </summary>
    private bool isMainHeroUpgrade = false;


    public override void onLoadEnd()
    {
        base.onLoadEnd();
        addTimeOutFunc((() => { MainC.audio.playMusic(GConstant.mainMusic, true); }), 1000);
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isNotFullScreen = true;

        // 法宝
        model.equipBtn.onClick.Set((ext) =>
        {
            if (isContinueDrag)
            {
                return;
            }

            if (!isContainsFireTip(EnumFuncionUnlockType.equip))
            {
                EventFuncUnlockFireTipData.create(EnumFuncionUnlockType.equip).dispatch();
            }

            LayerEquipListLogic.show();

            ext.StopPropagation();
        });

        // 背包
        model.bagBtn.onClick.Set((ext) =>
        {
            if (isContinueDrag)
            {
                return;
            }

            if (!isContainsFireTip(EnumFuncionUnlockType.bag))
            {
                EventFuncUnlockFireTipData.create(EnumFuncionUnlockType.bag).dispatch();
            }

            LayerBagLogic.show();
            ext.StopPropagation();
        });

        // 英魂
        model.heroBtn.onClick.Set((ext) =>
        {
            if (isContinueDrag)
            {
                return;
            }

            if (!isContainsFireTip(EnumFuncionUnlockType.hero))
            {
                EventFuncUnlockFireTipData.create(EnumFuncionUnlockType.hero).dispatch();
            }

            LayerHeroListLogic.show();
            ext.StopPropagation();
        });

        // 战斗
        model.battleAnim.onClick.Set(() =>
        {
            if (isContinueDrag)
            {
                return;
            }

            if (!isContainsFireTip(EnumFuncionUnlockType.battle))
            {
                EventFuncUnlockFireTipData.create(EnumFuncionUnlockType.battle).dispatch();
            }

            LayerBattleAreaLogic.show();
        });

        model.heroInfo.onClick.Set((ext) =>
        {
            if (isContinueDrag)
            {
                return;
            }

            var heroData = HeroSystemUtils.getHeroDataById(ConstantUtils.defauleMainHeroId);
            if (heroData != null)
            {
                LayerHeroInfoLogic.show(new LayerHeroInfoData {heroId = heroData.configId});
            }

            ext.StopPropagation();
        });

        model.onTouchEnd.Set(() =>
        {
            if (!MainC.save.getUserBool(battleBtnSaveKey)
                && GPlayer.data.user.funcUnlockList.Contains(EnumFuncionUnlockType.battle)
                && model.fingerAniComp.logic.isHaveAbumationClip(fingerAriName))
            {
                MainC.save.setUserBool(battleBtnSaveKey, true);
                model.fingerAniComp.logic.resetAnim();
            }

            if (GRoot.inst.touchTarget != model.clickRange)
            {
                return;
            }

            var count = ResSystemUtils.getResCount(GResType.PrayerRune);
            if (count <= 0)
            {
                EventShowResDetailData.create(GResType.PrayerRune).dispatch();
            }
        });

        refreshBtn();

        onPrayHandle.Add(GEventType.Attr,
            () => { return model.RootToLocal(model.heroInfo.heroAnim.LocalToRoot(Vector2.zero, GRoot.inst), null); });
        onPrayHandle.Add(GEventType.Res, () => { return model.bagBtn.position; });
        onPrayHandle.Add(GEventType.Unit, () =>
        {
            if (GPlayer.data.user.prayRuneCount == 1)
            {
                return model.RootToLocal(model.heroInfo.heroAnim.LocalToRoot(Vector2.zero, GRoot.inst), null);
            }

            return model.heroBtn.position;
        });
        onPrayHandle.Add(GEventType.Equipment, () => { return model.equipBtn.position; });
        onPrayHandle.Add(GEventType.HeroicPiece, () => { return model.heroBtn.position; });

        model.radishAnim.logic.bindAnim(radishAnimUrl, scale: 1.2f);
        model.battleAnim.battleAnim.logic.bindAnim(battleAnimUrl, scale: 2f);
        model.battleAnim.battleAnim.logic.playAnim("uiAnimation_battle_enter", true);

        loadEffect();
        showPray();

        model.numLb.text = ResSystemUtils.getResCount(GResType.PrayerRune).ToString();
        model.runeBtn.logic.setInfo(GResType.PrayerRune, -2);

        addIntervalFunc((dt =>
        {
            // if (GFGUIUtils.isBoardShow() || GFGUIUtils.isLayerShow("LayerHero"))
            // {
            //     return;
            // }

            idleTime += dt;
            if (idleTime >= idleMaxTime)
            {
                var count = ResSystemUtils.getResCount(GResType.PrayerRune);
                if (!isPlayIdleSpineAnim && count > 0)
                {
                    isPlayIdleSpineAnim = true;
                    model.idleAnim.visible = true;
                    model.idleAnim.logic.bindAnim(uiAnimation_guide_2Url, scale: 2F);
                    model.idleAnim.logic.playAnim("uiAnimation_guide_2", true);
                }
            }

            if (isContinueDrag)
            {
                return;
            }

            if (Input.GetMouseButton(0))
            {
                idleTime = 0;
                if (isPlayIdleSpineAnim)
                {
                    model.idleAnim.visible = false;
                    model.idleAnim.logic.resetAnim();
                    isPlayIdleSpineAnim = false;
                }

                if (GRoot.inst.touchTarget != model.clickRange)
                {
                    return;
                }

                if (!isDragging)
                {
                    onTouchStart();
                }
                else
                {
                    onMove(dt);
                }
            }
            else
            {
                if (isDragging)
                {
                    onEnd();
                }
            }
        }));

        // model.dragItem.draggable = true;
        // model.dragItem.onDragMove.Set(onMove);
        // model.dragItem.onDragEnd.Set(onEnd);


        addIntervalFunc((i =>
        {
            refreshIndex -= 10;
            if (refreshIndex <= 0)
            {
                refreshIndex = 0;
            }
        }));

        initRedPoint();
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshIndex = 0;
        refreshUI();
    }

    private void refreshUI()
    {
        model.heroInfo.logic.refreshUI();
        refreshRedPoint();
    }

    private void onTouchStart()
    {
        isDragging = true;
        dragStartPos = GRoot.inst.GlobalToLocal(Input.mousePosition) * new Vector3(1, -1);
        var count = ResSystemUtils.getResCount(GResType.PrayerRune);
        if (count <= 0)
        {
            isDragging = false;
            return;
        }

        spineAnim = model.radishAnim.logic.getSkeletonAnimation();
    }

    private void onMove(int dt)
    {
        var newPos = GRoot.inst.GlobalToLocal(Input.mousePosition) * new Vector3(1, -1);
        if (newPos.y < dragStartPos.y)
        {
            dragCurPos = newPos;
        }
        else
        {
            dragCurPos = dragStartPos;
        }
    }

    private void setClick(bool click)
    {
        model.runeBtn.touchable = click;
        model.topInfo.touchable = click;
    }

    private void onEnd()
    {
        isDragging = false;
        isContinueDrag = true;
        setClick(false);

        Vector3 dragDis = dragCurPos - dragStartPos;

        // 取消拖拽
        if (dragDis.y > minMoveDis)
        {
            resetMoveState();
            showPray();
            return;
        }

        if (dragDis.y < minMoveDis)
        {
            var count = ResSystemUtils.getResCount(GResType.PrayerRune);
            if (count <= 0)
            {
                resetMoveState();
                showPray();
                return;
            }

            spineAnim.state.SetAnimation(0, radishIdle3, false);
            addTimeOutFunc(() =>
            {
                MainC.audio.playSound(AudioUtils.prayRune);
                EventPrayEndData.create(UserSystemUtils.getPrayRuneId()).dispatch();
            }, 1100);
        }
    }

    public void resetMoveState()
    {
        addTimeOutFunc(() =>
        {
            setClick(true);
            isContinueDrag = false;
        }, minMoveTime);
        spineAnim.ClearState();
        var count = ResSystemUtils.getResCount(GResType.PrayerRune);
        model.radishAnim.logic.playAnim(count <= 0 ? radishIdle1 : radishIdle2, true);
    }


    private void loadEffect()
    {
        loadVersionAsset(bgEffectUrl, (b, s, arg3) =>
        {
            var _effectObj = Object.Instantiate(arg3 as GameObject);
            var holder = model.bgEffect.asGraph;
            GoWrapper wrapper = new GoWrapper(_effectObj);
            holder.SetNativeObject(wrapper);
        });

        loadVersionAsset(wordEffectUrl, (b, s, arg3) =>
        {
            var _effectObj = Object.Instantiate(arg3 as GameObject);
            var holder = model.wordEffect.asGraph;
            GoWrapper wrapper = new GoWrapper(_effectObj);
            holder.SetNativeObject(wrapper);
        });
    }


    [BindSysEvent]
    private void onShowAdventure(EventShowUIBattleData evt)
    {
        LayerBattleLogic.show(new LayerBattleData()
        {
            battleSerialId = evt.battleSerialId,
        });
    }


    /// <summary>
    /// 展示提示消息
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onBattleHeroExit(EventShowTipsData evt)
    {
        if (string.IsNullOrEmpty(evt.tips))
        {
            return;
        }

        TopTextInfoLogic.show(evt.tips);
    }

    /// <summary>
    /// 显示奖励
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onSendReward(EventSendRewardData evt)
    {
        if (!evt.showReward()) return;

        MainC.audio.playSound(AudioUtils.uiGetReward);
        if (evt.type == EnumSendRewardType.doubleReward)
        {
            evt.rewardList.ForEach(rewadData => { rewadData.rewardNum *= 2; });
        }

        BoardCommonRewardLogic.show(new BoardCommonRewardData()
        {
            rewardDataList = evt.rewardList,
        });

        model.numLb.text = ResSystemUtils.getResCount(GResType.PrayerRune).ToString();
    }

    [BindSysEvent]
    private void onParyEnd(EventPrayEndData evt)
    {
        model.wordEffect.visible = false;
        // model.radishAnim.logic.playAnim(radishIdle6, over: () => { showPray(); }, startTime: flyTime);
        showPray(false);

        // 飞物品
        var prayCfg = GPrayConfig.getG(evt.prayId);
        BoardPrayInfoLogic.show(new BoardPrayInfoData()
        {
            prayId = evt.prayId,
            prayInfo = evt.prayInfo, pos = getFlyPos(prayCfg), over = () =>
            {
                resetMoveState();
                if (evt.prayInfo.type == GEventType.Attr)
                {
                    var index = 0;
                    if (evt.prayInfo.id == GPrayType.SnowDew)
                    {
                        index = 2;
                    }
                    else if (evt.prayInfo.id == GPrayType.Tortolse)
                    {
                        index = 3;
                    }
                    else if (evt.prayInfo.id == GPrayType.Osteotome)
                    {
                        index = 1;
                    }
                    else if (evt.prayInfo.id == GPrayType.BoneMallet)
                    {
                        index = 4;
                    }

                    model.heroInfo.logic.playEffect(index);
                }
                else if (evt.prayId == GPrayType.Pill)
                {
                    model.heroInfo.logic.playEffect(0);
                }

                addTimeOutFunc(() =>
                {
                    if (evt.prayId == GPrayType.Pill)
                    {
                        if (isMainHeroUpgrade)
                        {
                            isMainHeroUpgrade = false;
                            LayerHeroAttrChangeLogic.show(new LayerHeroAttrChangeData()
                                {lvUpgrade = true, prayInfo = evt.prayInfo});
                        }
                    }
                }, 250);

                if (evt.prayId == GPrayType.Shell)
                {
                    model.topInfo.shell.logic.rollUpdateRes();
                }

                if (evt.prayId == GPrayType.CopperCoin)
                {
                    model.topInfo.copperCoin.logic.rollUpdateRes();
                }

                if (evt.prayInfo.type == GEventType.Res)
                {
                    if (evt.prayId == GPrayType.Shell || evt.prayId == GPrayType.CopperCoin)
                    {
                        return;
                    }

                    model.bagBtn.logic.playEffect();
                }
                else if (evt.prayInfo.type == GEventType.Unit || evt.prayInfo.type == GEventType.HeroicPiece)
                {
                    model.heroBtn.logic.playEffect();
                }
                else if (evt.prayInfo.type == GEventType.Equipment)
                {
                    model.equipBtn.logic.playEffect();
                }
            },
            flyInvoke = () =>
            {
                var count = ResSystemUtils.getResCount(GResType.PrayerRune);
                if (count <= 0)
                {
                    model.radishAnim.logic.playAnim(radishIdle1, true);
                }
                else
                {
                    model.radishAnim.logic.playAnim(radishIdle4,
                        over: () => { model.radishAnim.logic.playAnim(radishIdle2, true); });
                }
            }
        });

        if (evt.prayInfo.type == GEventType.Unit && evt.prayInfo.isNew)
        {
            BoardPrayHeroLogic.show(new BoardPrayHeroData() {heroId = evt.prayInfo.id});
        }


        // 刷新红点
        refreshRedPoint();

        refreshBtn();
    }

    private Vector3 getFlyPos(GPrayConfig prayCfg)
    {
        Vector3 pos = Vector3.zero;
        if (prayCfg.type == GEventType.Res)
        {
            if (prayCfg.id == GPrayType.Pill)
            {
                pos = model.RootToLocal(model.heroInfo.heroAnim.LocalToRoot(Vector2.zero, GRoot.inst), null);
            }
            else if (prayCfg.id == GPrayType.Shell)
            {
                pos = model.RootToLocal(model.topInfo.shell.pos.LocalToRoot(Vector2.zero, GRoot.inst), null);
            }
            else if (prayCfg.id == GPrayType.CopperCoin)
            {
                pos = model.RootToLocal(model.topInfo.copperCoin.pos.LocalToRoot(Vector2.zero, GRoot.inst), null);
            }
            else
            {
                pos = onPrayHandle[prayCfg.type].Invoke();
            }
        }
        else
        {
            pos = onPrayHandle[prayCfg.type].Invoke();
        }

        return pos;
    }

    private void showPray(bool playIdle = true)
    {
        model.wordEffect.visible = true;
        var count = ResSystemUtils.getResCount(GResType.PrayerRune);

        model.mask.visible = GPlayer.data.user.isFirstHavePrayRune;
        model.guideAnim.visible = GPlayer.data.user.isFirstHavePrayRune;
        if (GPlayer.data.user.isFirstHavePrayRune)
        {
            model.guideAnim.logic.bindAnim(uiAnimation_guide_1Url, scale: 2f);
            model.guideAnim.logic.playAnim("uiAnimation_guide_1", true);
        }
        else
        {
            model.guideAnim.logic.resetAnim();
        }

        if (playIdle)
        {
            // if (spineAnim != null)
            // {
            //     spineAnim.ClearState();
            // }
            model.radishAnim.logic.playAnim(count <= 0 ? radishIdle1 : radishIdle2, true);
        }
    }

    /// <summary>
    /// 初始化红点
    /// </summary>
    private void initRedPoint()
    {
        //英魂
        model.heroBtn.redPoint.logic.initConfigData(GRedPointType.HeroEntry);
        model.heroBtn.redPoint.logic.addRefreshConditionFunc(() =>
        {
            return HeroSystemUtils.isShowHeroEntryRedPoint() ? 1 : 0;
        });

        // 战斗
        model.battleAnim.redPoint.logic.initConfigData(GRedPointType.BattleEntry);
        model.battleAnim.redPoint.logic.addRefreshConditionFunc(() =>
        {
            // 章节奖励
            if (AdventureSystemUtils.isChapterRewardCanReceive())
            {
                return 1;
            }

            // 巡逻时间
            if (UserSystemUtils.isIdleMaxTime())
            {
                return 1;
            }

            return 0;
        });

        //法宝
        // model.equipBtn.redPoint.logic.initConfigData(GRedPointType.EquipEntry);
        // model.equipBtn.redPoint.logic.addRefreshConditionFunc(() =>
        // {
        //     return EquipSystemUtils.isShowEquipEntryRedPoint() ? 1 : 0;
        // });

        //主角
        model.heroInfo.redPoint.logic.initConfigData(GRedPointType.EquipEntry);
        model.heroInfo.redPoint.logic.addRefreshConditionFunc(() =>
        {
            return HeroSystemUtils.isShowHeroRedPoint(ConstantUtils.defauleMainHeroId, true) ? 1 : 0;
        });

        //背包
        model.bagBtn.redPoint.logic.initConfigData(GRedPointType.BagEntry);
        model.bagBtn.redPoint.logic.addRefreshConditionFunc(() =>
        {
            return ResSystemUtils.isShowBagEntryRedPoint() ? 1 : 0;
        });
    }

    /// <summary>
    /// 刷新红点
    /// </summary>
    private void refreshRedPoint()
    {
        model.heroBtn.redPoint.logic.refreshRed();
        model.battleAnim.redPoint.logic.refreshRed();
        // model.equipBtn.redPoint.logic.refreshRed();
        model.heroInfo.redPoint.logic.refreshRed();
        model.bagBtn.redPoint.logic.refreshRed();
    }

    [BindSysEvent]
    private void onResUpdate(EventResUpdateData evt)
    {
        // showPray();
        if (evt.resId == 0 || evt.resId == GResType.PrayerRune)
        {
            model.numLb.text = ResSystemUtils.getResCount(GResType.PrayerRune).ToString();
        }
    }

    [BindSysEvent]
    private void onEventPrayRuneMoveData(EventPrayRuneMoveData evt)
    {
        // model.viewList.viewList.scrollPane.SetCurrentPageY(model.viewList.viewList.scrollPane.currentPageY + 1, true);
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
            refreshUI();
            if (evt.heroId == ConstantUtils.defauleMainHeroId)
            {
                isMainHeroUpgrade = true;
            }
        }
    }

    /// <summary>
    /// 刷新红点
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEventRefreshRedPoint(EventRefreshRedPointData evt)
    {
        if (evt.redPointId == GRedPointType.Hero
            || evt.redPointId == GRedPointType.Equip
            || evt.redPointId == GRedPointType.BagEntry)
        {
            refreshRedPoint();
        }
    }

    /// <summary>
    /// 装备穿戴/取下
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEquipPutOn(EventEquipPutOnData evt)
    {
        refreshRedPoint();
    }

    private void refreshBtn()
    {
        var list = GPlayer.data.user.funcUnlockList;
        model.equipBtn.visible = list.Contains(EnumFuncionUnlockType.equip);
        model.bagBtn.visible = list.Contains(EnumFuncionUnlockType.bag);
        model.heroBtn.visible = list.Contains(EnumFuncionUnlockType.hero);

        model.battleAnim.visible = list.Contains(EnumFuncionUnlockType.battle);
        if (list.Contains(EnumFuncionUnlockType.battle) && !MainC.save.getUserBool(battleBtnSaveKey))
        {
            model.fingerAniComp.logic.bindAnim(fingerAniUrl);
            model.fingerAniComp.logic.playAnim(fingerAriName, true);
        }

        showFireAnim(model.equipBtn, EnumFuncionUnlockType.equip);
        showFireAnim(model.bagBtn, EnumFuncionUnlockType.bag);
        showFireAnim(model.heroBtn, EnumFuncionUnlockType.hero);
    }


    /// <summary>
    /// 显示火动画
    /// </summary>
    /// <param name="btn"></param>
    /// <param name="type"></param>
    private void showFireAnim(ItemFuncBtn btn, int type)
    {
        if (btn.visible)
        {
            var list = GPlayer.data.user.funcUnlockFireList;
            if (!list.Contains(type))
            {
                // btn.fire.Play();
                btn.fireLoader.visible = true;
                btn.fire.SetAutoPlay(true, -1, 0);
            }
            else
            {
                if (btn.fire.playing)
                {
                    btn.fireLoader.visible = false;
                    btn.fire.Stop();
                }
            }
        }
    }

    /// <summary>
    /// 是否有火提示
    /// </summary>
    /// <param name="type"></param>
    /// <returns></returns>
    private bool isContainsFireTip(int type)
    {
        var list = GPlayer.data.user.funcUnlockFireList;
        if (!list.Contains(type))
        {
            return false;
        }

        return true;
    }


    [BindSysEvent]
    private void onEventFuncUnlockFireTipData(EventFuncUnlockFireTipData evt)
    {
        refreshBtn();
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
            if (evt.heroId == ConstantUtils.defauleMainHeroId)
            {
                model.heroInfo.logic.refreshUI();
                model.heroInfo.redPoint.logic.refreshRed();
            }
            else
            {
                model.heroBtn.redPoint.logic.refreshRed();
            }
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
            model.heroInfo.redPoint.logic.refreshRed();
            model.heroBtn.redPoint.logic.refreshRed();
        }
    }


    /// <summary>
    /// 装备升级
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onEquipUpgrade(EventEquipUpgradeData evt)
    {
        var equipList = evt.equipList;
        if (equipList != null && equipList.Count > 0)
        {
            model.heroInfo.redPoint.logic.refreshRed();
            model.heroBtn.redPoint.logic.refreshRed();
        }
    }

    /// <summary>
    /// 显示资源详情
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onShowResEdtail(EventShowResDetailData evt)
    {
        BoardBagResDetailLogic.show(new BoardBagResDetailData()
        {
            resData = new ResData()
            {
                resID = evt.resId,
                count = evt.count
            }
        });
    }

    /// <summary>
    /// 显示资源提升详情
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onShowResUpEdtail(EventShowResUpDetailData evt)
    {
        BoardBagResUpDetailLogic.show(new BoardBagResUpDetailData(){type = evt.type});
    }


    /// <summary>
    /// 页面导航
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onPageNavigation(EventPageNavigationData evt)
    {
        var children = GRoot.inst.GetChildren();

        var boardComponent = (GComponent) children[3];
        if (!"Board".Equals(boardComponent.name))
        {
            return;
        }

        var boardName = evt.name switch {"挂机奖励" => "BoardIdle", "章节奖励" => "BoardChapterReward", _ => ""};
        if (!string.IsNullOrEmpty(boardName))
        {
            var boardChildren = boardComponent.GetChildren();
            foreach (var t in boardChildren)
            {
                if (boardName.Equals(t.gameObjectName))
                {
                    return;
                }
            }
        }

        // 移除LayerHeroLogic和DebugPanelLogic之外的所有页面
        var types = new[] {typeof(LayerHeroLogic), typeof(DebugPanelLogic), typeof(SystemMaskLogic)};
        GameC.fgui.removeAll(types);


        if ("拔萝卜".Equals(evt.name))
        {
            var hasPrayerRune = ResSystemUtils.getResCount(GResType.PrayerRune) > 0;
            model.idleAnim.visible = hasPrayerRune;
            if (hasPrayerRune)
            {
                isPlayIdleSpineAnim = true;
                model.idleAnim.logic.bindAnim(uiAnimation_guide_2Url, scale: 2f);
                model.idleAnim.logic.playAnim("uiAnimation_guide_2", true);
            }
        }
        else
        {
            LayerBattleAreaLogic.show(new LayerBattleAreaData() {navName = evt.name});
        }
    }


    /// <summary>
    /// 巡逻
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onIdle(EventIdleData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            refreshRedPoint();
        }
    }
}