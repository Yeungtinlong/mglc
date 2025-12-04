using System;
using ShineEngine;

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
        else if (param.type == Scene2MainUIType.mainUIShow)
        {
            handleMainUIShow();
        }
        else if (param.type == Scene2MainUIType.hideBattleLoading)
        {
            GFGUIUtils.hideTransformScene();
            TopLoadingLogic.hideLoading();
        }
        else if (param.type == Scene2MainUIType.retryBattle)
        {
            startBattle();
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

    /// <summary>
    /// 显示主界面
    /// </summary>
    public void handleMainUIShow()
    {
        LayerGameLogic.logic.battleExit();
        UIBattleNewLogic.dispose();
    }
}