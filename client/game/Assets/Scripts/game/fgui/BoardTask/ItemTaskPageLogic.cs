using ShineEngine;
using UnityEngine;

public partial class ItemTaskPageLogic : ItemLogic
{
    // 剩余时间
    public long leftTime;

    // 是否初始化
    public bool isExpInit;

    public SList<ItemTaskExp> expItemList = new SList<ItemTaskExp>();
    
    public override void onShow()
    {
        addIntervalFunc(refreshLeftTime, 200);
    }
    
    public void refreshUI()
    {
        setLeftTime();
        refreshLeftTime(0);
        
        refreshExpUI();
        
        refreshTaskUI();
    }

    /// <summary>
    /// 经验
    /// </summary>
    public void refreshExpUI()
    {
        if (!isExpInit)
        {
            isExpInit = true;

            var posY = 66;
            var startX = model.proImg.x;
            var expList = GTaskPointsConfig.getGDic().getSortedKeyList();
            foreach (var exp in expList)
            {
                var expConfig = GTaskPointsConfig.getG(exp);
                var itemExp = ItemTaskExp.create();
                itemExp.position = new Vector2(startX + expConfig.points / 100F * model.proImg.width, posY);
                itemExp.name = "ItemTaskExp" + "_" + exp;
                itemExp.logic.id = exp;
                model.AddChild(itemExp);
                expItemList.add(itemExp);    
            }
        }

        var taskData = UserSystemUtils.getTaskData();
        for (int i = 0; i < expItemList.Count; i++)
        {
            var itemExp = expItemList[i];
            var id = itemExp.logic.id;
            var expConfig = GTaskPointsConfig.getG(id);
            itemExp.expLb.text = expConfig.points.ToString();
            if (taskData.exp >= expConfig.points)
            {
                itemExp.stateController.selectedIndex = taskData.expRewardIdList.Contains(id) ? 3 : 1;
            }
            else
            {
                itemExp.stateController.selectedIndex = 2;
            }
            
            itemExp.onClick.Set(() =>
            {
                if (itemExp.stateController.selectedIndex == 1)
                {
                    var taskEvt = EventTaskData.create();
                    taskEvt.type = taskEvt.expRewardType();
                    taskEvt.dispatch(() =>
                    {
                        if (taskEvt.code == ErrorCode.ERROR_CODE_OK)
                        {
                            refreshUI();
                            BoardRewardGetLogic.show(new BoardRewardGetData()
                            {
                                rewardList = taskEvt.rewardList
                            });
                        }
                        else
                        {
                            TopTextInfoLogic.show(taskEvt.message);
                        }
                    });
                }
            });
        }

        model.expLb.text = taskData.exp.ToString();
        model.proImg.fillAmount = taskData.exp / 100F;
    }
    
    /// <summary>
    /// 任务
    /// </summary>
    public void refreshTaskUI()
    {
        var itemList = UserSystemUtils.getTaskItemDataList();
        model.taskList.itemRenderer = (index, item) =>
        {
            var taskId = itemList[index].id;
            var state = itemList[index].state;
            var taskItemData = UserSystemUtils.getTaskItemData(taskId);
            var maxPro = UserSystemUtils.getTaskMaxPro(taskId);
            
            var taskConfig = GTaskConfig.getG(taskId);
            var itemTask = item as ItemTask;
            itemTask.nameLb.text = GLanguageConfig.getText(taskConfig.desc);
            itemTask.expLb.text = taskConfig.points.ToString();
            if (state == RewardState.can || state == RewardState.yes)
            {
                itemTask.proLb.text = taskConfig.conditions + "/" + taskConfig.conditions;
                itemTask.proImg.fillAmount = 1F;
            }
            else
            {
                var tmpPro = maxPro - taskItemData.pro;
                if (tmpPro < 0)
                {
                    tmpPro = 0;
                }
                itemTask.proLb.text = tmpPro + "/" + taskConfig.conditions;
                itemTask.proImg.fillAmount = tmpPro / (float)taskConfig.conditions;
            }
            
            itemTask.stateController.selectedIndex = state;
            
            // 前往
            itemTask.goBtn.onClick.Set(() =>
            {
                var wayGoType = UserSystemUtils.getTaskWayGoType(taskId);
                LayerGameLogic.gotoPanel(wayGoType, ret =>
                {
                    if (ret)
                    {
                        BoardTaskLogic.dispose();
                    }
                });
            });
            
            // 领取奖励
            itemTask.receiveBtn.onClick.Set(() =>
            {
                var taskEvt = EventTaskData.create();
                taskEvt.type = taskEvt.taskRewardType();
                taskEvt.dispatch(() =>
                {
                    if (taskEvt.code == ErrorCode.ERROR_CODE_OK)
                    {
                        refreshUI();
                        BoardRewardGetLogic.show(new BoardRewardGetData()
                        {
                            rewardList = taskEvt.rewardList
                        });
                    }
                    else
                    {
                        TopTextInfoLogic.show(taskEvt.message);
                    }
                });
            });
        };
        model.taskList.numItems = itemList.Count;
    }
    
    /// <summary>
    /// 设置倒计时
    /// </summary>
    public void setLeftTime()
    {
        var curTime = UserSystemUtils.getCurTimeMs();
        leftTime = TimeUtils.getNextDailyTime(curTime) - curTime;   
    }
    
    /// <summary>
    /// 刷新倒计时
    /// </summary>
    /// <param name="dt"></param>
    public void refreshLeftTime(int dt)
    {
        leftTime -= dt;

        if (leftTime <= 0)
        {
            setLeftTime();
        }
        
        model.timeDescLb.text = GLanguageConfig.getText("taskshuaxin");
        model.timeDescLb.setTextParams(stringTools.timeFormat5(leftTime / 1000));
    }
}