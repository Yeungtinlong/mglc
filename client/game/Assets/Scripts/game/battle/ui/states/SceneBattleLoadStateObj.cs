using System;
using ShineEngine;

/// <summary>
/// 初始化状态
/// </summary>
public class SceneBattleLoadStateObj : BaseUIBattleStateObj
{
    public override void onEnter()
    {
        base.onEnter();
        SSet<string> resSet = getBattleRes();
        retainLock();
        loadRes(resSet, () =>
        {
            releaseLock();
            targetObject.stateHelper.alterState(EnumBattleState.initScene);
        });
    }

    /// <summary>
    /// 获取战斗资源
    /// </summary>
    /// <returns></returns>
    public SSet<string> getBattleRes()
    {
        var resSet = new SSet<string>();

        var level = AdventureSystemUtils.curLevelId;
        var levelConfig = GLevelConfig.getG(level);

        // 英雄
        {
            var heroList = UserSystemUtils.getHeroPosList();
            foreach (var heroItemData in heroList)
            {
                var heroConfig = GHeroConfig.getG(heroItemData.id);
                var modelConfig = GModelConfig.getG(heroConfig.model);
                resSet.add(modelConfig.model);
            }    
        }
        
        // 战斗场景
        resSet.add(levelConfig.map);
        
        // 特效
        
        // 怪物
        
        return resSet;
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
}