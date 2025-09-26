using UnityEngine;

public class StationUI : MonoBehaviour
{
    // 移动时间
    public float moveTime = 3F;

    // 当前移动时间
    public float curTime;
    
    // 初始位置
    [HideInInspector]
    public Vector2 initPos;
        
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
        if (curTime <= 0)
        {
            return;
        }

        float deltaTime = Time.deltaTime;
        curTime -= Time.deltaTime;
        Vector3 moveVector = Vector3.down * GConstant.DrivingSpeed * deltaTime;
        transform.position += moveVector;
    }

    /// <summary>
    /// 站台移动
    /// </summary>
    public void stationMove()
    {
        curTime = moveTime;
    }
    
    /// <summary>
    /// 重置位置
    /// </summary>
    public void stationPosReset()
    {
        transform.position = initPos;
    }
}