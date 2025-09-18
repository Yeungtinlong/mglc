using System;
using ShineEngine;
using UnityEngine;

/// <summary>
/// 初始化场景
/// </summary>
public class SceneBattleInitSceneStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();

        initScene(() =>
        {
            BattleManager.instance.scene2BattleAction.Invoke(new Scene2BattleParam()
            {
                type = Scene2BattleType.helperState,
                helperState = EnumSysBattleState.inBattle,
            });
        });
    }

    /// <summary>
    /// 初始化场景
    /// </summary>
    public void initScene(Action overCb = null)
    {
        var level = AdventureSystemUtils.curLevelId;
        var levelConfig = GLevelConfig.getG(level);
        GameObject obj = GameObject.Instantiate(AssetControl.getVersionAsset(levelConfig.map) as GameObject, targetObject.transform);
        if (obj == null)
        {
            return;
        }

        targetObject.levelObj = obj;
        overCb?.Invoke();
    }
}