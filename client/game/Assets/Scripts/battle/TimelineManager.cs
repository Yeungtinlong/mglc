using System.Collections;
using System.Collections.Generic;
using DesingerTables;
using ShineEngine;

///<summary>
///管理游戏中所有的timeline
///</summary>
public class TimelineManager : IManager
{
    private List<TimelineObj> timelines = new List<TimelineObj>();

    
    /// <summary>
    /// 获取 SceneVariants（去单利模式后使用）
    /// </summary>
    public SceneVariants sceneVariants;
    
    // Start is called before the first frame update
    public TimelineManager(SceneVariants sceneVariants)
    {
        this.sceneVariants = sceneVariants;
    }

    public void onUpdate(float delay)
    {
        if (timelines.Count <= 0) return;

        int idx = 0;
        while (idx < timelines.Count)
        {
            double wasTimeElapsed = timelines[idx].timeElapsed;
            timelines[idx].timeElapsed += delay * timelines[idx].timeScale;

            //判断有没有返回点
            if (
                timelines[idx].model.chargeGoBack.atDuration <= timelines[idx].timeElapsed &&
                timelines[idx].model.chargeGoBack.atDuration >= wasTimeElapsed
            )
            {
                if (timelines[idx].caster != null)
                {
                    ChaState cs = timelines[idx].caster;
                    if (cs.dynamicData.charging == true)
                    {
                        timelines[idx].timeElapsed = timelines[idx].model.chargeGoBack.gotoDuration;
                        continue; 
                    }
                }
            }

            if (timelines[idx].model.id != null && timelines[idx].model.nodes != null)
            {
                //执行时间点内的事情
                for (int i = 0; i < timelines[idx].model.nodes.Length; i++)
                {
                    if (timelines[idx].model.nodes[i].doEvent == null)
                    {
                        break;
                    }

                    if (
                        timelines[idx].model.nodes[i].timeElapsed <= timelines[idx].timeElapsed &&
                        timelines[idx].model.nodes[i].timeElapsed >= wasTimeElapsed
                    )
                    {
                        var timelineCfg = GBattleTimeLineConfig.getG(int.Parse(timelines[idx].model.id));
                        if (timelineCfg == null)
                        {
                            Ctrl.errorLog("找不到 GBattleTimeLineConfig 配置 key:" + int.Parse(timelines[idx].model.id));
                        }
                        
                        timelines[idx].model.nodes[i].doEvent(
                            timelines[idx],
                            timelineCfg.pointArr[i],
                            timelines[idx].model.nodes[i].eveParams
                        );
                    }
                }
            }


            //判断timeline是否终结
            if (timelines[idx].model.duration <= timelines[idx].timeElapsed)
            {
                timelines.RemoveAt(idx);
            }
            else
            {
                idx++;
            }
        }
    }

    ///<summary>
    ///添加一个timeline
    ///<param name="timelineModel">要添加的timeline的model</param>
    ///<param name="caster">timeline的负责人</param>
    ///<param name="source">添加的源数据，比如技能就是skillObj</param>
    ///</summary>
    public void AddTimeline(TimelineModel timelineModel, ChaState caster, ChaState defender, SkillObj source,int index)
    {
        if (CasterHasTimeline(caster) == true) return;
        this.timelines.Add(new TimelineObj(timelineModel, caster, defender, source,index));
    }

    ///<summary>
    ///添加一个timeline
    ///<param name="timelineModel">要添加的timeline</param>
    ///</summary>
    public void AddTimeline(TimelineObj timeline)
    {
        if (timeline.caster == null /* && CasterHasTimeline(timeline.caster) == true*/)
        {
            ShineEngine.Ctrl.log("timeLine======失败===1============= ");

            return;
        }

        this.timelines.Add(timeline);
    }

    /// <summary>
    /// 是否有Timeline对象
    /// </summary>
    /// <param name="caster"></param>
    /// <returns></returns>
    public bool CasterHasTimeline(ChaState caster)
    {
        for (var i = 0; i < timelines.Count; i++)
        {
            if (timelines[i].caster == caster) return true;
        }

        return false;
    }
    
    /// <summary>
    /// 清空Timeline
    /// </summary>
    public void clear()
    {
        timelines.Clear();
    }
}