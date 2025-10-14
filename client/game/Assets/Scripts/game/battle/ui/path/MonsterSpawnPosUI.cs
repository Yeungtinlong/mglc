using System;
using UnityEngine;

/// <summary>
/// 怪物生成
/// </summary>
public class MonsterSpawnPosUI : MonoBehaviour
{
    // 单位方向
    [Tooltip("单位方向")]
    [SerializeField]
    public PathPosDir dir;

    // 是否预生成怪物
    [Tooltip("单位方向")]
    public bool isPreMonsterSpawn;
    
    // 第几条路径
    [Tooltip("路径")]
    public int pathNum = 1;

    // 初始位置
    [HideInInspector]
    public Vector2 initPos;

    private void Awake()
    {
        initPos = transform.position;
        
        GetComponent<SpriteRenderer>().enabled = false;
    }
}