using System;

/// <summary>
/// Scene2MainUI
/// </summary>
public partial class LayerMainLogic : BaseLogic
{
    /// <summary>
    /// 场景到MainUI
    /// </summary>
    /// <param name="param"></param>
    public void handleScene2UI(Scene2MainUIParam param)
    {
        if (param.type == Scene2MainUIType.none)
        {
        }
        else if (param.type == Scene2MainUIType.tips)
        {
            TopTextInfoLogic.show(param.msg);
        }
        else if (param.type == Scene2MainUIType.mainUIHide)
        {
            handleMainUIHide();
        }
    }

    /// <summary>
    /// 隐藏主界面
    /// </summary>
    public void handleMainUIHide()
    {
        LayerGameLogic.logic.battleStart();
        UIBattleNewLogic.show();
    }
}