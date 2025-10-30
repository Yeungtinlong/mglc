public class UnitDamageData
{
    // 基础伤害
    public int baseAtkVal;

    // 总伤害
    public int atkVal;
    
    // 伤害加成
    public float addAtkVal;

    /// <summary>
    /// 更新加成属性
    /// </summary>
    public float updateAddAtkVal
    {
        get => addAtkVal;
        set
        {
            addAtkVal += value;
            if (addAtkVal < 0)
            {
                addAtkVal = 0;
            }
            atkVal = (int)(baseAtkVal * (1 + addAtkVal));
        }
    }
}