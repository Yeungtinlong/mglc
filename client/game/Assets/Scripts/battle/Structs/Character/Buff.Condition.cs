using System;
using ShineEngine;



///<summary>
///游戏中运行的、角色身上存在的buff
///</summary>
public partial class BuffObj
{

    //buff生效次数
    public void activateOneTime()
    {
        if(activateCount == -1)
        {
            return;
        }

        if (activateCount > 0)
        {
            activateCount--;
        }

        if (activateCount == 0)
        {
            duration = 0;
        }
    }
    
    //回调点条件，如果为真，执行回调点逻辑
    public bool conditionResult(DamageInfo damg = null,SkillObj skill = null)
    {
        return true;
    }
}

