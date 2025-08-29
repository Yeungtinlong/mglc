using System;

#if UNITY_EDITOR
namespace ByteDance.Union
{
    public class VEditorCoreBase : VAbsCoreBase
    {
        public override void Init(Action<VInitSuccessInfo> successCallback, Action<int, string> failCallback)
        {
        }
        

#if UNITY_ANDROID
       public override void Android_StartBrowser(string url)
       {
       }

       /// <summary>
       /// 注册H5与游戏交互，跳转到游戏界面
       /// </summary>
       /// <param name="deeplinkFromInnerCallback">回调.</param>
       public override void Android_RegisterDeepLinkInnerCallBack(Action<string> deeplinkFromInnerCallback)
       {
           
       }

       public override void OpenUserProtocol()
       {
           
       }

       public override void OpenPrivacyProtocol()
       {
       }

       public override void OpenIdentifyProtocol()
       {
           
       }

#endif

        public override void Dispose()
        {
        }
    }
}
#endif