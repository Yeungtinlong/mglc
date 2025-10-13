using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public class MapPathPosUI : MonoBehaviour
{
    /// <summary>
    /// 初始化路径点数据
    /// </summary>
    public void initPathData()
    {
        var param = new Scene2BattleParam()
        {
            type = Scene2BattleType.pathPos,
        };
        
        // 路径列表
        var pathList = getPathList();
        param.pathList = pathList;
        
        // 设置怪物行走路径点
        BattleManager.instance.scene2BattleAction?.Invoke(param);
    }
    
    /// <summary>
    /// 获取路径
    /// </summary>
    /// <returns></returns>
    public List<List<PathPos>> getPathList()
    {
        // 所有路径点
        var allPathPosList = GetComponentsInChildren<PathPosUI>();
        
        // 入口点
        var entryList = new SList<GameObject>();
        for (int i = 0; i < allPathPosList.Length; i++)
        {
            if (allPathPosList[i].isEntryPos)
            {
                entryList.add(allPathPosList[i].gameObject);
            }
        }
        
        // 按路径排序
        entryList.sort((a, b) =>
        {
            var aPosComp = a.GetComponent<PathPosUI>();
            var bPosComp = b.GetComponent<PathPosUI>();
            return aPosComp.getPathNum() - bPosComp.getPathNum();
        });
        
        // 路径上的第一个点
        var firstList = new SList<GameObject>();
        for (int i = 0; i < entryList.Count; i++)
        {
            var nextPosObj = entryList[i].GetComponent<PathPosUI>().nextPosObj;
            if (nextPosObj != null)
            {
                firstList.add(nextPosObj);
            }
            else
            {
                Ctrl.errorLog("地图入口{0}未配置下一个路径点", i+1);
                return null;
            }
        }
        
        // 怪物的行走路径(多个出生点)
        List<List<PathPos>> pathList = new List<List<PathPos>>();
        for (int i = 0; i < entryList.Count; i++)
        {
            var tmpPathList = new List<PathPos>();
            var objList = new List<GameObject>();
            var tmpPathPosObj = entryList[i];
            var flag = true;
            var index = 0;
            while (flag)
            {
                var tmpPathPos = new PathPos()
                {
                    pos = tmpPathPosObj.transform.position,
                    bounds = tmpPathPosObj.GetComponent<SpriteRenderer>().bounds,
                    posIndex = index,
                    nextIndex = -1,
                };
                tmpPathList.Add(tmpPathPos);
                objList.Add(tmpPathPosObj);
                
                var pathPosComp = tmpPathPosObj.GetComponent<PathPosUI>();
                pathPosComp.posIndex = index;
                tmpPathPos.dir = pathPosComp.dir;
                tmpPathPos.isEntryPos = pathPosComp.isEntryPos;
                tmpPathPos.isEntryTrain = pathPosComp.isEntryTrain;
                var nextPathPosObj = pathPosComp.nextPosObj;
                if (nextPathPosObj == null)
                {
                    flag = false;
                }
                else
                {
                    var nextPathPosComp = nextPathPosObj.GetComponent<PathPosUI>();
                    // 
                    if (index > 1 && firstList[i] == nextPathPosObj)
                    {
                        tmpPathPos.nextIndex = nextPathPosComp.posIndex;
                        flag = false;
                    }
                    else
                    {
                        tmpPathPos.nextIndex = index + 1;
                        index += 1;
                    }
                }
                tmpPathPosObj = nextPathPosObj;
            }
            
            pathList.Add(tmpPathList);
        }

        return pathList;
    }
}
