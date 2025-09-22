using UnityEngine;

public class HeroUI : MonoBehaviour
{
    // 英雄Id
    [HideInInspector]
    public int heroId;
    
    // 所在位置
    [HideInInspector]
    public int pos;

    // 发射点
    public GameObject firePos;
}