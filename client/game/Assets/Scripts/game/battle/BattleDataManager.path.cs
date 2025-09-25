using System.Collections.Generic;
using UnityEngine;

/// <summary>
/// 战斗数据
/// </summary>
public partial class BattleDataManager
{
    // 路径点数据
    public List<List<PathPos>> pathList = new ();
    
    /// <summary>
    /// 获取起始位置点
    /// </summary>
    /// <param name="startIndex"></param>
    /// <returns></returns>
    public PathPosParam getStartPosParam(int startIndex)
    {
        var pathPos = pathList[startIndex][0];
        return new PathPosParam()
        {
            startIndex = startIndex,
            posIndex = 0,
            nextIndex = pathPos.nextIndex,
            pos = getRandomPos(pathPos.bounds),
            dir = pathPos.dir,
            canBeAtk = pathPos.canBeAtk,
        };
    }

    /// <summary>
    /// 获取下一个位置点
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public PathPosParam getNextPosParam(PathPosParam param)
    {
        if (param.nextIndex == -1) return null;
        
        var pathPos = pathList[param.startIndex][param.nextIndex];
        return new PathPosParam()
        {
            startIndex = param.startIndex,
            posIndex = pathPos.posIndex,
            nextIndex = pathPos.nextIndex,
            pos = getRandomPos(pathPos.bounds),
            dir = pathPos.dir,
            canBeAtk = pathPos.canBeAtk,
        };
    }
    
    /// <summary>
    /// 获取随机位置
    /// </summary>
    /// <param name="posObj"></param>
    /// <returns></returns>
    public Vector2 getRandomPos(Bounds bounds)
    {
        float randomX = Random.Range(bounds.min.x, bounds.max.x);
        float randomY = Random.Range(bounds.min.y, bounds.max.y);
        
        return new Vector2(randomX, randomY);
    }
}