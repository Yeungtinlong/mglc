
using System;
using System.Collections.Generic;
using DesignerScripts;

/// <summary>
/// 战斗工具类
/// </summary>
public static partial class BattleUtils
{
    public static void unpdateTimeLineModeBulletTime(TimelineObj timeline)
    {
        var newTimelineModel = timeline.model;
        var distance = getDistance(timeline.caster, timeline.defender);
        var bulletTime = (float)distance / GConstant.bulletSpeed;
        newTimelineModel.bulletTime = bulletTime;
        
        var bulletHandle = TimelineScripts.functions[TimelineScripts.playSightEffectOnDefenderBullet];
        var createDamageHandle = TimelineScripts.functions[TimelineScripts.createDamage];

        // 查找弹道与伤害节点
        var bulletNodeTime = -1f;
        var delayTime = 0f;// 因弹道处理，后续节点需要延后的时间
        int len = newTimelineModel.nodes.Length;
        for (int i = 0; i < len; i++)
        {
            newTimelineModel.nodes[i].timeElapsed += delayTime;
            var node = newTimelineModel.nodes[i];
            if (node.doEvent == bulletHandle)
            {
                bulletNodeTime = node.timeElapsed;
            }
            else if (node.doEvent == createDamageHandle && bulletNodeTime != -1f)
            {
                var newTime = bulletNodeTime + bulletTime;
                delayTime += newTime - node.timeElapsed;
                newTimelineModel.nodes[i].timeElapsed = newTime;
                bulletNodeTime = -1f;
            }
        }
        
        newTimelineModel.duration = newTimelineModel.nodes[^1].timeElapsed;
        
        timeline.model = newTimelineModel;
    }

}