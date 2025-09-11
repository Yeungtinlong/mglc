using System;
using UnityEngine;

public class PathPos : MonoBehaviour
{
    // 下一个路径点位置
    [Tooltip("下一个路径点位置")]
    public GameObject nextPosObj;

    private void Awake()
    {
        GetComponent<SpriteRenderer>().enabled = false;
    }
}
