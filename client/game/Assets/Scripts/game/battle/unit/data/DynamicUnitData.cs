public class DynamicUnitData
{
    // 角色控制状态
    public UnitControlState controlState = new UnitControlState();
    
    // 角色是否已经死了
    public bool dead = false;
    
    // 攻击射程
    private float _atkRange;

    // 攻击射程的平方
    public float sqrAtkRange;
    
    public float atkRange
    {
        get
        {
            return _atkRange;
        }
        set
        {
            _atkRange = value;
            sqrAtkRange = value * value;
        }
    }
}