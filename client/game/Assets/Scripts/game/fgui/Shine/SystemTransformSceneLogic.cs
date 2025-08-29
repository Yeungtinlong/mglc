/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class SystemTransformSceneData : IShowData
{
    /// <summary>
    /// 全黑回调
    /// </summary>
    public Action overFunc;
}
public partial class SystemTransformSceneLogic : BaseLogic
{

    private int timeOutIndex = 0;
    
    public override void onShow()
    {
    }

    public override void onEnterEnd()
    {
        base.onEnterEnd();
        showData.overFunc();
    }

    /// <summary>
    /// 显示遮挡，遮挡全黑回调
    /// </summary>
    /// <param name="overFunc"></param>
    /// <returns></returns>
    public static int show(Action overFunc)
    {
        int serialID = show(new SystemTransformSceneData() {overFunc = overFunc});
        return serialID;
    }
}