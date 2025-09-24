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

        // 窗户
        initWindow(obj);
        
        // 场景路径点
        initPathPos(obj);

        // 基座
        initPedestal(obj);
        
        // 英雄 
        initHero();
        
        targetObject.levelObj = obj;
        overCb?.Invoke();
    }

    /// <summary>
    /// 初始化窗户
    /// </summary>
    /// <param name="obj"></param>
    public void initWindow(GameObject obj)
    {
        var windowObj = obj.transform.Find("gTrain/gWindow").gameObject;
        if (windowObj == null)
        {
            Ctrl.errorLog("列车未配置窗口节点");
            return;
        }
        
        var windownUIManager = windowObj.GetComponent<WindowUIManager>();
        if (windownUIManager == null)
        {
            windowObj.AddComponent<WindowUIManager>();
        }   
    }
    
    /// <summary>
    /// 初始化路径点组件
    /// </summary>
    /// <param name="obj"></param>
    public void initPathPos(GameObject obj)
    {
        var pathPosObj = obj.transform.Find("gPathPos").gameObject;
        if (pathPosObj == null)
        {
            Ctrl.errorLog("未配置路径点或者路径点父节点名字不是gPathPos");
            return;
        }
        var mapPathComp = pathPosObj.GetComponent<MapPathPosUI>();
        if (mapPathComp == null)
        {
            pathPosObj.AddComponent<MapPathPosUI>();
        }    
    }

    /// <summary>
    /// 初始化基座
    /// </summary>
    /// <param name="obj"></param>
    public void initPedestal(GameObject obj)
    {
        var pathPosObj = obj.transform.Find("gPedestal").gameObject;
        if (pathPosObj == null)
        {
            Ctrl.errorLog("未配置基座节点点或者节点名字不是gPedestal");
            return;
        }
        var pedestalhComp = pathPosObj.GetComponent<PedestalUIManager>();
        if (pedestalhComp == null)
        {
            pathPosObj.AddComponent<PedestalUIManager>();
        }  
    }

    /// <summary>
    /// 初始化英雄
    /// </summary>
    public void initHero()
    {
        // 英雄
        {
            var heroItemDict = GPlayer.data.user.heroData.heroItemDict;
            foreach (var kv in heroItemDict)
            {
                if (kv.Value.pos > 0 && kv.Value.level > 0)
                {
                    targetObject.unitUIManager.createHeroObj(kv.Value.id);
                }
            }    
        }
    }
}