/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleBeginStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        
        // 经验值
        BattleUIManager.instance.uguiUIBattle.refreshExp();
        
        // 站台
        BattleUIManager.instance.uguiUIBattle.refreshStationUI();
        
        // 怪物
        BattleUIManager.instance.uguiUIBattle.refreshMonsterNumPro();
        
        // 英雄技能
        BattleUIManager.instance.uguiUIBattle.refreshSkillUI();
        
        // 炮台
        BattleUIManager.instance.uguiUIBattle.refreshTurretUI();
        
        // 新怪物
        BattleUIManager.instance.uguiUIBattle.refreshNewMonster();

        // 刷新资源
        BattleUIManager.instance.uguiUIBattle.refreshRes();
    }
}