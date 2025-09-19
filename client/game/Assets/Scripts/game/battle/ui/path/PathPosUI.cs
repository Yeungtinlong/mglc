using System;
using UnityEngine;

public class PathPosUI : MonoBehaviour
{
    // 单位方向
    [Tooltip("单位方向")]
    [SerializeField]
    public PathPosDir dir;
    
    // 下一个路径点位置
    [Tooltip("下一个路径点位置")]
    public GameObject nextPosObj;

    // 是否最后一个路径点
    [Tooltip("是否最后一个路径点")]
    public bool isLastPos = false;
    
    private void Awake()
    {
        GetComponent<SpriteRenderer>().enabled = false;
    }
}
