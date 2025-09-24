using System;
using System.Collections;
using UnityEngine;

public class TrainWindownUI : MonoBehaviour
{
    [Tooltip("入口Id")]
    public int entryId;
    
    [Tooltip("方向")]
    [SerializeField]
    public Dir dir;
    
    private Animator _ani;

    // 关窗户回调
    private Action closeCb;
    
    private void Awake()
    {
        _ani = GetComponent<Animator>();
    }

    /// <summary>
    /// 开窗口
    /// </summary>
    public void playOpenAni()
    {
        if (Dir.LEFT == dir)
        {
            _ani.Play("window_open");
        }
        else
        {
            _ani.Play("window_open_right");
        }
    }
    
    /// <summary>
    /// 关窗户
    /// </summary>
    public void playCloseAni(Action cb = null)
    {
        if (Dir.LEFT == dir)
        {
            _ani.Play("window_close");
        }
        else
        {
            _ani.Play("window_close_right");
        }

        closeCb = cb;
    }

    /// <summary>
    /// 关窗户回调
    /// </summary>
    public void onWindowClose()
    {
        closeCb?.Invoke();
    }
}