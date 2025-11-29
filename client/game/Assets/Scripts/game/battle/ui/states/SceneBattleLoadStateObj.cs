using System;
using ShineEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleLoadStateObj : BaseUIBattleStateObj
{
    public int loadTime = 0;
    public int loadMaxTime = 500;
    
    public override void onEnter()
    {
        base.onEnter();
        var level = AdventureSystemUtils.curLevelId;
        SSet<string> resSet = AdventureSystemUtils.getBattleRes(level);
        retainLock();
        loadRes(resSet, () =>
        {
            releaseLock();
#if !UNITY_EDITOR
            loadTime = loadMaxTime;
#endif
        });

        loadTime = 0;
    }

    
    
    /// <summary>
    /// 加载资源
    /// </summary>
    /// <param name="list"></param>
    /// <param name="over"></param>
    public void loadRes(SSet<string> list, Action over)
    {
        AssetControl.loadSetVersionAsset(list, ((b, s, arg3) =>
        {
            list.forEach(s => {});
            over?.Invoke();
        }));
    }

    public override void onUpdate(int dt)
    {
        base.onUpdate(dt);

        loadTime += dt;
        
        if (loadTime >= loadMaxTime)
        {
            targetObject.stateHelper.alterState(EnumBattleState.initScene);
        }
    }
}