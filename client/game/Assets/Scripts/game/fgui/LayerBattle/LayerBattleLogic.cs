/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class LayerBattleData : IShowData
{
    /// <summary>
    /// 战斗唯一标识
    /// </summary>
    public int battleSerialId;
}

public partial class LayerBattleLogic : IStateTargetObject
{
    private UIBattleStateHelper _stateHelper = null;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isNotFullScreen = true;
        DYBattleData.serialData(showData.battleSerialId).updateBattleStateAction = onUpdateBattleState;
        _stateHelper = new UIBattleStateHelper(this);
        addIntervalFunc(onUpdate, 16);
        _stateHelper.addStateEvent(((i, i1) =>
        {
#if UNITY_EDITOR
            Ctrl.log("[UIBattleLogic] 界面更新：" + (i == 0 ? "null" : EnumBattleStateStr.desDict[i]) + " => " +
                     (i1 == 0 ? "null" : EnumBattleStateStr.desDict[i1]));
#endif
        }));

        // 播放战斗背景音乐
        MainC.audio.playMusic(AudioUtils.battle, true);

        onBindBattlePlayerEvent();

        // EventBattleExitData.create(showData.battleSerialId).dispatch();
        // LayerBattleArrayLogic.dispose();
        // dispose();

        model.cardBuffBtn.onClick.Set(() =>
        {
            BoardGetSelectCardLogic.show(new BoardGetSelectCardData() {battleSerialId = showData.battleSerialId});
        });

        // 加速
        model.speedBtn.onClick.Set(() => { EventBattleSpeedUpData.create().dispatch(); });

        // 自动
        model.autoBtn.onClick.Set(() => { EventBattleAutoData.create(showData.battleSerialId).dispatch(); });

