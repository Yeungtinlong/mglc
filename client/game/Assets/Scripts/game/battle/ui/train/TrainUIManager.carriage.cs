using DG.Tweening;
using UnityEngine;

public partial class TrainUIManager
{
    // 车厢
    public GameObject carriageObj;
    
    /// <summary>
    /// 车厢
    /// </summary>
    private void carriageStart()
    {
        if (carriageObj != null)
        {
            return;
        }
        
        carriageObj = transform.Find("gCarriage").gameObject;
    }

    /// <summary>
    /// 设置主车厢位置
    /// </summary>
    public void setMainCarriagePos()
    {
        if (carriageObj != null)
        {
            var transform = carriageObj.transform;
            transform.position = new Vector2(transform.position.x, ConstantUtils.mainCarriagePosY);
        }
    }

    /// <summary>
    /// 设置战斗车厢位置
    /// </summary>
    public void setBattleCarriagePos()
    {
        if (carriageObj != null)
        {
            var transform = carriageObj.transform;
            transform.DOMoveY(ConstantUtils.battleCarriagePosY, ConstantUtils.mainTrainMoveTime)
                .SetEase(Ease.Linear);
        }
    }
}