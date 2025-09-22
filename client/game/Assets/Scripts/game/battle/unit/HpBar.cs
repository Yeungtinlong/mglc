using System;
using UnityEngine;
using UnityEngine.UI;

public class HpBar : MonoBehaviour
{
    // 单位唯一标识(血条属于哪个单位的)
    [HideInInspector]
    public int unitSerialId;
    
    [Header("UI绑定")]
    public Image bgImg; 
    public Image proImg;                       // 填充条 Image（type=Filled）

    [Header("血量")]
    public int maxHp;
    public int curHp;

    // 偏移
    private float _offsetY;
    public float offsetY  {
        get => _offsetY;
        set => _offsetY = value;
    }

    private void Awake()
    {
        gameObject.SetActive(false);
    }

    /// <summary>
    /// 设置血量
    /// </summary>
    /// <param name="current"></param>
    /// <param name="max"></param>
    public void setHp(int curHp, int maxHp)
    {
        this.curHp = Mathf.Max(0, curHp);
        this.maxHp = Mathf.Max(1, maxHp);
        updateFill();
    }

    /// <summary>
    /// 改变血量
    /// </summary>
    /// <param name="curHp"></param>
    public void changeHp(int curHp)
    {
        this.curHp = Mathf.Max(0, curHp);
        updateFill();
    }

    /// <summary>
    /// 更新血量进度
    /// </summary>
    private void updateFill()
    {
        if (bgImg != null && proImg != null)
        {
            var sizeVec = bgImg.rectTransform.sizeDelta;
            var x = (curHp / (float)maxHp) * sizeVec.x;
            var size = new Vector2(x, sizeVec.y);
            proImg.rectTransform.sizeDelta = size ;
        }

        if (curHp < maxHp)
        {
            gameObject.SetActive(true);
        }
    }

    /// <summary>
    /// 更新怪物位置
    /// </summary>
    public void updatePos(Vector2 hpPos)
    {
        transform.position = hpPos;
    }
}
