/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemSelectCardLogic : ItemLogic
{
    public void refreshUI(BattleSelectCarData carData,bool isSelect = false)
    {
        int level = carData.curLevel + (isSelect? 1 : 0);
        model.nameLb.text = $"{carData.cardConfig.name}";
        model.iconLoader.url = carData.cardConfig.icon;
        var buffArr = carData.cardConfig.buffArr[level - 1];
        if (buffArr.Length > 0)
        {
            var des = GBattleSkillConfig.getG(buffArr[1])?.describe;
            model.desLb.text = !string.IsNullOrEmpty(des) ? des : "找不到BUFF:" + buffArr[1];
        }

        if (level > 1)
        {
            model.starList.visible = true;
            model.starList.numItems = level - 1;
        }
        else
        {
            model.starList.visible = true;
        }
    }
}