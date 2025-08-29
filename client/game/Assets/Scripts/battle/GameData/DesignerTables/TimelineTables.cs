using System.Collections;
using System.Collections.Generic;
using DesignerScripts;
using ShineEngine;


namespace DesingerTables
{
    public class TimelineTables
    {
        public static Dictionary<int, TimelineModel> data = new Dictionary<int, TimelineModel>()
        {
        };

        public static void InitTable()
        {
            if (data.Count > 0)
            {
                return;
            }
            GBattleTimeLineConfig.getGDic().forEach((id, cfg) =>
            {
                if (cfg.pointArr != null && cfg.pointArr.Length > 0)
                {
                    SList<TimelineNode> nodes = new SList<TimelineNode>();
                    for (var i = 0; i < cfg.pointArr.Length; i++)
                    {
                        var timeLinePointCfg = GBattleTimeLinePointConfig.getG(cfg.pointArr[i]);
                        if (timeLinePointCfg == null)
                        {
                            Ctrl.errorLog("找不到 GBattleTimeLinePointConfig 配置 key:" + cfg.pointArr[i]);
                            continue;
                        }
                        TimelineNode timelineNode = new TimelineNode(timeLinePointCfg.time, timeLinePointCfg.Name,
                            timeLinePointCfg.id,timeLinePointCfg.paramArr);
                        nodes.add(timelineNode);
                    }

                    data.Add(id, new TimelineModel(id.ToString(), nodes.toArray(), nodes[^1].timeElapsed, TimelineGoTo.Null));
                }
            });
        }
    }
}