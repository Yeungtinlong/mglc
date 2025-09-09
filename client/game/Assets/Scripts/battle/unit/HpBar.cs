using UnityEngine;
using UnityEngine.UI;

public class HpBar : MonoBehaviour
{
    [Header("绑定对象")]
    public Camera cam;                       // 主相机

    [Header("UI绑定")]
    public Image fill;                       // 填充条 Image（type=Filled）

    [Header("血量")]
    public float maxHp = 100f;
    public float curHp = 100f;

    void Awake()
    {
        if (cam == null)
        {
            cam = Camera.main;
        }
        
        // 初始化一次显示
        updateFill();
    }

    void LateUpdate()
    {
        // 朝向相机（2D下保证面向屏幕）
        if (cam != null)
        {
            Vector3 forward = cam.transform.rotation * Vector3.forward;
            Vector3 up = cam.transform.rotation * Vector3.up;
            transform.rotation = Quaternion.LookRotation(forward, up);
        }
    }

    /// <summary>
    /// 设置血量
    /// </summary>
    /// <param name="current"></param>
    /// <param name="max"></param>
    public void setHp(float curHp, float maxHp)
    {
        this.curHp = Mathf.Max(0f, curHp);
        this.maxHp = Mathf.Max(1f, maxHp);
        updateFill();
    }

    /// <summary>
    /// 改变血量
    /// </summary>
    /// <param name="curHp"></param>
    public void changeHp(float curHp)
    {
        updateFill();
    }

    /// <summary>
    /// 更新血量进度
    /// </summary>
    private void updateFill()
    {
        if (fill != null)
        {
            fill.fillAmount = Mathf.Clamp01(curHp / maxHp);
        }
    }
}
