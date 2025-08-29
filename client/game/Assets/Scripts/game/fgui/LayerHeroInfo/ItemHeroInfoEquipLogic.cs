/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroInfoEquipLogic : ItemLogic
{
    private int index = 0;
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.effectObj.logic.loadEffect("effects/prefabs/effect_equipment_wear.prefab");
    }

    public override void onParseFromParent()
    {
        base.onParseFromParent();
        index = int.Parse((string) model.data);
    }

    [BindSysEvent]
    private void onEventEquipPutOnData(EventEquipPutOnData evt)
    {
        if (evt.indexList.Contains(index) && (evt.isPutOnType() || evt.isPutOnAllType()))
        {
            model.effectObj.logic.playEffect();
        }
    }
}