using UnityEngine;
using Random = UnityEngine.Random;

public class MapPathPos : MonoBehaviour
{
    // 起始位置
    public GameObject[] startPosObj;

    /// <summary>
    // /// 获取起始位置点
    // /// </summary>
    // /// <param name="startIndex"></param>
    // /// <returns></returns>
    public PathPosParam getStartPosParam(int startIndex)
    {
        var startObj =  startPosObj[startIndex];
        return new PathPosParam()
        {
            posObj = startObj,
            pos = getRandomPos(startObj),
        };
    }

    /// <summary>
    /// 获取下一个位置点
    /// </summary>
    /// <param name="param"></param>
    /// <returns></returns>
    public PathPosParam getNextPosParam(PathPosParam param)
    {
        return getNextPosParam(param.posObj);
    }
    
    /// <summary>
    /// 获取下一个位置点
    /// </summary>
    /// <param name="posObj"></param>
    /// <returns></returns>
    public PathPosParam getNextPosParam(GameObject posObj)
    {
        var nextPosObj = posObj.GetComponent<PathPos>().nextPosObj;
        return new PathPosParam()
        {
            posObj = nextPosObj,
            pos = getRandomPos(nextPosObj),
        };
    }
    
    /// <summary>
    /// 获取随机位置
    /// </summary>
    /// <param name="posObj"></param>
    /// <returns></returns>
    public Vector2 getRandomPos(GameObject posObj)
    {
        var bounds = posObj.GetComponent<SpriteRenderer>().bounds;
        float randomX = Random.Range(bounds.min.x, bounds.max.x);
        float randomY = Random.Range(bounds.min.y, bounds.max.y);
        return new Vector2(randomX, randomY);
    }
}

public class PathPosParam
{
    // 位置点
    public GameObject posObj;
    
    // 具体位置
    public Vector2 pos;
}
