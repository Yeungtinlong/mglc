using UnityEngine;
using UnityEngine.UI;
using ShineEngine;
using System;
using System.Collections.Generic;
using System.Text;

public class SampleScene : BaseScene
{
    public int _aLogicSerialID;

    public override SceneDefine getDefine()
    {
        _sceneDefine = new SceneDefine();
        _sceneDefine.sceneName = "root";
        _sceneDefine.addLoadRes("scene/root.unity");
        return _sceneDefine;
    }

    public override void onSceneLoad()
    {
        base.onSceneLoad();
        SystemMaskLogic.show();
        UIShowUtils.initAndShow();
    }

    protected override void registLogics()
    {
        //添加Alogic
        _aLogicSerialID = addLogic<SampleSceneALogic>();
        //添加logic
        addLogic<SampleSceneBLogic>();
    }
    
}