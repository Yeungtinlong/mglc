/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemStarLogic : ItemLogic
{

    private const string starEffectUrl1 = "effects/prefabs/effect_star_1.prefab";
    private const string starEffectUrl2 = "effects/prefabs/effect_star_2.prefab";

    public void refreshUI(int colorIndex, int starIndex, bool isShowEffect = false)
    {
        model.colorController.selectedIndex = colorIndex;
        model.starController.selectedIndex = starIndex;

        if (isShowEffect)
        {
            switch (starIndex)
            {
                case 1:
                    model.starEffect1.logic.loadEffect(starEffectUrl1, () => { model.starEffect1.logic.playEffect(); });
                    break;
                case 2:
                    model.starEffect2.logic.loadEffect(starEffectUrl1, () => { model.starEffect2.logic.playEffect(); });
                    break;
                case 3:
                    model.starEffect3.logic.loadEffect(starEffectUrl1, () => { model.starEffect3.logic.playEffect(); });
                    break;
                case 4:
                    model.starEffect4.logic.loadEffect(starEffectUrl1, () => { model.starEffect4.logic.playEffect(); });
                    break;
                case 5:
                    model.starEffect5.logic.loadEffect(starEffectUrl2, () => { model.starEffect5.logic.playEffect(); });
                    break;
            }
        }
    }
}