public partial class BattleUIManager
{
    /// <summary>
    /// 处理ui事件
    /// </summary>
    /// <param name="param"></param>
    public void handleUIEvent(UI2SceneParam param)
    {
        // 暂停战斗
        if (param.type == UI2SceneType.pauseBattle)
        {
            handlePauseBattle(param);
        }
        else if (param.type == UI2SceneType.continueBattle) // 继续战斗
        {
            handleContinueBattle(param);
        }
        else if (param.type == UI2SceneType.exitBattle) // 退出战斗
        {
        }
        else if (param.type == UI2SceneType.startBattle) // 开始战斗
        {
            handleStartBattle(param);
        }
        else if (param.type == UI2SceneType.heroCastSkill) // 英雄技能释放
        {
            handleHeroCastSkill(param);
        }
        else if (param.type == UI2SceneType.rageOver) // 惊吓完成
        {
            handleRageOver(param);
        }
        else if (param.type == UI2SceneType.trainStopOver) // 火车完全停下
        {
            handleTrainStopOver(param);
        }
        else if (param.type == UI2SceneType.skillAutoCast) // 英雄技能自动释放
        {
            BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
            {
                type = Scene2BattleType.skillAutoCast,
                isSkillAutoCast = param.isSkillAutoCast,
            });
        }
        else if (param.type == UI2SceneType.putPedestalStart) // 放炮台开始
        {
            instance.uguiUIPedestal.selectPedestalStart();
        }
        else if (param.type == UI2SceneType.putPedestalOver) // 放炮台结束
        {
            instance.uguiUIPedestal.selectPedestalOver();
        }
        else if (param.type == UI2SceneType.alterHelperState) // 修改战斗状态
        {
            _stateHelper.alterState(param.helperState);
        }
        else if (param.type == UI2SceneType.closeStat) // 关闭统计
        {
            instance.uguiUIBattle.btnStateClick(true);
        }
        else if (param.type == UI2SceneType.closeMonster) // 关闭怪物
        {
            instance.uguiUIBattle.btnStateClick(true);
        }
        else if (param.type == UI2SceneType.selectCardUse) // 选择卡牌
        {
            instance.uguiUIBattle.selectCardOver();
            instance.uguiUIBattle.refreshTurretUI();
            BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
            {
                type = Scene2BattleType.selectCardUse,
            });
        }
        else if (param.type == UI2SceneType.refreshRes) // 刷新资源
        {
            instance.uguiUIBattle.refreshRes();
        }
        else if (param.type == UI2SceneType.enterGame) // 进入游戏
        {
            instance.uguiUIBattle.enterGame();
        }
    }

    /// <summary>
    /// 暂停战斗
    /// </summary>
    public void handlePauseBattle(UI2SceneParam param)
    {
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.pauseBattle
        });
    }

    /// <summary>
    /// 继续战斗
    /// </summary>
    /// <param name="param"></param>
    public void handleContinueBattle(UI2SceneParam param)
    {
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.continueBattle
        });
    }
    
    /// <summary>
    /// 退出战斗
    /// </summary>
    /// <param name="param"></param>
    public void handleExitBattle(UI2SceneParam param)
    {
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.exitBattle
        });
    }

    /// <summary>
    /// 开始战斗
    /// </summary>
    /// <param name="param"></param>
    public void handleStartBattle(UI2SceneParam param)
    {
        _stateHelper = new SceneBattleStateHelper(this);
        
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.startBattle
        });
    }

    /// <summary>
    /// 英雄释放技能
    /// </summary>
    /// <param name="param"></param>
    public void handleHeroCastSkill(UI2SceneParam param)
    {
        var battleParam = new Scene2BattleParam()
        {
            type = Scene2BattleType.heroCastSkill,
            heroId = param.heroId,
            isCanCastSkill = true,
        };
        BattleManager.instance.scene2BattleAction?.Invoke(battleParam);
        param.isCanCastSkill = battleParam.isCanCastSkill;
    }

    /// <summary>
    /// 惊吓完成
    /// </summary>
    /// <param name="param"></param>
    public void handleRageOver(UI2SceneParam param)
    {
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.rageOver,
            serialId = param.serialId,
        });
    }
    
    /// <summary>
    /// 火车完全停下
    /// </summary>
    /// <param name="param"></param>
    public void handleTrainStopOver(UI2SceneParam param)
    {
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.trainStopOver,
        });
    }
}