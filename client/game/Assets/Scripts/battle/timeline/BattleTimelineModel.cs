public class BattleTimelineModel
{
    public string id;
    
    // Timeline运行多久之后发生，单位：秒
    public TimelineNode[] nodes;
    
    // Timeline一共多长时间（到时间了就丢掉了），单位秒
    public float duration;

    public BattleTimelineModel(string id, TimelineNode[] nodes, float duration)
    {
        this.id = id;
        this.nodes = nodes;
        this.duration = duration;
    }
}