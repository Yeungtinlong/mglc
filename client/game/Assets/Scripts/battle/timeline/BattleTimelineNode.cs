public class BattleTimelineNode
{
    // Timeline运行多久之后发生，单位：秒
    public float timeElapsed;
    
    // 要执行的脚本函数
    public BattleTimelineEvent doEvent;
    
    // 要执行的函数的参数
    public object[] eveParams { get; }

    public BattleTimelineNode(float time, string doEve,int id, params object[] eveArgs)
    {
        timeElapsed = time;
        doEvent = !string.IsNullOrEmpty(doEve) ? BattleTimelineScripts.functions[doEve] : null;
        eveParams = eveArgs;
    }
}

public delegate void BattleTimelineEvent(TimelineObj timeline,int id, params object[] args);