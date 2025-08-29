
using System;
using ShineEngine;
using UnityEngine;

public partial class ItemIdlePlaceNavLogic : ItemLogic
{
    // 左
    public Vector2 leftPos;
    // 中间
    public Vector2 midPos;
    // 右
    public Vector2 rightPos;
    
    public Vector2 leftMovePos;
    public Vector2 rightMovePos;

    // 移动距离
    public float moveDis = 202;
    
    // 移动完成计数
    public int count = 0;
    
    // 是否可移动标识
    public bool move = false;

    // 移动完成回调
    public Action moveOverFunc;
    
    /// <summary>
    /// 初始按钮位置
    /// </summary>
    public void initBtnPos()
    {
        leftPos = new Vector2(model.place1Btn.x, model.place1Btn.y);
        midPos = new Vector2(model.place2Btn.x, model.place2Btn.y);
        rightPos = new Vector2(model.place3Btn.x, model.place3Btn.y);
        
        leftMovePos = new Vector2(model.place1Btn.x - moveDis, model.place1Btn.y);
        rightMovePos = new Vector2(model.place3Btn.x + moveDis, model.place3Btn.y);
    }

    public void moveUpdate()
    {
        if (!move) return;

        if (count >= 4)
        {
            move = false;
            moveOverFunc ?.Invoke();
        }
    }
    
    /// <summary>
    /// 开始移动
    /// </summary>
    /// <param name="moveOverFunc"></param>
    /// <param name="moveRight"></param>
    public void startMove(Action moveOverFunc, bool moveRight)
    {
        this.moveOverFunc = moveOverFunc;
        move = true;
        count = 0;

        var tmpMoveBtn = getTmpMoveBtn();
        if (moveRight)
        {
            tmpMoveBtn.xy = leftMovePos;
        }
        else
        {
            tmpMoveBtn.xy = rightMovePos;
        }
        
        movePlaceBtn(getLeftBtn(), moveRight);
        movePlaceBtn(getMidBtn(), moveRight);
        movePlaceBtn(getRightBtn(), moveRight);
        movePlaceBtn(getTmpMoveBtn(), moveRight);
    }

    /// <summary>
    /// 移动
    /// </summary>
    /// <param name="btn"></param>
    /// <param name="moveRight"></param>
    public void movePlaceBtn(ItemIdlePlaceBtn btn, bool moveRight)
    {
        Tween.normal.create(btn.x, btn.x + moveDis * (moveRight ? 1 : -1), 500, (x) =>
        {
            btn.x = x;
        }, () =>
        {
            count += 1;
        });
    }

    /// <summary>
    /// 是否移动中
    /// </summary>
    /// <returns></returns>
    public bool isMoving()
    {
        return move;
    }

    /// <summary>
    /// 设置左按钮坐标
    /// </summary>
    /// <param name="btn"></param>
    public void setLeftBtnPos(ItemIdlePlaceBtn btn)
    {
        btn.xy = leftPos;
    }
    
    /// <summary>
    /// 设置右按钮坐标
    /// </summary>
    /// <param name="btn"></param>
    public void setRightBtnPos(ItemIdlePlaceBtn btn)
    {
        btn.xy = rightPos;
    }
}