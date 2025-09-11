using ShineEngine;
using UnityEngine;

public partial class BaseUnit
{
    /// <summary>
    /// 改变血量
    /// </summary>
    /// <param name="val"></param>
    public void changeHp(int val)
    {
        if (isDie) return;
        
        unitProperty.resourece.AddHp(val);
        if (unitProperty.hp <= 0)
        {
            isDie = true;
        }
    } 
}