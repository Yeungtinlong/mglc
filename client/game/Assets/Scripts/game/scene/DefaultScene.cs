using UnityEngine;
using UnityEngine.UI;
using ShineEngine;
using System;
using System.Collections.Generic;
using System.Text;

public class DefaultScene : BaseScene
{
    public int _aLogicSerialID;

    public override SceneDefine getDefine()
    {
        _sceneDefine = new SceneDefine();
        _sceneDefine.sceneName = "default";
        _sceneDefine.addLoadRes("scene/default.unity");
        return _sceneDefine;
    }
}