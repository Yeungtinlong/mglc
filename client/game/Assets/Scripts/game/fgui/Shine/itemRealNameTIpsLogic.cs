/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class itemRealNameTIpsLogic : ItemLogic
{
    /// <summary>
    /// 缓冲计时器
    /// </summary>
    private int timeIndex = 0;
    
    /// <summary>
    /// 缓冲tween
    /// </summary>
    private int tweenIndex = 0;
    
    /// <summary>
    /// 显示中等待消失时间
    /// </summary>
    private int waitTime = 3000;
    
    /// <summary>
    ///  显示提示信息
    /// </summary>
    /// <param name="str"></param>
    public void showTips(string str) {


        if (timeIndex != 0)
        {
            TimeDriver.instance.clearTimeOut(timeIndex);
        }
        
        if (tweenIndex != 0)
        {
            Tween.normal.kill(timeIndex);
        }
        
        model.tipsLb.text = str;
        model.alpha = 1;
        timeIndex = TimeDriver.instance.setTimeOut((() =>
        {
            tweenIndex = Tween.normal.create(1.0f, 0.0f, 500, (float value) => { model.alpha = value; });
        }),waitTime);
    }

    public override void onDispose()
    {
        base.onDispose();
        if (timeIndex != 0)
        {
            TimeDriver.instance.clearTimeOut(timeIndex);
        }
        
        if (tweenIndex != 0)
        {
            Tween.normal.kill(timeIndex);
        }
    }
}