        // 暂停
        model.pauseBtn.onClick.Set(() =>
        {
            BoardBattlePauseLogic.show(new BoardBattlePauseData() {battleSerialId = showData.battleSerialId});
        });
    }

    public override void onShow()
    {
        // Ctrl.log("[UIBattle] model 显示 ...");
        _stateHelper.alterState(EnumBattleState.none);
        DYBattleData.serialData(showData.battleSerialId).updateBattleStateAction
            ?.Invoke(DYBattleData.serialData(showData.battleSerialId).sysState);
    }

    public void onUpdate(int dt)
    {
        var tmpTime = AdventureSystemUtils.getBattleDtTime();
        _stateHelper.update(tmpTime);
    }

    /// <summary>
    /// 开始战斗
    /// </summary>
    public void startBattle()
    {
        model.cardBuffBtn.visible = false;
        refreshBg();
        loadRole();
        refreshRound(showData.battleSerialId);
        refreshBattleTime(showData.battleSerialId);
        refreshAuto(showData.battleSerialId);
        refreshSpeed(showData.battleSerialId);
        model.cardComp.logic.refreshUI(showData.battleSerialId);
    }

    public void hideSkillList()
    {
        model.showSkillList.visible = false;
    }

    public void refreshShowSkillList(long battleSerialId)
    {
        model.showSkillList.visible = true;
        var dyData = DYBattleData.serialData(battleSerialId);

        dyData.heroIdList.Sort((a, b) =>
        {
            if (a == ConstantUtils.defauleMainHeroId)
            {
                return -1;
            }

            return 1;
        });
        
        model.showSkillList.itemRenderer = (index, item) =>
        {
            var showSkill = item as ItemBattleRoleShowSkill;
            showSkill.logic.showInfo(dyData.heroIdList[index], battleSerialId);
        };
        model.showSkillList.numItems = dyData.heroIdList.Count;
    }

    /// <summary>
    /// 刷新自动
    /// </summary>
    /// <param name="battleSerialId"></param>
    public void refreshAuto(long battleSerialId)
    {
        model.autoBtn.logic.refreshUI(battleSerialId, 2);
    }

    /// <summary>
    /// 刷新加速
    /// </summary>
    /// <param name="battleSerialId"></param>
    public void refreshSpeed(long battleSerialId)
    {
        model.speedBtn.logic.refreshUI(battleSerialId, 1);
    }

    public void refreshBg()
    {
        var battleData = GPlayer.data.adventure.runningBattleDict[showData.battleSerialId];
        var placeCfg = GAdventurePlaceConfig.getG(battleData.placeId);
        var chapterCfg = GAdventureChapterConfig.getG(placeCfg.chapter);
        // 刷新背景
        model.bg.url = chapterCfg.bg;
        // 刷新标题
        model.titleLb.text = $"{chapterCfg.name} ({placeCfg.chapter}-{placeCfg.place % 100})";
    }

    public void loadRole()
    {
        model.roleGroup.logic.loadRole(showData.battleSerialId);
    }

    /// <summary>
    /// 刷新战斗时间
    /// </summary>
    /// <param name="battleSerialId"></param>
    public void refreshBattleTime(long battleSerialId)
    {
        var dyData = DYBattleData.serialData(battleSerialId);
        model.battleTimeLb.setTextParams(new[]
            {((dyData.maxRoundBattleTime - dyData.roundBattleTime) / 1000).ToString()});
    }

    /// <summary>
    /// 刷新回合数
    /// </summary>
    public void refreshRound(long battleSerialId)
    {
        var dyData = DYBattleData.serialData(battleSerialId);
        model.roundTipLb.setTextParams((dyData.playIndex + 1).ToString(), dyData.roundNum.ToString());
    }

    /// <summary>
    /// 刷新主角技能列表
    /// </summary>
    public void refreshMainHeroSkill(BattlePlayerEventRunData data)
    {
        var skillList = data.skilList;
        var len = skillList.Count;
        var refreshList = new List<BattlePlayerEventRunSkillObj>();
        var autoList = new List<BattlePlayerEventRunSkillObj>();

        for (int i = 0; i < len; i++)
        {
            var skillData = skillList[i];
            var skillCfg = GBattleSkillConfig.getG(skillData.id);
            if (skillCfg.castType == EnumBattleSkillType.manual)
            {
                refreshList.Add(skillData);
            }

            autoList.Add(skillData);
        }

        if (refreshList.Count > 0)
        {
            if (data.hp == 0)
                refreshList.Clear();

            model.skillList.itemRenderer = (index, item) =>
            {
                (item as ItemBattleSkillBtn).logic.setSkillObj(data, refreshList[index]);
            };
            model.skillList.numItems = refreshList.Count;
            model.skillDescLb.visible = refreshList.Count > 0;
            model.skillList.ResizeToFit();
        }


        if (autoList.Count > 0)
        {
            for (var i = 0; i < autoList.Count; i++)
            {
                var skillObj = autoList[i];
                var skillCfg = GBattleSkillConfig.getG(skillObj.id);
                if (skillCfg.cdProgress == 1)
                {
                    for (int i1 = 0; i1 < model.showSkillList.numItems; i1++)
                    {
                        var showSkill = model.showSkillList.GetChildAt(i1) as ItemBattleRoleShowSkill;
                        if (showSkill.logic.heroId == data.roleId)
                        {
                            showSkill.logic.setSkillObj(data, skillObj);
                        }
                    }
                }
            }
        }
    }

    /// <summary>
    /// 展示结算界面
    /// </summary>
    public void showBattleResult()
    {
        var dyData = DYBattleData.serialData(showData.battleSerialId);
        if (!dyData.playResult & dyData.auto)
        {
            EventBattleAutoData.create(showData.battleSerialId).dispatch();
        }

        var isExit = dyData.exit;
        // addTimeOutFunc(() =>
        {
            BoardGetSelectCardLogic.dispose(); //结算时，关闭加成卡牌页面

            // 主动退出
            if (isExit)
            {
                dispose();
                return;
            }

            if (dyData.playResult)
            {
                BoardBattleWinLogic.show(new BoardBattleWinData()
                {
                    battleSerialId = dyData.serialID, heroList = AdventureSystemUtils.getHeroIdListNotEmpty()
                });
                EventRefreshRedPointData.create(GRedPointType.Hero).dispatch();
            }
            else
            {
                BoardBattleFailLogic.show(new BoardBattleFailData()
                {
                    battleSerialId = dyData.serialID, heroList = AdventureSystemUtils.getHeroIdListNotEmpty()
                });
            }
        }
        // , 1000);

        model.cardBuffBtn.visible = false; //隐藏卡牌加成按钮
    }

    /// <summary>
    /// 播放动画
    /// </summary>
    /// <param name="animName"></param>
    public void playRoleAllAnim(string animName, bool loop = false)
    {
        model.roleGroup.logic.playRoleAllAnim(animName, loop);
    }


    /// <summary>
    /// 清理战斗
    /// </summary>
    public void clearBattle()
    {
        model.skillList.numItems = 0;
        model.skillDescLb.visible = false;
        model.bottomEffectGroup.logic.clearAllEffect();
        model.topEffectGroup.logic.clearAllEffect();
    }

    /// <summary>
    /// 清理指定特效
    /// </summary>
    /// <param name="effectName"></param>
    /// <param name="camp"></param>
    /// <param name="posStationIndex"></param>
    public void clearUnitEffect(int camp, int posStationIndex)
    {
        model.bottomEffectGroup.logic.clearUnitEffect(camp, posStationIndex);
        model.topEffectGroup.logic.clearUnitEffect(camp, posStationIndex);
    }

    [BindSysEvent]
    private void onShowAdventure(EventShowUIBattleData evt)
    {
        if (evt.battleSerialId != 0 && evt.battleSerialId != showData.battleSerialId)
        {
            showData = new LayerBattleData()
            {
                battleSerialId = evt.battleSerialId,
            };
        }
    }

    /// <summary>
    /// 加速
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onBattleSpeedUp(EventBattleSpeedUpData evt)
    {
        refreshSpeed(showData.battleSerialId);
    }

    /// <summary>
    /// 自动
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onBattleAuto(EventBattleAutoData evt)
    {
        refreshAuto(showData.battleSerialId);
    }

    /// <summary>
    /// 卡牌选择
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onBattleEventSelect(EventBattleEventSelectData evt)
    {
        cardFly(evt.cfgId, () => { model.cardComp.logic.onlyShowSimpleInfo(showData.battleSerialId); });
    }

    public bool isVield()
    {
        return !IsDisposed();
    }

    public override void onDispose()
    {
        base.onDispose();
        // Time.timeScale = 1;
        _stateHelper.dispose();
        DYBattleData.serialData(showData.battleSerialId).updateBattleStateAction = null;
        unBindBattlePlayerEvent();

        // 播放默认背景音乐
        MainC.audio.playMusic(GConstant.mainMusic, true);
    }
}