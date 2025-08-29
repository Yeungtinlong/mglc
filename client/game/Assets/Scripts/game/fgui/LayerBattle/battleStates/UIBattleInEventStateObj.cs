using ShineEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class UIBattleInEventStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        refreshBg();
        // Ctrl.log("UIBattleInEventStateObj  onEnter");

        BoardGetSelectCardLogic.dispose();//选择卡牌时，关闭加成卡牌页面
        targetObject.model.cardComp.logic.showOrHideSkillDetail();
        targetObject.hideSkillList();
        BoardBattleEventSelectLogic.show(new BoardBattleEventSelectData(){battleSerialId = dyData().serialID},
            (state) =>
            {
                targetObject.model.roleGroup.logic.clearRole();
            });
    }

    public override void onUpdate(int dt)
    { 
        base.onUpdate(dt);
        
    }

    public override void onExit()
    {
        base.onExit();
        // Ctrl.log("UIBattleInEventStateObj  onExit");
    }
}