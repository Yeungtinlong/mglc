using System.Collections.Generic;
using ShineEngine;
using UnityEngine;

public class MapPathPosUI : MonoBehaviour
{
    // 起始位置
    public GameObject[] startPosObj;
    
    private void Start()
    {
        if (startPosObj == null || startPosObj.Length == 0)
        {
            Ctrl.errorLog("该场景未设置地图路径");
            return;
        }
        
        // 怪物的行走路径(多个出生点)
        List<List<PathPos>> pathList = new List<List<PathPos>>();
        foreach (var startObj in startPosObj)
        {
            var tmpPathList = new List<PathPos>();
            var objList = new List<GameObject>();
            var tmpPathPosObj = startObj;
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
                tmpPathPos.dir = pathPosComp.dir;
                tmpPathPosObj = pathPosComp.nextPosObj;
                if (tmpPathPosObj == null)
                {
                    flag = false;
                }
                else if (pathPosComp.isLastPos)
                {
                    tmpPathPos.nextIndex = objList.IndexOf(tmpPathPosObj);
                    flag = false;
                }
                else
                {
                    tmpPathPos.nextIndex = index + 1;
                    index += 1;
                }
            }
            
            pathList.Add(tmpPathList);
        }
        
        // 设置怪物行走路径点
        BattleManager.instance.scene2BattleAction?.Invoke(new Scene2BattleParam()
        {
            type = Scene2BattleType.pathPos,
            pathList = pathList,
        });
    }
}
