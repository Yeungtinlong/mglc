using System;
using ShineEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class UIBattleLoadStateObj : BaseUIBattleStateObj
{

    public override void onEnter()
    {
        base.onEnter();
        // showLog("==========[UIBattleLoadStateObj] 开始加载特效资源：", serialID);
        // retainLock();
        // SSet<string> loadList = getLoadEffectSet();
        // loadList.add(flyGoldEffectPath);
        // targetObject.model.effectComp.logic.loadEffect(loadList, (() =>
        // {
        //     showLog("==========[UIBattleLoadStateObj] 特效资源加载完成");
        //     releaseLock();
        //     
        //     //首关播放开始游戏
        //     if (saveData().progress == 0)
        //     {
        //         targetObject.model.logic.playBattleStartAni(battleSerialId);
        //     }
        // }));

        targetObject.startBattle();
    }

    private SSet<string> getLoadEffectSet()
    {
        IntList skillIDList = new IntList();

        skillIDList = BattlePlayerHandleUtils.getBattleSkillList(battleSerialId);

        return getSkillSet(skillIDList.toArray());
    }

    private SSet<string> getSkillSet(int[] skillIDs)
    {
        SSet<string> tmpList = new SSet<string>();
        for (var i = 0; i < skillIDs.Length; i++)
        {
            var battleEffectConfig = GBattleEffectConfig.getG(skillIDs[i]);
            if (!string.IsNullOrEmpty(battleEffectConfig.bottomEffectUrl))
            {
                tmpList.add(battleEffectConfig.bottomEffectUrl + ".prefab");
            }

            if (!string.IsNullOrEmpty(battleEffectConfig.topEffectUrl))
            {
                tmpList.add(battleEffectConfig.topEffectUrl + ".prefab");
            }
        }

        //战斗开始
        tmpList.add(GConstant.battleStart + ".prefab");

        tmpList.add("generated/unit/battleStart.prefab");
        

        tmpList.add("effects/Prefabs/debuff_dizziness.prefab");
        tmpList.add("effects/Prefabs/debuff_wound.prefab");
        tmpList.add("effects/Prefabs/debueff_imprison.prefab");
        tmpList.add("effects/Prefabs/debuff_silence.prefab");
        tmpList.add("effects/Prefabs/debuff_inhibition.prefab");
        tmpList.add("effects/Prefabs/buff_undead.prefab");
        tmpList.add("effects/Prefabs/ui_buffRelife.prefab");

        var atkEffectPoint = GBattleTimeLinePointConfigEx.playEffectPointIDMap;
        atkEffectPoint.forEach(((id, effectPath) =>
        {
            tmpList.add(effectPath + ".prefab");
            if (effectPath.IndexOf("ui_pet_atk_") != -1) //右边宠物普攻
            {
                tmpList.add(effectPath + "_right.prefab");
            }
        }));

        return tmpList;
    }


}