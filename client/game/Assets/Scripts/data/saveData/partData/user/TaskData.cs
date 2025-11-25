using System.Collections.Generic;
using MemoryPack;

[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class TaskData
{
    // 经验
    public int exp;

    // 经验奖励
    public List<int> expRewardIdList = new List<int>();

    // 任务奖励
    public List<int> taskRewardIdList = new List<int>();

    // 任务数据
    public Dictionary<int, TaskItemdata> itemDict = new Dictionary<int, TaskItemdata>();
    
    /// <summary>
    /// 是否领取经验奖励
    /// </summary>
    /// <param name="expRewardId"></param>
    /// <returns></returns>
    public bool isExpReward(int expRewardId)
    {
        return expRewardIdList.Contains(expRewardId);
    }

    /// <summary>
    /// 任务奖励是否领取
    /// </summary>
    /// <param name="taskId"></param>
    /// <returns></returns>
    public bool isTaskReward(int taskId)
    {
        return taskRewardIdList.Contains(taskId);
    }
}

/// <summary>
/// 任务条目数据
/// </summary>
[MemoryPackable,UnityEngine.Scripting.Preserve]
public partial class TaskItemdata : AchievementItemData
{
    
}