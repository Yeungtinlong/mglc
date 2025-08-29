using ShineEngine;
using UnityEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class UIBattleBeginStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        // Ctrl.log("UIBattleBeginStateObj  onEnter");
        targetObject.refreshRound(dyData().serialID);
        targetObject.refreshShowSkillList(dyData().serialID);
        if (saveData().progress == 0)
        {
            var pos = new Vector3(targetObject.model.topEffectGroup.width / 2, targetObject.model.topEffectGroup.height / 2, 0);
            targetObject.model.topEffectGroup.logic.playEffect("generated/unit/uiAnimation_battle_start.prefab", pos, false, 
                0, 0, 1,Vector3.zero,0);
            MainC.audio.playSound(AudioUtils.battle_begin);
            targetObject.playRoleAllAnim(BattleAnimationName.idle, true);
        }
    }
}