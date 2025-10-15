using UnityEngine;

public class StationUI : MonoBehaviour
{
    // 初始位置
    [HideInInspector]
    public Vector2 initPos;

    // 顶部位置
    [HideInInspector]
    public float topPosY;
    
    private void Awake()
    {
        initPos = transform.position;
    }

    private void Start()
    {
        BattleUIManager.instance.trainUIManager.stationUI = this;
    }

    private void Update()
    {
        transform.position = new Vector2(transform.position.x, DYBattleData.shareData().stationPosY);
    }
}