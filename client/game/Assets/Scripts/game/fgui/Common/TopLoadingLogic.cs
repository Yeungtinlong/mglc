using System;
using FairyGUI;
using ShineEngine;
using UnityEngine;
using Object = UnityEngine.Object;

public partial class TopLoadingData : IShowData
{

}
public partial class TopLoadingLogic : BaseLogic
{
    public static GameObject leftObj;
    public static GameObject rightObj;

    public static ItemEffectObj leftEffectObj;
    public static ItemEffectObj rightEffectObj;

    public static Transition showAni;
    public static Transition hideAni;

    public static ItemNullBtn maskComp;
    
    // 是否加载中
    public static bool isLoading => maskComp.visible;
    
    public override void onShow()
    {
        leftEffectObj = model.leftEffectComp;
        rightEffectObj = model.rightEffectComp;
        showAni = model.showAni;
        hideAni = model.hideAni;

        maskComp = model.maskComp;
        
        initEffect();
        
        maskComp.visible = false;
    }

    /// <summary>
    /// 初始化特效资源
    /// </summary>
    /// <param name="overCb"></param>
    public static void initEffect(Action overCb = null)
    {
        AssetControl.loadVersionAsset(ConstantUtils.effectLoading, (b, s, arg3) =>
        {
            if (leftObj == null)
            {
                leftObj = Object.Instantiate(arg3 as GameObject);
            }

            if (rightObj == null)
            {
                rightObj = Object.Instantiate(arg3 as GameObject);
            }
            
            leftObj.SetActive(false);
            rightObj.SetActive(false);
            
            GoWrapper wrapper = new GoWrapper(leftObj);
            wrapper.supportStencil = true;
            leftEffectObj.effectObj.SetNativeObject(wrapper);
            
            GoWrapper rightwrapper = new GoWrapper(rightObj);
            rightwrapper.supportStencil = true;
            rightEffectObj.effectObj.SetNativeObject(rightwrapper);
            
            overCb?.Invoke();
        });
    }
    
    /// <summary>
    /// 显示特效
    /// </summary>
    public static void playLoading(Action overCb = null)
    {
        maskComp.visible = true;
        Action func = () =>
        {
            leftObj.SetActive(true);
            rightObj.SetActive(true);
            
            leftEffectObj.visible = true;
            rightEffectObj.visible = true;
        
            showAni.Play(() =>
            {
                overCb?.Invoke();
            });
        };
        
        if (leftObj == null || rightObj == null)
        {
            initEffect(() =>
            {
                func.Invoke();
            });
        }
        else
        {
            func.Invoke();
        }
    }

    /// <summary>
    /// 隐藏特效
    /// </summary>
    public static void hideLoading()
    {
        if (hideAni == null)
        {
            return;
        }
        hideAni.Play(() =>
        {
            if (leftObj != null)
            {
                leftObj.SetActive(false);    
            }
            
            if (rightObj != null)
            {
                rightObj.SetActive(false);    
            }

            if (leftEffectObj != null)
            {
                leftEffectObj.visible = false;    
            }

            if (rightEffectObj != null)
            {
                rightEffectObj.visible = false;    
            }
            
            maskComp.visible = false;
        });
    }
}