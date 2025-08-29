/// <summary>
/// 角色状态数据
/// </summary>
public class DynamicDataChaState
{
    ///<summary>
    ///角色最终的可操作性状态
    ///</summary>
    public ChaControlState controlState = new ChaControlState();
    
    /// <summary>
    /// 无敌时间
    /// </summary>
    public float _immuneTime = 0.00f;
    
    ///<summary>
    ///角色是否处于一种蓄力的状态
    ///</summary>
    public bool charging = false;
    
    ///<summary>
    ///角色是否已经死了，这不由我这个系统判断，其他系统应该告诉我
    ///</summary>
    public bool dead = false;
    
    ///<summary>
    ///角色所处阵营，阵营不同就会对打
    ///</summary>
    public int side = 0;
    
    /// <summary>
    /// 是否战斗中
    /// </summary>
    public bool isBattleing = false;

    /// <summary>
    /// 属性包
    /// </summary>
    public ChaProperty _prop;
    
    /// <summary>
    /// buff目标数据
    /// </summary>
    public DynamicDataTargetData buffTargetData = new DynamicDataTargetData();
    
    /// <summary>
    /// 释放技能动作索引（技能动作可以配置多个，轮流播放）
    /// </summary>
    public int casterPlayAnimIndex = 0;

    /// <summary>
    /// 主角技能是否自动释放
    /// </summary>
    public bool autoCast = false;
}