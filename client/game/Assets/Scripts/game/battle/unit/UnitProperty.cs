public class UnitProperty
{
    // 移动速度
    public float moveSpeed;

    // 角色Id
    public int id;

    public int npcType;
    
    // 角色属性
    public AttributePackage pkg;
    
    // 单位资源
    public UnitResource resourece;

    // 血量
    public int hp => resourece.hp;
}