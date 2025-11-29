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
            DYBattleData.shareData().scene2UIAction?.Invoke(new Scene2UIParam()
            {
                type = Scene2UIType.hideBattleLoading,
            });
            
            // 刚进游戏时切换场景加载中隐藏
            GFGUIUtils.hideTransformScene();
            
            BattleManager.instance.scene2BattleAction.Invoke(new Scene2BattleParam()
            {
                type = Scene2BattleType.helperState,
                helperState = EnumSysBattleState.main,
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

        // 重置相机视口大小
        BattleUIManager.instance.cameraMoveUI.resetData();
        
        // 默认材质
        BattleUIManager.instance.initDefaultMaterial();
        
        // 窗户
        initTrain(obj);
        
        // 场景路径点
        initPathPos(obj);

        // 基座
        initPedestal(obj);
        
        // 英雄 
        initHero();
        
        targetObject.uguiUIBattle.initBattle();
        targetObject.uguiUIPedestal.initPedestalData();
        
        targetObject.levelObj = obj;
        overCb?.Invoke();
    }

    /// <summary>
    /// 初始化火车
    /// </summary>
    /// <param name="obj"></param>
    public void initTrain(GameObject obj)
    {
        var trainObj = obj.transform.Find("gTrain").gameObject;
        if (trainObj == null)
        {
            Ctrl.errorLog("未配置列车节点");
            return;
        }
        
        var trainnUIManager = trainObj.GetComponent<TrainUIManager>();
        if (trainnUIManager == null)
        {
            trainnUIManager = trainObj.AddComponent<TrainUIManager>();
        }   
        trainnUIManager.initTrainData();
    }
    
    /// <summary>
    /// 初始化路径点组件
    /// </summary>
    /// <param name="obj"></param>
    public void initPathPos(GameObject obj)
    {
        var pathPosObj = obj.transform.Find("gTrain/gCarriage/gPathPos").gameObject;
        if (pathPosObj == null)
        {
            Ctrl.errorLog("未配置路径点或者路径点父节点名字不是gPathPos");
            return;
        }
        var mapPathComp = pathPosObj.GetComponent<MapPathPosUI>();
        if (mapPathComp == null)
        {
            mapPathComp = pathPosObj.AddComponent<MapPathPosUI>();
        }
        
        mapPathComp.initPathData();
    }

    /// <summary>
    /// 初始化基座
    /// </summary>
    /// <param name="obj"></param>
    public void initPedestal(GameObject obj)
    {
        var pathPosObj = obj.transform.Find("gTrain/gCarriage/gPedestal").gameObject;
        if (pathPosObj == null)
        {
            Ctrl.errorLog("未配置基座节点点或者节点名字不是gPedestal");
            return;
        }
        var pedestalhComp = pathPosObj.GetComponent<PedestalUIManager>();
        if (pedestalhComp == null)
        {
            pedestalhComp = pathPosObj.AddComponent<PedestalUIManager>();
        } 
        pedestalhComp.initPedestalData();
    }

    /// <summary>
    /// 初始化英雄
    /// </summary>
    public void initHero()
    {
        // 英雄
        {
            var heroList = UserSystemUtils.getHeroPosList();
            foreach (var heroItemData in heroList)
            {
                targetObject.unitUIManager.createHeroObj(heroItemData.id);
            }    
        }
    }

    public override void onExit()
    {
        base.onExit();
        
        targetObject.uguiUIPedestal.hideBgObj();
    }
}