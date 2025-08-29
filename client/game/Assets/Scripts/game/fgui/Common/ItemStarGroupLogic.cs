/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemStarGroupLogic : ItemLogic
{
    public override void onShow()
    {
        // Ctrl.log("[ItemStarGroup] model 显示完成 ...");
    }

    public void refreshUI(int smallStarNum, bool isFull, bool isShowEffect = false)
    {
        // 颜色
        var colorIndex = smallStarNum switch
        {
            > 75 => 3,
            > 50 => 2,
            > 25 => 1,
            _ => 0
        };

        var starNum = smallStarNum - 25 * colorIndex;
        var itemNum = starNum / 5;
        if (starNum % 5 > 0)
        {
            itemNum += 1;
        }

        itemNum = isFull ? 5 : itemNum;
        // 星星列表
        model.starList.itemRenderer = (index, item) =>
        {
            var minStar = index * 5;
            var maxStar = (index + 1) * 5;

            var tmpIsShowEffect = false;
            var starIndex = 0;
            if (starNum > maxStar)
            {
                starIndex = 5;
            } 
            else if (starNum > minStar && starNum <= maxStar)
            {
                starIndex = 5 - (maxStar - starNum);
                tmpIsShowEffect = true;
            }
            
            (item as ItemStar)?.logic.refreshUI(colorIndex, starIndex, isShowEffect && tmpIsShowEffect);
        };
        model.starList.numItems = itemNum;
    }
}