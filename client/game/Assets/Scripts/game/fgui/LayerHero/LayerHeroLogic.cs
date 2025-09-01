using System.Runtime.InteropServices;
using FairyGUI;
using ShineEngine;
using UnityEngine;

public partial class LayerHeroData : IShowData
{

}
public partial class LayerHeroLogic : BaseLogic
{
    public static LayerHeroLogic layerHeroLogic;

    public override void onShow()
    {
        base.onShow();
        layerHeroLogic = this;
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 开始战斗
        model.startBattleBtn.onClick.Set(() =>
        {
            GameC.scene.openScene(new BattleScene(), () =>
            {
                layerHeroLogic.model.visible = false;
                UIBattleLogic.show();
            });
        });
    }

    [BindSysEvent]
    public void battleLevelStart(EventBattleLevelStartData evt)
    {
        
    }
}