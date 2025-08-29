using System;
using FairyGUI;
using ShineEngine;
using UnityEngine;
using EaseType = ShineEngine.EaseType;

public partial class LayerBattleLogic : IStateTargetObject
{
    // 飞拖尾特效
    public string flyEffectUrl = "effects/prefabs/effect_item_tail.prefab";

    /// <summary>
    /// 选中卡牌飞到指定位置
    /// </summary>
    /// <param name="selectIndex"></param>
    public void cardFly(int[] selectIndex, Action overFunc)
    {
        
        var dyBattleData = DYBattleData.serialData(showData.battleSerialId);
        for (var i = 0; i < selectIndex.Length; i++)
        {
            var carData = dyBattleData.selectBuffList[selectIndex[i]];

            var itemFly = ItemSelectCardFly.create();
            itemFly.iconLoader.url = GBattleCardConfig.getG(carData.cardConfig.key).icon;
            if (carData.curLevel > 1)
            {
                itemFly.starList.visible = true;
                itemFly.starList.numItems = carData.curLevel - 1;
            }
            else
            {
                itemFly.starList.visible = false;
            }
                
            if (dyBattleData.selectCardPos[i] == Vector2.zero)
            {
                continue;
            }

            itemFly.xy = dyBattleData.selectCardPos[i];
            itemFly.itemEffectComp.logic.loadEffect(flyEffectUrl, () => { itemFly.itemEffectComp.logic.playEffect(); });
            GRoot.inst.AddChild(itemFly);

            var time = 300;
            var targetPos = getTargetPos(carData.cardConfig.key);
            Tween.vector2.create(dyBattleData.selectCardPos[i], targetPos, time, pos =>
            {
                if (!itemFly.isDisposed)
                {
                    itemFly.xy = pos;
                }
            }, () =>
            {
                GRoot.inst.RemoveChild(itemFly, true);
                overFunc?.Invoke();
            });

            Tween.normal.create(1F, 0.34F, time, scale =>
            {
                if (!itemFly.isDisposed)
                {
                    itemFly.scale = new Vector2(scale, scale);
                }
            }, () => { });
        
        }
    }

    /// <summary>
    /// 获取目标位置
    /// </summary>
    /// <returns></returns>
    public Vector2 getTargetPos(int skillId)
    {
        var cardList = DYBattleData.serialData(showData.battleSerialId).haveSelectCardList;
        for (var i = 0; i < cardList.Count; i++)
        {
            if (cardList[i].cardConfig.key == skillId)
            {
                var skillBtn = model.cardComp.cardList.GetChildAt(i) as ItemBattleCardSkillBtn;
                var tmpPos = skillBtn.posGra.LocalToRoot(Vector2.zero, GRoot.inst);
                tmpPos.y -= 10;
                return tmpPos;
            }
        }
        
        return Vector2.zero;
    }
}