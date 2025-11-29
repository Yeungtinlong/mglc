using UnityEngine;

public partial class TrainUIManager
{
    // 轮子
    [HideInInspector]
    public GameObject wheelObj;

    // 动画
    [HideInInspector]
    public Animator wheelAni;

    // 移动特效
    [HideInInspector] 
    public GameObject wheelMoveObj;
    
    [HideInInspector]
    public GameObject wheelMoveEffectParentObj;
    
    private void wheelStart()
    {
        wheelObj = transform.Find("gCarriage/wheel").gameObject;
        wheelAni = wheelObj.GetComponent<Animator>();
        wheelAni.enabled = false;
        
        wheelMoveEffectParentObj = transform.Find("gCarriage/wheelEffectPos").gameObject;
    }

    /// <summary>
    /// 轮子滚动
    /// </summary>
    public void playWheelStart()
    {
        wheelAni.enabled = true;
        playWheelMoveEffect();
    }

    /// <summary>
    /// 轮子停止
    /// </summary>
    public void playWheelStop()
    {
        wheelAni.enabled = false;
    }

    /// <summary>
    /// 播放列车移动特效
    /// </summary>
    public void playWheelMoveEffect()
    {
        if (wheelMoveObj != null)
        {
            wheelMoveObj.SetActive(true);
            return;
        }
        
        var vfxConfig = GVfxTypeConfig.getG(EffectIdType.effectId1404001);
        BattleUIManager.instance.loadPrefab(vfxConfig.effect, prefabObj =>
        {
            if (wheelMoveObj != null)
            {
                wheelMoveObj.SetActive(true);
                return;
            }

            wheelMoveObj = Instantiate(prefabObj, wheelMoveEffectParentObj.transform);
            var effectUI = wheelMoveObj.GetComponent<EffectUI>();
            if (effectUI == null)
            {
                effectUI = wheelMoveObj.AddComponent<EffectUI>();
            }

            effectUI.effectId = vfxConfig.id;
            effectUI.init();;
        });
    }

    /// <summary>
    /// 停止列车移动特效
    /// </summary>
    public void stopWheelMoveEffect()
    {
        if (wheelMoveObj != null)
        {
            wheelMoveObj.SetActive(false);
        }
    }

    /// <summary>
    /// 销毁列车移动特效
    /// </summary>
    public void destoryWheelBattle()
    {
        if (wheelMoveObj != null)
        {
            Destroy(wheelMoveObj);
        }
    }
}