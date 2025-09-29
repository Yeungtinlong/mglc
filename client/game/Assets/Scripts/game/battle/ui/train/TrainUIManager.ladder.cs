using System;
using OfficeOpenXml.FormulaParsing.Excel.Functions.Text;
using ShineEngine;
using UnityEngine;

public partial class TrainUIManager
{
    // 梯子
    public SList<LadderUI> ladderObjList = new SList<LadderUI>();

    // 梯子父节点
    public GameObject ladderParentObj;
    
    /// <summary>
    /// 窗户
    /// </summary>
    private void ladderStart()
    {
        windowParentObj = transform.Find("gCarriage/gLadder").gameObject;
        var ladderArr = windowParentObj.GetComponentsInChildren<LadderUI>();
        for (int i = 0; i < ladderArr.Length; i++)
        {
            var ladderComp = ladderArr[i];
            ladderObjList.Add(ladderComp);
        }
        
        playLadderOpenAni();
    }
    
    /// <summary>
    /// 梯子打开
    /// </summary>
    public void playLadderOpenAni()
    {
        var entryIdList = DYBattleData.shareData().entryIdList;
        if (entryIdList == null)
        {
            return;
        }

        foreach (var ladderComp in ladderObjList)
        {
            if (entryIdList.contains(ladderComp.entryId))
            {
                ladderComp.playOpenAni();    
            }
        }
    }
    
    /// <summary>
    /// 梯子关闭
    /// </summary>
    /// <param name="cb"></param>
    public void playLadderCompCloseAni(Action cb = null)
    {
        var entryIdList = DYBattleData.shareData().entryIdList;
        if (entryIdList == null)
        {
            return;
        }

        var move = false;
        foreach (var ladderComp in ladderObjList)
        {
            if (entryIdList.contains(ladderComp.entryId))
            {
                ladderComp.playCloseAni();    
            }
        }
    }
}