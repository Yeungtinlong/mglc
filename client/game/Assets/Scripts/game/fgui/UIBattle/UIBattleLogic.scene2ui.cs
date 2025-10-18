using ShineEngine;

public partial class UIBattleLogic : BaseLogic
{
    /// <summary>
    /// 战斗到UI
    /// </summary>
    /// <param name="param"></param>
    public void handleScene2UI(Scene2UIParam param)
    {
        if (param.type == Scene2UIType.none)
        {
            handleNone(param);
        }
        else if (param.type == Scene2UIType.tips)
        {
            TopTextInfoLogic.show(param.msg);
        }
        else if (param.type == Scene2UIType.showBattleUI)
        {
            showContent();
        }
    }

    /// <summary>
    /// 无操作
    /// </summary>
    /// <param name="param"></param>
    public void handleNone(Scene2UIParam param)
    {
        TopTextInfoLogic.show("被点击了。。。");
    }
}