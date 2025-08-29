using System.Collections.Generic;
using FairyGUI;
using ShineEngine;
using UnityEngine;

public partial class ItemBattleCardLogic : ItemLogic
{
    // 技能
    private Dictionary<int, ItemBattleCardSkillBtn> skillDict = new Dictionary<int, ItemBattleCardSkillBtn>();
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 卡牌技能遮罩
        model.maskComp.onClick.Set(() =>
        {
            showOrHideSkillDetail(null, null);
        });
    }

    /// <summary>
    /// 刷新界面
    /// </summary>
    public void refreshUI(long battleSerialId)
    {
        skillDict.Clear();
        
        var dyBattle = DYBattleData.serialData(battleSerialId);
        var playerEventRunData = dyBattle.heroStateDataSMap[ConstantUtils.npcBatllePosStationIndex];
        var cardList = DYBattleData.serialData(battleSerialId).haveSelectCardList;
        
        model.visible = true;
        model.cardList.itemRenderer = (index, item) =>
        {
            var itemSkill = item as ItemBattleCardSkillBtn;

            if (index >= playerEventRunData.skilList.Count)
            {
                itemSkill.stateController.selectedIndex = 0;
                itemSkill.onClick.Clear();
            }
            else
            {
                itemSkill.stateController.selectedIndex = 1;
                var cardData = cardList[index];
                int level = cardData.curLevel;
                itemSkill.skillComp.levelLb.text = $"Lv.{level}";
                itemSkill.skillComp.skillLoader.url = cardData.cardConfig.icon;
                itemSkill.skillComp.skillLoaderPro.visible = true;
                itemSkill.skillComp.timeLb.visible = true;
                itemSkill.logic.skillId = cardData.cardConfig.key;
                itemSkill.skillComp.logic.setSkillObj(playerEventRunData, playerEventRunData.skilList[index]);
                itemSkill.onClick.Set((ctx) =>
                {
                    ctx.StopPropagation();
                    showOrHideSkillDetail(cardData, itemSkill);
                });
                var tmpLevel = level - 1;
                if (level > 0)
                {
                    itemSkill.starList.numItems = tmpLevel;
                }
                else
                {
                    itemSkill.starList.numItems = 0;
                }
                skillDict.Add(cardData.cardConfig.key, itemSkill);
            }
        };
        model.cardList.numItems = ConstantUtils.battleMaxCardCount;
    }

    /// <summary>
    /// 显示/隐藏技能详情
    /// </summary>
    /// <param name="cardData"></param>
    public void showOrHideSkillDetail(BattleSelectCarData cardData = null, ItemBattleCardSkillBtn itemSkill = null)
    {
        if (cardData == null)
        {
            model.detailComp.visible = false;
            model.maskComp.visible = false;
        }
        else
        {
            model.detailComp.visible = !model.detailComp.visible;
            model.maskComp.visible = model.detailComp.visible;
        }

        if (model.detailComp.visible)
        {
            var pos = itemSkill.TransformPoint(Vector2.zero, model);
            model.detailComp.x = pos.x + itemSkill.width / 2 - 5;
            int level = cardData.curLevel;
            model.detailComp.nameLb.text = cardData.cardConfig.name;
            model.detailComp.levelLb.text = $"Lv.{level}";
            model.detailComp.iconLoader.url = cardData.cardConfig.icon;
            var buffArr = cardData.cardConfig.buffArr[level - 1];
            if (buffArr.Length > 0)
            {
                var des = GBattleSkillConfig.getG(buffArr[1])?.describe;
                model.detailComp.desLb.text = !string.IsNullOrEmpty(des) ? des : "找不到BUFF:" + buffArr[1];
            }

            if (level > 1)
            {
                model.detailComp.starList.visible = true;
                model.detailComp.starList.numItems = level - 1;
            }
            else
            {
                model.detailComp.starList.visible = false;
            }
        }
    }

    /// <summary>
    /// 播放技能特效
    /// </summary>
    /// <param name="battleSkillId">战斗技能Id</param>
    public void playCardSkillEffect(int battleSkillId)
    {
        var cardId = GBattleCardConfigEx.getCardIdByBattleSkillId(battleSkillId);
        if (skillDict.TryGetValue(cardId, out var itemSkill))
        {
            itemSkill.skillComp.logic.playSkillCastEffect();
        }
    }

    /// <summary>
    /// 显示简单信息
    /// </summary>
    public void onlyShowSimpleInfo(long battleSerialId)
    {
        model.visible = true;
        var cardList = DYBattleData.serialData(battleSerialId).haveSelectCardList;
        model.cardList.itemRenderer = (index, item) =>
        {
            var itemSkill = item as ItemBattleCardSkillBtn;
            if (index >= cardList.Count)
            {
                itemSkill.stateController.selectedIndex = 0;
                itemSkill.onClick.Clear();
            }
            else
            {
                itemSkill.stateController.selectedIndex = 1;
                var cardData = cardList[index];
                itemSkill.skillComp.skillLoaderPro.visible = false;
                itemSkill.skillComp.timeLb.visible = false;
                itemSkill.skillComp.skillLoader.url = cardData.cardConfig.icon;
            }
            itemSkill.skillComp.logic.setSkillObj(null, null);
        };
        model.cardList.numItems = ConstantUtils.battleMaxCardCount;
    }
}