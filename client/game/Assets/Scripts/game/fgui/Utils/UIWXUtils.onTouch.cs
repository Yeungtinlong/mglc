using System;
using UnityEngine;
#if SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI
using WeChatWASM;
#endif

public static partial class UIWXUtils
{
    private static string[] _showWXRequestSubscribeMessageTypeArr;
    private static Action<string> _successCallbackResult;
    private static Action _failCallbackResult;
    
    /// <summary>
    /// 添加微信触摸结束监听
    /// </summary>
    public static void onWXTouchEnd()
    {
#if (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
        WX.OnTouchEnd(requestSubscribeMessage);
#endif     
    }
    
    /// <summary>
    /// 移除微信触摸结束监听
    /// </summary>
    public static void offWXTouchEnd()
    {
#if (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
        WX.OffTouchEnd(requestSubscribeMessage);
#endif   
    }

    /// <summary>
    /// 显示订阅消息弹窗
    /// </summary>
    public static void showSubscribeMessage(string[] messageTypeArr,Action<string> result, Action failResult)
    {
        _showWXRequestSubscribeMessageTypeArr = messageTypeArr;
        _successCallbackResult = result;
        _failCallbackResult = failResult;
    }
    
#if (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
    /// <summary>
    /// 显示订阅消息弹窗
    /// </summary>
    private static void requestSubscribeMessage(OnTouchStartListenerResult result)
    {
        if (_showWXRequestSubscribeMessageTypeArr == null || _showWXRequestSubscribeMessageTypeArr.Length == 0)
        {
            return;
        }
        var tmpShowWXRequestSubscribeMessageTypeArr = _showWXRequestSubscribeMessageTypeArr;
        _showWXRequestSubscribeMessageTypeArr = null;

        WX.RequestSubscribeMessage(new RequestSubscribeMessageOption()
        {
            tmplIds = tmpShowWXRequestSubscribeMessageTypeArr,
            success = (res) =>
            {
                var tmplId = tmpShowWXRequestSubscribeMessageTypeArr[0];
                Debug.Log("Subscribe message success: tmplId=" + tmplId);
                Debug.Log("Subscribe message success: " + res[tmplId]);
                _successCallbackResult?.Invoke(res[tmplId]);
            },
            fail = (res) =>
            {
                Debug.Log("Subscribe message fail errCode=" + res.errCode + ", errMsg=" + res.errMsg);
                _failCallbackResult?.Invoke();
            },
            complete = (res) =>
            {
                Debug.Log("Subscribe message complete: " + res);
            }
        });
    }
#endif   
    
    /// <summary>
    /// 订阅消息授权
    /// </summary>
    public static void subMessageAuth(int msgId)
    {
        // Debug.Log("subMessageAuth msgId=" + msgId);
        // if (!UserSystemUtils.canSubMsg(msgId))
        // {
        //     Debug.Log("not subMessageAuth msgId=" + msgId);
        //     return;
        // }
        //        
        // var tmplId = GMessageNotificationConfig.getG(msgId).template;
        // showSubscribeMessage(new[] {tmplId}, result =>
        // {
        //     Debug.Log("subMessageAuth success result=" + result);
        //     var evt = EventSubMsgData.create();
        //     evt.id = msgId;
        //     evt.type = evt.addSubMsgType();
        //     evt.tmplSubVal = result;
        //     evt.dispatch();
        // }, () =>
        // {
        //     Debug.Log("subMessageAuth fail");
        //     var evt = EventSubMsgData.create();
        //     evt.id = msgId;
        //     evt.type = evt.addSubMsgType();
        //     evt.tmplSubVal = "reject"; // 默认拒绝
        //     evt.dispatch();
        // });
    }
}