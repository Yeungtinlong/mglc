using System;
using DG.Tweening;
using UnityEngine;

public class LadderUI : MonoBehaviour
{
    [Tooltip("入口Id")]
    public int entryId;

    // x坐标
    private float _initPosX;

    private float _offsetX = 0.74F;
    private void Awake()
    {
        _initPosX = transform.position.x;
    }

    /// <summary>
    /// 梯子打开
    /// </summary>
    public void playOpenAni()
    {
        transform.DOMoveX(_initPosX - _offsetX, 1f);
    }
    
    /// <summary>
    /// 梯子关闭
    /// </summary>
    public void playCloseAni()
    {
        transform.DOMoveX(_initPosX, 1f);
    }
}