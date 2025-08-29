/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemRuneLogic : ItemLogic
{
    private const string bgUrl = "effects/prefabs/effect_item_bg.prefab";
    private const string tailUrl = "effects/prefabs/effect_item_tail.prefab";
    private const string heroicPieceUrl = "effects/prefabs/effect_item_unitPiece.prefab";

    public void refreshInfo(GPrayConfig prayConfig, PrayInfo prayInfo)
    {
        if (prayInfo.type == GEventType.Unit)
        {
            var unitCfg = GUnitConfig.getG(prayInfo.id);
            model.resLoader.url = unitCfg.head;
            model.quaLoader.url = GUnitQualityConfig.getG(unitCfg.quality).frame;
            if (!prayInfo.isNew)
            {
                addTimeOutFunc(() =>
                {
                    model.heroicPieceEffect.logic.loadEffect(heroicPieceUrl, () =>
                    {
                        model.heroicPieceEffect.logic.playEffect();
                        addTimeOutFunc(() =>
                        {
                            var resCfg = GResConfig.getG(prayInfo.heroicPiece);
                            model.resLoader.url = resCfg.icon;
                            model.quaLoader.url = GUnitQualityConfig.getG(resCfg.quality).frame;
                            model.countLb.text = "x" + (int) prayConfig.parameter[0];
                            model.nameLb.text = GPrayConfig.getG(GPrayType.HeroicPiece).describe;
                        }, 800);
                    });
                }, 200);
            }
        }
        else if (prayInfo.type == GEventType.Equipment)
        {
            var equipCfg = GEquipmentConfig.getG(prayInfo.id);
            model.resLoader.url = equipCfg.icon;
            model.quaLoader.url = GUnitQualityConfig.getG(equipCfg.quality).frame;
        }
        else if (prayInfo.type == GEventType.HeroicPiece)
        {
            var resCfg = GResConfig.getG(prayInfo.id);
            model.resLoader.url = resCfg.icon;
            model.quaLoader.url = GUnitQualityConfig.getG(resCfg.quality).frame;
        }
        else
        {
            model.resLoader.url = prayConfig.icon;
            model.quaLoader.url = GUnitQualityConfig.getG(prayConfig.quality).frame;
        }

        model.countLb.text = "x" + prayInfo.count;
        model.nameLb.text = prayConfig.describe;
        if (prayInfo.type != GEventType.Unit)
        {
            model.bgEffect.visible = true;
        }
        else
        {
            model.bgEffect.visible = !prayInfo.isNew;
        }
        model.bgEffect.logic.loadEffect(bgUrl, () => { model.bgEffect.logic.playEffect(); });
        model.tailEffect.logic.loadEffect(tailUrl, () => { model.tailEffect.logic.playEffect(); });
    }
}