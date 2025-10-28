public class UnitProperty
{
    // 移动速度
    public float moveSpeed;
    
    // 站台移动速度
    public float stationMoveSpeed;

    // 角色Id
    public int id;

    public int npcType;

    // 角色属性
    public AttributePackage pkg;

    // 单位资源
    public UnitResource resourece;

    // npcId (npcType * 10000 + unitId)
    public int npcId;

    // 源npcId
    public int sourceNpcId;
    
    // 血量
    public int hp => resourece.hp;
    
    // 伤害npcId
    public int damageNpcId => sourceNpcId == 0 ? npcId : sourceNpcId;
}