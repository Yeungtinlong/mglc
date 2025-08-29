using System;
using System.Collections;
using System.Collections.Generic;


///<summary>
///注意：和unity的timeline不是一个东西，这个概念出来的时候unity都还没出来。
///这是一段预约的事情的记录，也就是当timelineObj产生之后，就会开始计时，并且在每个“关键帧”（类似flash的概念）做事情。
///所有的道具使用效果、技能效果都可以抽象为一个timeline，由timeline来“指导”后续的事件发生。
///</summary>
public class TimelineObj
{
    ///<summary>
    ///Timeline的基础信息
    ///</summary>
    public TimelineModel model;


    ///<summary>
    ///Timeline的焦点对象也就是创建timeline的负责人，比如技能产生的timeline，就是技能的施法者
    ///</summary>
    public ChaState caster;

    public ChaState defender; //被攻击者，如果这个timeline有伤害的话，必须赋值这个对象

    ///<summary>
    ///倍速，1=100%，0.1=10%是最小值
    ///</summary>
    public double timeScale
    {
        get
        {
            if (caster != null)
            {
                ChaState cs = caster;
                if (cs != null)
                {
                    return cs.hasteTimeScale();
                }
            }

            return _timeScale;
        }
        set { _timeScale = Math.Max(0.100, value); }
    }

    private double _timeScale = 1.00f;

    ///<summary>
    ///Timeline的创建参数，如果是一个技能，这就是一个skillObj
    ///</summary>
    public SkillObj param;

    ///<summary>
    ///Timeline已经运行了多少秒了
    ///</summary>
    public double timeElapsed = 0;


    ///<summary>
    ///一些重要的逻辑参数，是根据游戏机制在程序层提供的，这里目前需要的是
    ///[faceDegree] 发生时如果有caster，则caster企图面向的角度（主动）。
    ///[moveDegree] 发生时如果有caster，则caster企图移动向的角度（主动）。
    ///</summary>
    public Dictionary<string, object> values;

    /// <summary>
    /// 当前技能释放时  该时间线是第几个
    /// </summary>
    public int index;

    public TimelineObj(TimelineModel model, ChaState caster, ChaState defender, SkillObj param,int index)
    {
        this.model = model;
        this.caster = caster;
        this.defender = defender;
        this.values = new Dictionary<string, object>();
        this._timeScale = 1.00f;
        this.index = index;
        if (caster != null)
        {
            ChaState cs = caster;
            //if (cs)
            //{
            //    this.values.Add("faceDegree", cs.faceDegree);
            //    this.values.Add("moveDegree", cs.moveDegree);
            //}
            if (cs.property.pkg[GAttributeType.Haste] > 0)
            {
                this._timeScale = _timeScale *
                                  ((1 - cs.property.pkg[GAttributeType.Haste] /
                                      (1 + cs.property.pkg[GAttributeType.Haste])) + 1);
            }
        }

        this.param = param;
    }

    ///<summary>
    ///尝试从values获得某个值
    ///<param name="key">这个值的key{faceDegree, moveDegree}</param>
    ///<return>取出对应的值，如果不存在就是null</return>
    ///</summary>
    public object GetValue(string key)
    {
        if (values.ContainsKey(key) == false) return null;
        return values[key];
    }
}

///<summary>
///策划预先填表制作的，就是这个东西，同样她也是被clone到obj当中去的
///</summary>
public struct TimelineModel
{
    public string id;

    ///<summary>
    ///Timeline运行多久之后发生，单位：秒
    ///</summary>
    public TimelineNode[] nodes;

    ///<summary>
    ///Timeline一共多长时间（到时间了就丢掉了），单位秒
    ///</summary>
    public float duration;

    ///<summary>
    ///如果有caster，并且caster处于蓄力状态，则可能会经历跳转点
    ///</summary>
    public TimelineGoTo chargeGoBack;

    /// <summary>
    /// 弹道时间
    /// </summary>
    public float bulletTime;

    public TimelineModel(string id, TimelineNode[] nodes, float duration, TimelineGoTo chargeGoBack)
    {
        this.id = id;
        this.nodes = nodes;
        this.duration = duration;
        this.chargeGoBack = chargeGoBack;
        this.bulletTime = 0;
    }

    public void ChangeData(float val)
    {
        for (int i = 0; i < nodes.Length; ++i)
        {
            nodes[i].ChangeData(val);
        }
    }
}

///<summary>
///Timeline每一个节点上要发生的事情
///</summary>
public struct TimelineNode
{
    ///<summary>
    ///Timeline运行多久之后发生，单位：秒
    ///</summary>
    public float timeElapsed;

    ///<summary>
    ///要执行的脚本函数
    ///</summary>
    public TimelineEvent doEvent;

    ///<summary>
    ///要执行的函数的参数
    ///</summary>
    public object[] eveParams { get; }

    public TimelineNode(float time, string doEve,int id, params object[] eveArgs)
    {
        this.timeElapsed = time;
        this.doEvent = !string.IsNullOrEmpty(doEve) ? DesignerScripts.TimelineScripts.functions[doEve] : null;
        this.eveParams = eveArgs;
    }

    //动态改变技能数据,修改技能的buff用到
    public void ChangeData(float val)
    {
        if (doEvent == DesignerScripts.TimelineScripts.functions["CreateDamage"] && eveParams.Length > 1)
        {
            for (int i = 0; i < eveParams.Length; i += 2)
            {
                float endVal = float.Parse(eveParams[i + 1].ToString()) + val;
                eveParams[i + 1] = endVal.ToString();
            }
        }
    }
}

///<summary>
///Timeline的一个跳转点信息
///</summary>
public struct TimelineGoTo
{
    ///<summary>
    ///自身处于时间点
    ///</summary>
    public float atDuration;

    ///<summary>
    ///跳转到时间点
    ///</summary>
    public float gotoDuration;

    public TimelineGoTo(float atDuration, float gotoDuration)
    {
        this.atDuration = atDuration;
        this.gotoDuration = gotoDuration;
    }

    public static TimelineGoTo Null = new TimelineGoTo(float.MaxValue, float.MaxValue);
}

public delegate void TimelineEvent(TimelineObj timeline,int id, params object[] args);