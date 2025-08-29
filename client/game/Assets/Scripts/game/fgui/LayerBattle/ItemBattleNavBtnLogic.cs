public partial class ItemBattleNavBtnLogic : ItemLogic
{
    // 1加速 2自动
    public int type;

    // 特效地址
    public string effectUrl = "effects/prefabs/effect_battle_doubleSpeed.prefab";

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.effectComp.visible = false;
        model.effectComp.logic.loadEffect(effectUrl);
    }

    /// <summary>
    /// 刷新界面
    /// </summary>
    /// <param name="type">1加速 2自动</param>
    public void refreshUI(long battleSerialId, int type)
    {
        this.type = type;
        
        bool select = false;
        if (type == 1)
        {
            select = GPlayer.data.adventure.isSpeed;
        }
        else if (type == 2)
        {
            select = DYBattleData.serialData(battleSerialId).auto;
        }

        if (select)
        {
            model.effectComp.visible = true;
            model.effectComp.logic.playEffect();
            model.stateController.selectedIndex = 1;
        }
        else
        {
            model.effectComp.visible = false;
            model.stateController.selectedIndex = 0;
        }

        model.typeContrller.selectedIndex = type - 1;
    }
}