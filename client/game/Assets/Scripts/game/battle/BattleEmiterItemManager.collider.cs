using UnityEngine;

public partial class BattleEmiterItemManager
{
    /// <summary>
    /// 子弹是否发生碰撞
    /// </summary>
    /// <param name="itemData">子弹</param>
    /// <param name="targetUnit">目标单位</param>
    /// <returns></returns>
    public bool isCollider(EmitItemData itemData, BaseUnit targetUnit)
    {
        var itemShapeData = itemData.shapeData;
        if (itemShapeData == null)
        {
            itemShapeData = ObjShapeData.defaultShapeData;
            itemData.shapeData = itemShapeData;
        }
        
        var targetShapeData = targetUnit.shapeData;
        if (targetShapeData == null)
        {
            targetShapeData = ObjShapeData.defaultShapeData;
            targetUnit.shapeData = targetShapeData;
        }

        // 判断圆圆是否相交
        if (itemShapeData.isCircle() && targetShapeData.isCircle())
        {
        }
        else if (itemShapeData.isCircle() && targetShapeData.isRect()) // 判断圆方是否相交
        {
            return isCircleRectCollider(itemData, targetUnit);
        }
        else if (itemShapeData.isRect() && targetShapeData.isRect()) // 判断方形是否相交
        { 
        }
        return false;
    }

    /// <summary>
    /// 圆和方形是否相交
    /// </summary>
    /// <param name="itemData"></param>
    /// <param name="targetUnit"></param>
    /// <returns></returns>
    public bool isCircleRectCollider(EmitItemData itemData, BaseUnit targetUnit)
    {
        // 子弹位置(这个是圆形)
        var itemPos = itemData.itemPos;
            
        // 目标位置(这个是方形)
        var targetPos = targetUnit.posVec;
            
        // 获取矩形的边界信息
        var rectHalfWidth = targetUnit.shapeData.size.x / 2;
        var rectHalfHeight = targetUnit.shapeData.size.y / 2;
    
        // 计算矩形的边界
        var rectLeft = targetPos.x - rectHalfWidth;
        var rectRight = targetPos.x + rectHalfWidth;
        var rectBottom = targetPos.y - rectHalfHeight;
        var rectTop = targetPos.y + rectHalfHeight;
    
        // 计算圆心到矩形最近点的距离
        var closestX = Mathf.Clamp(itemPos.x, rectLeft, rectRight);
        var closestY = Mathf.Clamp(itemPos.y, rectBottom, rectTop);
    
        // 计算圆心到最近点的距离向量
        var distanceX = itemPos.x - closestX;
        var distanceY = itemPos.y - closestY;
    
        // 计算距离的平方
        var distanceSquared = distanceX * distanceX + distanceY * distanceY;
    
        // 判断是否相交：距离小于等于圆的半径
        var radius = itemData.shapeData.radius;
        return distanceSquared <= radius * radius;
    }
}