using ShineEngine;
using UnityEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class UIBattleFinishStateObj : BaseUIBattleStateObj
{
    private int timeOutIndex = -1;
    public override void onEnter()
    {
        base.onEnter();
        // Ctrl.log("UIBattleFinishStateObj  onEnter");

        // 显示结算界面
        targetObject.showBattleResult();
        targetObject.hideSkillList();
    }
   
    public override void onDispose()
    {
        base.onDispose();
        if (timeOutIndex != -1)
        {
            TimeDriver.instance.clearTimeOut(timeOutIndex);
        }
        
        // Ctrl.log("UIBattleFinishStateObj  onDispose");
    }
}