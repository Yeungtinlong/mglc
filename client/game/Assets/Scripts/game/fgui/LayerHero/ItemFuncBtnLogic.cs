/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemFuncBtnLogic : ItemLogic
{
    private const string effectUrl = "effects/prefabs/effect_item_end.prefab";
    public void playEffect()
    {
        model.effectObj.logic.loadEffect(effectUrl, () =>
        {
            model.effectObj.logic.playEffect();
        });
    }
}