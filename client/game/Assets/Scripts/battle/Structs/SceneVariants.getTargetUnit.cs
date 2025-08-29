using System.Collections;
using System.Collections.Generic;
using DesingerTables;
using ShineEngine;


public partial class SceneVariants : IManager
{
    public ChaState getDistanceNearestTarget(ChaState unit)
    {
        int npcType = unit.property.npcType;
        
        if (npcType == NPCType.hero)
        {
            return monsterManager.getDistanceNearestTarget(unit);
        }
        else
        {
            return heroManager.getDistanceNearestTarget(unit);
        }
    }
}