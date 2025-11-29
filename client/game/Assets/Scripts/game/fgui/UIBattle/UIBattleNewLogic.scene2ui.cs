public partial class UIBattleNewData : IShowData
{

}
public partial class UIBattleNewLogic : BaseLogic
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
        }
        else if (param.type == Scene2UIType.showSelectCard)
        {
            handleShowSelectCard(param);
        }
        else if (param.type == Scene2UIType.viewBattleInfo)
        {
            handleViewBattleInfo(param);
        }
        else if (param.type == Scene2UIType.selectPedestal)
        {
            handleSelectPedestal(param);
        }
        else if (param.type == Scene2UIType.selectCardOver)
        {
            handleSelectCardOver(param);
        }
        else if (param.type == Scene2UIType.showStat)
        {
            handleShowStat(param);
        }
        else if (param.type == Scene2UIType.showMonster)
        {
            handleShowMonster(param);
        }
        else if (param.type == Scene2UIType.showRedBg) // 显示红色背景
        {
            handleShowRedBg(param);
        }
        else if (param.type == Scene2UIType.hideRedBg) // 隐藏红色背景
        {
            handleHideRedBg(param);
        }
        else if (param.type == Scene2UIType.showPause) // 暂停
        {
            handleShowPause(param);
        }
        else if (param.type == Scene2UIType.showNewMonster) // 新怪物
        {
            handleShowNewMonster(param);
        }
        else if (param.type == Scene2UIType.showBattleWin) // 胜利
        {
            BoardBattleWinLogic.show();
        }
        else if (param.type == Scene2UIType.showBattleOver) // 失败
        {
            BoardBattleOverLogic.show();
        }
        else if (param.type == Scene2UIType.showBattleRelive) // 复活 
        {
            BoardBattleReliveLogic.show();
        }
        else if (param.type == Scene2UIType.showTurretInfo) // 显示炮台信息 
        {
            BoardTurretInfoLogic.show(new BoardTurretInfoData()
            {
                turretId = param.id
            });
        }
        else if (param.type == Scene2UIType.showPerfeceWin) // 完美通关
        {
            BoardBattlePerfectLogic.show();
        }
        else if (param.type == Scene2UIType.showArriveWin) // 抵达终点站
        {
            BoardBattleArriveEndStationLogic.show();
        }
        else if (param.type == Scene2UIType.hideBattleLoading) // 隐藏加载界面
        {
            GFGUIUtils.hideTransformScene();
            TopLoadingLogic.hideLoading();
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

    /// <summary>
    /// 三选一
    /// </summary>
    public void handleShowSelectCard(Scene2UIParam param)
    {
        hideSelectPedestal();
        showSelectCard();
    }
    
    /// <summary>
    /// 查看战斗信息
    /// </summary>
    public void handleViewBattleInfo(Scene2UIParam param)
    {
        hideSelectCard();
        showViewBattleInfo();
    }

    /// <summary>
    /// 选择基座
    /// </summary>
    /// <param name="param"></param>
    public void handleSelectPedestal(Scene2UIParam param)
    {
        showSelectPedestal();
    }
    
    /// <summary>
    /// 三选一结束
    /// </summary>
    /// <param name="param"></param>
    public void handleSelectCardOver(Scene2UIParam param)
    {
        hideSelectPedestal();
    }

    /// <summary>
    /// 显示伤害统计
    /// </summary>
    /// <param name="param"></param>
    public void handleShowStat(Scene2UIParam param)
    {
        model.statComp.logic.refreshUI(param.posVec);
    }

    /// <summary>
    /// 显示怪物信息
    /// </summary>
    /// <param name="param"></param>
    public void handleShowMonster(Scene2UIParam param)
    {
        BoardMonsterLogic.show();
    }

    /// <summary>
    /// 显示红色背景
    /// </summary>
    /// <param name="param"></param>
    public void handleShowRedBg(Scene2UIParam param)
    {
        model.redComp.visible = true;
        model.redComp.t0.Play(-1, 0, () => { });
    }
    
    /// <summary>
    /// 隐藏红色背景
    /// </summary>
    /// <param name="param"></param>
    public void handleHideRedBg(Scene2UIParam param)
    {
        model.redComp.t0.Stop();
        model.redComp.visible = false;
    }

    /// <summary>
    /// 显示暂停界面
    /// </summary>
    /// <param name="param"></param>
    public void handleShowPause(Scene2UIParam param)
    {
        BoardBattlePauseLogic.show();
    }

    /// <summary>
    /// 新怪物
    /// </summary>
    /// <param name="param"></param>
    public void handleShowNewMonster(Scene2UIParam param)
    {
        BoardNewMonsterLogic.show(new BoardNewMonsterData()
        {
            monsterId = param.id
        });
    }
}