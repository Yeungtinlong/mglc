/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class BoardBattleEventSelectData : IShowData
{
    public long battleSerialId;
}

public partial class BoardBattleEventSelectLogic : BaseLogic
{
    private int selectedIndex;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isBackDispose = false;
        model.selectList.onClickItem.Add(onSelectItem);

        var modeData = AdventureSystem.modelDataDict[showData.battleSerialId] as NormalBattleModelData;
        var leftCount = 3 - modeData.adCount;
        model.gAd.visible = leftCount > 0;
        model.adCountLb.text = "剩余次数：[color=#A0C635]" + leftCount + "[/color]/3";
        model.adBtn.logic.initAD(GAdvertType.CardAll, (result) =>
        {
            if (result.resultData.code == ResultData.OK)
            {
                model.gAd.visible = false;
                modeData.adCount++;
                select(true);
            }
        });
    }

    public override void onShow()
    {
        selectedIndex = -1;
        refreshUI();
    }

    public void refreshUI()
    {
        var dyBattleData = DYBattleData.serialData(showData.battleSerialId);

        // 默认选中索引
        if (DYBattleData.serialData(showData.battleSerialId).auto)
        {
            selectedIndex = MathUtils.randomRange2(0, dyBattleData.selectBuffList.Count - 1);
            model.selectList.touchable = false;
        }

        model.selectList.itemRenderer = (index, item) =>
        {
            var selectItem = item as ItemSelectCard;
            selectItem.logic.refreshUI(dyBattleData.selectBuffList[index], true);
            selectItem.selected = index == selectedIndex;
        };
        model.selectList.numItems = dyBattleData.selectBuffList.Count;

        addTimeOutFunc(() =>
        {
            // 自动选择
            handleAuto();
        }, 100);
    }

    /// <summary>
    /// 自动选择
    /// </summary>
    public void handleAuto()
    {
        if (!DYBattleData.serialData(showData.battleSerialId).auto) return;

        addTimeOutFunc(() => { select(); }, 1000);
    }

    public void onSelectItem(EventContext context)
    {
        if (DYBattleData.serialData(showData.battleSerialId).auto) return;
        MainC.audio.playSound(AudioUtils.uiClickSound);
        var item = context.data as ItemSelectCard;
        selectedIndex = model.selectList.GetChildIndex(item);
        select();
    }

    public void select(bool all = false)
    {
        if (all)
        {
            var cardLoader = (model.selectList.GetChildAt(0) as ItemSelectCard).iconLoader;
            DYBattleData.serialData(showData.battleSerialId).selectCardPos[0] =
                cardLoader.LocalToRoot(Vector2.zero, GRoot.inst);
            var cardLoader2 = (model.selectList.GetChildAt(1) as ItemSelectCard).iconLoader;
            DYBattleData.serialData(showData.battleSerialId).selectCardPos[1] =
                cardLoader2.LocalToRoot(Vector2.zero, GRoot.inst);
            var cardLoader3 = (model.selectList.GetChildAt(2) as ItemSelectCard).iconLoader;
            DYBattleData.serialData(showData.battleSerialId).selectCardPos[2] =
                cardLoader3.LocalToRoot(Vector2.zero, GRoot.inst);
        }
        else
        {
            var cardLoader = (model.selectList.GetChildAt(selectedIndex) as ItemSelectCard).iconLoader;
            DYBattleData.serialData(showData.battleSerialId).selectCardPos[0] =
                cardLoader.LocalToRoot(Vector2.zero, GRoot.inst);
            DYBattleData.serialData(showData.battleSerialId).selectCardPos[1] = Vector2.zero;
            DYBattleData.serialData(showData.battleSerialId).selectCardPos[2] = Vector2.zero;
        }

        EventBattleEventSelectData.create(showData.battleSerialId, all ? new[] {0, 1, 2} : new[] {selectedIndex})
            .dispatch();
        dispose();
    }
}