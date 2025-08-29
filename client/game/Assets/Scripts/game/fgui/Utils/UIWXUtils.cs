using System;
using System.Collections.Generic;
using FairyGUI;
using ShineEngine;
using UnityEngine;
#if SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI
using WeChatWASM;
#endif

public static partial class UIWXUtils
{
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
    private static WindowInfo _info = null;

    public static WindowInfo getWindowInfo()
    {
        if (_info == null)
        {
            try
            {
                _info = WX.GetWindowInfo();
                return _info;
            }
            catch (Exception e)
            {
                // ignored
            }
        }
        if(_info == null){
            return new WindowInfo();
        }
        return _info;
    }
#endif

#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
    /// <summary>
    /// 当前按钮
    /// </summary>
    private static WXGameClubButton _wxGameClubButton;
#endif
    /// <summary>
    /// 当前按钮状态
    /// </summary>
    private static bool wxGameClubButtonState = false;

    //上一次的位置
    private static GObject lastModel;
    private static int lastPosX = 0;
    private static int lastPosY = 0;

    private static GObject curModel;

#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
    public static void createWxGameClubButton(bool showState, GameClubButtonStyle buttonStyle)
    {
        if (_wxGameClubButton == null)
        {
            _wxGameClubButton = WX.CreateGameClubButton(new WXCreateGameClubButtonParam()
            {
                type = GameClubButtonType.text,
                style = buttonStyle,
            });
            _wxGameClubButton.OnTap(() =>
            {
                // var evt = EventSyncUserData.create();
                // evt.type = evt.enterGameHub();
                // evt.dispatch();
            });
            if (!showState)
            {
                _wxGameClubButton.Hide();
            }
        }
    }
#endif


    public static void showWxGameClubButton(GObject model, float offsetX = 0, float offsetY = 0)
    {
        if (wxGameClubButtonState)
        {
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
            lastPosX = _wxGameClubButton.style.left;
            lastPosY = _wxGameClubButton.style.top;
#endif
            lastModel = curModel;
        }

        curModel = model;
        wxGameClubButtonState = true;

#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
        if (_wxGameClubButton == null)
        {
            try
            {
                double pixelRatio = getWindowInfo().pixelRatio;
                Vector2 pos = model.LocalToGlobal(Vector2.zero);
                pos.x += offsetX;
                pos.y += offsetY; //按钮图像的偏移
                createWxGameClubButton(true, new GameClubButtonStyle()
                {
                    left = (int)(pos.x / pixelRatio),
                    top = (int)(pos.y / pixelRatio),
                    width = (int)(model.width / 2),
                    height = (int)(model.height / 2 * 0.8f),
                });
            }
            catch (Exception e)
            {
                Ctrl.errorLog(e);
            }
        }
        if(_wxGameClubButton != null){
            _wxGameClubButton.Show();
            _wxGameClubButton.style.width = (int)(model.width / 2);
            _wxGameClubButton.style.height = (int)(model.height / 2 * 0.8f);
            updateWxGameClubButtonPosition(model,offsetX, offsetY);
        }
#endif
    }

    /// <summary>
    /// 更新位置
    /// </summary>
    public static void updateWxGameClubButtonPosition(GObject model, float offsetX = 0, float offsetY = 0)
    {
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
        if (_wxGameClubButton == null || model != curModel)
        {
            return;
        }

        try 
        {          
            double pixelRatio = getWindowInfo().pixelRatio;
            Vector2 pos = model.LocalToGlobal(Vector2.zero);
            pos.x += offsetX;
            pos.y += offsetY;//按钮图像的偏移
            _wxGameClubButton.style.left = (int)(pos.x / pixelRatio);
            _wxGameClubButton.style.top = (int)(pos.y / pixelRatio);
        }
        catch (Exception EX_NAME)
        {
            Ctrl.errorLog(EX_NAME);
        }
#endif
    }

    public static void hideWxGameClubButton(bool isRevert = false)
    {
        if (isRevert && lastModel != null)
        {
            revertToLastState();
        }
        else
        {
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
        if (_wxGameClubButton == null)
        {
            return;
        }
        _wxGameClubButton.Hide();
#endif
            wxGameClubButtonState = false;
        }
    }

    /// <summary>
    /// 还原到上一次的状态和位置
    /// </summary>
    public static void revertToLastState()
    {
        curModel = lastModel;
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
        if (_wxGameClubButton == null)
        {
            return;
        }
        _wxGameClubButton.style.left = lastPosX;
        _wxGameClubButton.style.top = lastPosY;
        _wxGameClubButton.style.width = (int)(curModel.width / 2);
        _wxGameClubButton.style.height = (int)(curModel.height / 2 * 0.8f);

#endif
    }


    /// <summary>
    /// 分享游戏
    /// </summary>
    public static void shareGame()
    {
#if !UNITY_EDITOR && (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
        var query = "inviter=" + GameC.gameLogin._config.data.roleid;
        WX.ShareAppMessage(new ShareAppMessageOption()
        {
            title = "礼包码VIP888，登录领超多体力",
            imageUrlId = "JYuhLgxMRzmoZ5JgCN7qfA==",
            imageUrl =
                "https://mmocgame.qpic.cn/wechatgame/zSuhyxyHdWT19x5vFlkmAEicVmd4Ls8pibibKm9HWhVsCr6Ijf4k5t6xzK0xvcVicF8Q/0",
            query = query
        });
#endif
    }
}