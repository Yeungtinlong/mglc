public class UnitResource
{
    // 当前生命
    public int hp;

    // 最大生命
    public int maxHp;
    
    public UnitResource(int hp){
        this.hp = hp;
        maxHp = hp;
    }

    /// <summary>
    /// 生命值
    /// </summary>
    /// <param name="val"></param>
    public void AddHp(int val)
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