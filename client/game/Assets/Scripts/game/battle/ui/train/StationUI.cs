using DG.Tweening;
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

    // 顶部位置
    [HideInInspector]
    public float topPosY;

    // 火车是否离站
    public bool isTrainLeave;

    // 火车是否进站
    public bool isTrainEnter;

    // 站台高度
    public float stationHeight;
    private void Awake()
    {
        initPos = transform.position;
        stationHeight = transform.GetComponent<SpriteRenderer>().bounds.size.y;
    }

    private void Start()
    {
        BattleUIManager.instance.trainUIManager.stationUI = this;
    }

    private void Update()
    {
        if (isTrainLeave)
        {
            leaveUpdate();
        }

        if (isTrainEnter)
        {
            enterUpdate();
        }
    }

    public void leaveUpdate()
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
    /// 火车进站
    /// </summary>
    public void enterUpdate()
    {
        float deltaTime = Time.deltaTime;
        Vector3 moveVector = Vector3.down * GConstant.DrivingSpeed * deltaTime;
        transform.position += moveVector;
        if (transform.position.y <= initPos.y)
        {
            transform.position = new Vector2(initPos.x, initPos.y);
            isTrainEnter = false;
            isTrainLeave = false;
            curTime = 0;
            
            DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
            {
                type = UI2SceneType.trainStopOver,
            });
            
            BattleUIManager.instance.trainStop();
        }
    }
    
    /// <summary>
    /// 站台移动
    /// </summary>
    public void stationMove()
    {
        isTrainLeave = true;
        isTrainEnter = false;
        curTime = moveTime;
    }
    
    /// <summary>
    /// 重置位置
    /// </summary>
    public void stationPosReset()
    {
        transform.position = initPos;
    }

    /// <summary>
    /// 移动站台到顶部
    /// </summary>
    public void setStationToTop()
    {
        topPosY = Camera.main.ScreenToWorldPoint(new Vector3(0, Screen.height, 0)).y + stationHeight / 2 + 1.5F;
        transform.position = new Vector2(initPos.x, topPosY);
    }
    
    /// <summary>
    /// 火车进站了(站台开始移动)
    /// </summary>
    public void trainEnterStation()
    {
        isTrainLeave = false;
        isTrainEnter = true;
        curTime = moveTime;
    }
}