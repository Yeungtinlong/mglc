using System;
using OfficeOpenXml.FormulaParsing.Excel.Functions.Text;
using ShineEngine;
using UnityEngine;

public partial class TrainUIManager
{
    // 窗户
    public SList<TrainWindownUI> windowObjList = new SList<TrainWindownUI>();

    // 窗户父节点
    public GameObject windowParentObj;
    
    /// <summary>
    /// 窗户
    /// </summary>
    private void windowStart()
    {
        windowParentObj = transform.Find("gCarriage/gWindow").gameObject;
        var windowArr = windowParentObj.GetComponentsInChildren<TrainWindownUI>();
        for (int i = 0; i < windowArr.Length; i++)
        {
            var windowComp = windowArr[i];
            windowObjList.Add(windowComp);
        }
        
        playWindowOpenAni();
    }
    
    /// <summary>
    /// 窗户打开
    /// </summary>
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
    
    /// <summary>
    /// 窗户关闭
    /// </summary>
    /// <param name="cb"></param>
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