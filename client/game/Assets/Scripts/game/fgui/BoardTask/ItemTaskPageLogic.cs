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

        for (int i = 0; i < expItemList.Count; i++)
        {
            var itemExp = expItemList[i];
            var expConfig = GTaskPointsConfig.getG(itemExp.logic.id);
            itemExp.expLb.text = expConfig.points.ToString();
        }
    }
    
    /// <summary>
    /// 任务
    /// </summary>
    public void refreshTaskUI()
    {
        var taskIdList = GTaskConfig.getGDic().getSortedKeyList();
        model.taskList.itemRenderer = (index, item) =>
        { 
            var taskConfig = GTaskConfig.getG(taskIdList[index]);
            var itemTask = item as ItemTask;
            itemTask.nameLb.text = GLanguageConfig.getText(taskConfig.desc);
            itemTask.expLb.text = taskConfig.points.ToString();
            itemTask.proLb.text = "0" + "/" + taskConfig.conditions;
            itemTask.proImg.fillAmount = 0.5F;
            itemTask.stateController.selectedIndex = 0;
        };
        model.taskList.numItems = taskIdList.Count;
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