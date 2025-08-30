///<summary>
///角色的数值属性部分，比如最大hp、攻击力等等都在这里
///这个建一个结构是因为并非只有角色有这些属性，包括装备、buff、aoe、damageInfo等都会用上
///</summary>
public class ChaProperty{
    // 移动速度
    public float moveSpeed;

    public int id;

    public int npcType;

    // 配置类型
    public int configType;
    
    // 角色属性
    public AttributePackage pkg;
    
    // 属性资源
    public ChaResource resourece;
    
    /// <summary>
    /// 修改生命值
    /// </summary>
    /// <param name="val"></param>
    public void changeHp(double val)
    {
        resourece.AddHp(val);
    }
}

///<summary>
///角色的资源类属性，比如hp等都属于这个
///</summary>
public class ChaResource{
    // 当前生命
    public double hp;

    // 最大生命
    public double maxHp;
    
    public ChaResource(double hp){
        this.hp = hp;
        maxHp = hp;
    }

    /// <summary>
    /// 生命值
    /// </summary>
    /// <param name="val"></param>
    public void AddHp(double val)
    {
        hp += val;
        
        if(hp > maxHp)
        {
            hp = maxHp;
        }
        else if (hp < 0)
        {
            hp = 0;
        }
    }
}