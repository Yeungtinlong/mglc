using System.Runtime.InteropServices;
using FairyGUI;
using ShineEngine;
using UnityEngine;

public partial class LayerHeroData : IShowData
{

}
public partial class LayerHeroLogic : BaseLogic
{
    private static LayerHeroLogic _logic;
    public static LayerHeroLogic logic => _logic;


    public override void onShow()
    {
        base.onShow();
        _logic = this;
        
        addTimeOutFunc((() => { MainC.audio.playMusic(ConstantUtils.bgmMusic, true); }), 5000);
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 开始战斗
        model.startBattleBtn.onClick.Set(() =>
        {
            GameC.scene.openScene(new BattleScene(), () =>
            {
                model.visible = false;
                UIBattleLogic.show();
            });
        });
    }

    [BindSysEvent]
    public void battleLevelStart(EventBattleLevelStartData evt)
    {
        
    }
}