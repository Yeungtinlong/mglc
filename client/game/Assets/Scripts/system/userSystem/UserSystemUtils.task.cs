using ShineEngine;

/// <summary>
/// 任务数据
/// </summary>
public static partial class UserSystemUtils
{
    public static void initNewTaskData()
    {
        initTaskData();
    }
    
    /// <summary>
    /// 初始化任务数据
    /// </summary>
    public static void initTaskData()
    {
        var taskData = getTaskData();
        taskData.itemDict.Clear();
        
        var taskIdList = GTaskConfig.getGDic().getSortedKeyList();
        foreach (var taskId in taskIdList)
        {
            var achievementType = taskId;

            var achievementItemData = getAchievementItemData(achievementType);
            taskData.itemDict[achievementType] = new TaskItemdata()
            {
                pro = achievementItemData.pro,
                type = achievementType,
            };
        }
    }
    
    /// <summary>
    /// 任务奖励
    /// </summary>
    /// <param name="evt"></param>
    public static void taskReward(EventTaskData evt)
    {
        var taskData = getTaskData();
        
        var taskIdList = GTaskConfig.getGDic().getSortedKeyList();
        var rewardIdList = new SList<int>();
        foreach (var taskId in taskIdList)
        {
            var taskConfig = GTaskConfig.getG(taskId);
            // 是否可领取
            var maxPro = getTaskMaxPro(taskId);
            var itemData = getTaskItemData(taskId);
            if (itemData.pro + taskConfig.conditions <= maxPro && !taskData.isTaskReward(taskId))
            {
                rewardIdList.add(taskConfig.reward);
                taskData.taskRewardIdList.Add(taskId);
                taskData.exp += taskConfig.points;
            }
        }

        if (rewardIdList.Count == 0)
        {
            evt.code = ErrorCode.ERROR_CODE_PARAM_INVALID;
            evt.message = ConstantUtils.rewardError2Txt;
            return;
        }
        
        // 发奖
        var rewardEvt = EventSendRewardData.create();
        rewardEvt.rewardConfigIdArr = rewardIdList.toArray();
        rewardEvt.dispatch();
        
        evt.rewardList = ResSystemUtils.mergeRewardData(rewardEvt.rewardList);

        initTaskRedPoint();
    }
    
    /// <summary>
    /// 经验奖励
    /// </summary>
    /// <param name="evt"></param>
    public static void expReward(EventTaskData evt)
    {
        var taskData = getTaskData();
        var idList = GTaskPointsConfig.getGDic().getSortedKeyList();
        var rewardIdList = new SList<int>();
        foreach (var id in idList)
        {
            var taskPointsConfig = GTaskPointsConfig.getG(id);
            if (taskPointsConfig.points <= taskData.exp && !taskData.isExpReward(id))
            {
                rewardIdList.add(taskPointsConfig.reward);
                taskData.expRewardIdList.Add(id);
            }
        }
        
        if (rewardIdList.Count == 0)
        {
            evt.code = ErrorCode.ERROR_CODE_PARAM_INVALID;
            evt.message = ConstantUtils.rewardError2Txt;
            return;
        }
        
        // 发奖
        var rewardEvt = EventSendRewardData.create();
        rewardEvt.rewardConfigIdArr = rewardIdList.toArray();
        rewardEvt.dispatch();
        
        evt.rewardList = ResSystemUtils.mergeRewardData(rewardEvt.rewardList);
        
        initTaskRedPoint();
    }

    /// <summary>
    /// 任务数据
    /// </summary>
    /// <returns></returns>
    public static TaskData getTaskData()
    {
        return GPlayer.data.user.taskData;
    }

    /// <summary>
    /// 任务条目数据
    /// </summary>
    /// <param name="type"></param>
    /// <returns></returns>
    public static TaskItemdata getTaskItemData(int type)
    {
        var taskData = getTaskData();
        if (!taskData.itemDict.TryGetValue(type, out var itemData))
        {
            var achievementItemData = getAchievementItemData(type);
            itemData = new TaskItemdata()
            {
                pro = achievementItemData.pro,
                type = type,
            };
            taskData.itemDict[type] = itemData;
        }
        return itemData;
    }
    
    /// <summary>
    /// 任务进度
    /// </summary>
    /// <param name="type"></param>
    /// <returns></returns>
    public static int getTaskMaxPro(int type)
    {
        return getAchievementItemData(type).pro;
    }

    /// <summary>
    /// 任务奖励数据列表
    /// </summary>
    /// <returns></returns>
    public static SList<RewardItemDataState> getTaskItemDataList()
    {
        var taskData = getTaskData();
        
        SList<RewardItemDataState> itemList = new SList<RewardItemDataState>();
        var taskIdList = GTaskConfig.getGDic().getSortedKeyList();
        foreach (var taskId in taskIdList)
        {
            var taskConfig = GTaskConfig.getG(taskId);
            // 是否可领取
            var maxPro = getTaskMaxPro(taskId);
            var itemData = getTaskItemData(taskId);
            var state = 2;
            if (itemData.pro + taskConfig.conditions <= maxPro )
            {
                state = taskData.isTaskReward(taskId) ? 3 : 1;
            }
            itemList.add(new RewardItemDataState()
            {
                id = taskId,
                state = state,
            });
        }
        
        itemList.sort((a, b) =>
        {
            if (a.state == b.state)
            {
                return a.id - b.id;
            }

            return a.state - b.state;
        });
        return itemList;
    }

    /// <summary>
    /// 任务奖励红点
    /// </summary>
    public static void initTaskRedPoint()
    {
        var taskData = getTaskData();
        
        var taskIdList = GCommonConfigEx.taskIdList;
        var count = 0;
        foreach (var taskId in taskIdList)
        {
            var taskConfig = GTaskConfig.getG(taskId);
            // 是否可领取
            var maxPro = getTaskMaxPro(taskId);
            var itemData = getTaskItemData(taskId);
            var state = 2;
            if (itemData.pro + taskConfig.conditions <= maxPro && !taskData.isTaskReward(taskId))
            {
                count = 1;
                break;
            }
        }

        // 任务经验
        if (count == 0)
        {
            var expIdList = GCommonConfigEx.taskExpIdList;
            foreach (var expId in expIdList)
            {
                var expConfig = GTaskPointsConfig.getG(expId);
                if (expConfig.points <= taskData.exp && !taskData.isExpReward(expId))
                {
                    count = 1;
                    break;
                }
            }
        }
        
        getRedPosition(GRedPointType.Task).redPointNum = count;
    }
}