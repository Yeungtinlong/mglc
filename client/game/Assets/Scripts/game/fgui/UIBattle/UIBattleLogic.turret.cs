/// <summary>
/// 炮台
/// </summary>
public partial class UIBattleLogic : BaseLogic
{
    /// <summary>
    /// 刷新炮台UI
    /// </summary>
    public void refreshTurretUI()
    {
        model.contentComp.turretList.itemRenderer = (index, item) =>
        {
            var itemTurret = item as ItemBattleTurretSelect;
            itemTurret.numLb.visible = false;
        };
        model.contentComp.turretList.numItems = 5;
    }    
}