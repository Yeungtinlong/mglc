using System;
using ShineEngine;
using UnityEngine;

public class WindowUIManager : MonoBehaviour
{
    public SList<TrainWindownUI> windowObjList = new SList<TrainWindownUI>();
    
    private void Start()
    {
        BattleUIManager.instance.windowUIManager = this;
        
        var windowArr = GetComponentsInChildren<TrainWindownUI>();
        for (int i = 0; i < windowArr.Length; i++)
        {
            var windowComp = windowArr[i];
            windowObjList.Add(windowComp);
        }
        
        playWindowOpenAni();
    }

    public void playWindowOpenAni()
    {
        var entryIdList = DYBattleData.shareData().entryIdList;
        if (entryIdList == null)
        {
            return;
        }

        foreach (var windowComp in windowObjList)
        {
            if (entryIdList.contains(windowComp.entryId))
            {
                windowComp.playOpenAni();    
            }
        }
    }
    
    public void playWindowCloseAni(Action cb = null)
    {
        var entryIdList = DYBattleData.shareData().entryIdList;
        if (entryIdList == null)
        {
            return;
        }

        var move = false;
        foreach (var windowComp in windowObjList)
        {
            if (entryIdList.contains(windowComp.entryId))
            {
                windowComp.playCloseAni(() =>
                {
                    if (!move)
                    {
                        move = true;
                        cb?.Invoke();
                    }
                });    
            }
        }
    }
}