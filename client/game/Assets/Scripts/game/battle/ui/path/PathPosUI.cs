using UnityEngine;
using UnityEngine.Serialization;

public class PathPosUI : MonoBehaviour
{
    // 单位方向
    [Tooltip("单位方向")]
    [SerializeField]
    public PathPosDir dir;
    
    // 下一个路径点位置
    [Tooltip("下一个路径点位置")]
    public GameObject nextPosObj;

    // 是否入口点
    [Tooltip("是否入口点")]
    public bool isEntryPos = false;
    
    // 第几条路径
    [Tooltip("路径")]
    [SerializeField] private int pathNum = 1;

    [FormerlySerializedAs("canBeAtk")] [Tooltip("是否已进入列车")]
    public bool isEntryTrain = true;
    
    // 是否第一个路径点(入口点的下一个点)
    [HideInInspector]
    public bool isFirstPos = false;
    
    // 路径点索引
    [HideInInspector]
    public int posIndex;
    
    private void Awake()
    {
        GetComponent<SpriteRenderer>().enabled = false;
        isFirstPos = false;
    }

    public int getPathNum()
    {
        return pathNum;
    }
}
