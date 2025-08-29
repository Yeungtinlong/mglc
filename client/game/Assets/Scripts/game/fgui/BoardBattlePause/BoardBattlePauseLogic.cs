/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardBattlePauseData : IShowData
{
    public int battleSerialId;
}

public partial class BoardBattlePauseLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        config.isBackDispose = false;
        EventBattlePauseData.create(true).dispatch();

        // 退出战斗
        model.exitBtn.onClick.Set(() =>
        {
            EventBattleExitData.create(showData.battleSerialId).dispatch();
            LayerBattleArrayLogic.dispose();
            BoardBattleEventSelectLogic.dispose();
            dispose();
        });

        // 继续
        model.continueBtn.onClick.Set(dispose);

        // 重新挑战
        model.restartBtn.onClick.Set(() =>
        {
            BoardBattleEventSelectLogic.dispose();
            EventBattleExitData.create(showData.battleSerialId).dispatch();
            dispose();
        });
    }

    public override void onDispose()
    {
        base.onDispose();
        EventBattlePauseData.create(false).dispatch();
    }
}