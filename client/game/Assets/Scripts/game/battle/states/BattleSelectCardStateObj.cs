using ShineEngine;

/// <summary>
/// 三选一
/// </summary>
public class BattleSelectCardStateObj : BaseBattleStateObj
{
    public BattleSelectCardStateObj(BaseBattleModelObj obj) : base(obj)
    {
    }

    public override void doEnter()
    {
        base.doEnter();

        var cardData = DYBattleData.shareData().cardData;
        cardData.selectCardId = 0;
        cardData.isRefresh = false;
        cardData.isAdRefresh = false;
        
        if (!cardData.isReSelect)
        {
            DYBattleData.shareData().cardData.canSelectCardIdList = AdventureSystemUtils.getCardCanSelectList();
            if (DYBattleData.shareData().cardData.canSelectCardIdList.Count != ConstantUtils.maxCardCount)
            {
                Ctrl.errorLog("可供选择的卡牌不足3个, 不弹出3选一, 继续战斗");
                targetObject.stateHelper.alterState(EnumSysBattleState.inBattle);
            }
        }
    }

    public override void doUpdate(int dt)
    {
        base.doUpdate(dt);
    }
}