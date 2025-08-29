/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardGetSelectCardData : IShowData
{
    public long battleSerialId;
}
public partial class BoardGetSelectCardLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.backBtn.onClick.Set(dispose);
        var cardList = DYBattleData.serialData(showData.battleSerialId).haveSelectCardList;
        model.cardList.itemRenderer = (index, item) =>
        {
            ItemSelectCard itemSelectCard = item as ItemSelectCard;
            itemSelectCard.logic.refreshUI(cardList[index]);
            itemSelectCard.touchable = false;
        };
        model.cardList.numItems = cardList.Count;
    } 
}