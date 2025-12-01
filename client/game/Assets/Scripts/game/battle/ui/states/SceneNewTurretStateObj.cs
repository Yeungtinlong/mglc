/// <summary>
/// 建造炮台
/// </summary>
public class SceneNewTurretStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        // 创建一个炮台
        var cardConfig = GCardConfig.getG(DYBattleData.shareData().cardData.selectCardId);
        targetObject.pedestalUIManager.createTurretObj(new CreateTurretParam()
        {
            id = dyData().selectPedestalId,
            turretType = cardConfig.turret,
            cardId = cardConfig.id,
        });

        targetObject.uguiUIBattle.selectCardOver();
        targetObject.uguiUIBattle.refreshTurretUI();
        targetObject.pedestalUIManager.playTurretUpgradeEffect();
        
        DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
        {
            type = Scene2UIType.selectCardOver
        });
    }

    public override void onUpdate(int dt)
    {
        base.onUpdate(dt);
    }

    public override void onExit()
    {
        base.onExit();
        
        targetObject.uguiUIPedestal.selectPedestalOver();
    }
}