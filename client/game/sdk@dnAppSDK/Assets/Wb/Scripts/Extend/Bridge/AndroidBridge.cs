
using System;
using UnityEngine;

namespace Wb
{
    public class AndroidBridge : Extend.Singleton<AndroidBridge>
    {
        private AndroidJavaObject curActivity;
        private AndroidJavaClass androidBridgeClass;

        public AndroidBridge()
        {

        }

        public override void OnSingletonInit()
        {
            try
            {
                androidBridgeClass = new AndroidJavaClass("com.vimedia.game.AndroidBridge");
            }
            catch(System.Exception )
            {
                Debug.LogWarning("AndroidBridge:OnsingletonInit can't find 'com.vimedia.game.AndroidBridge'");
            }

            if(androidBridgeClass == null)
            {
                try
                {
                    androidBridgeClass = new AndroidJavaClass("androidx.appcompat.app.nat.vm.AB");
                }
                catch(System.Exception )
                {
                    Debug.LogWarning("AndroidBridge:OnsingletonInit can't find 'androidx.appcompat.app.nat.vm.AB'");
                }
            }

            AndroidJavaClass unityPlayer = new AndroidJavaClass("com.unity3d.player.UnityPlayer"); 
             curActivity = unityPlayer.GetStatic<AndroidJavaObject>("currentActivity");
            if (curActivity == null) throw new Exception("AndroidManger curActivity is null !");
        }

        internal void CallFun(string funName)
        {
            if (androidBridgeClass != null)
            {
                androidBridgeClass.CallStatic(funName);
            }
            else
            {
                curActivity.Call(funName);
            }
        }
        //给游戏使用，游戏可调用自己主Activity中的实现
        public void CallActivityFun(string funName)
        {
            if (curActivity != null)
                curActivity.Call(funName);
        }

        public void CallFun(string funName, params object[] args)
        {
            if (androidBridgeClass != null)
            {
                androidBridgeClass.CallStatic(funName, args);
            }
            else
            {
                curActivity.Call(funName, args);
            }
        }
        //给游戏使用，游戏可调用自己主Activity中的实现
        public void CallActivityFun(string funName, params object[] args)
        {
            if(curActivity!=null)
                curActivity.Call(funName, args);

        }

        public ReturnType CallFun<ReturnType>(string funName, params object[] args)
        {
            if (androidBridgeClass != null)
            {
                return androidBridgeClass.CallStatic<ReturnType>(funName, args);
            }
            else
            {
                return curActivity.Call<ReturnType>(funName, args);
            }
        }

        public ReturnType CallActivityFun<ReturnType>(string funName, params object[] args)
        {
            if (curActivity != null)
            {
                return curActivity.Call<ReturnType>(funName, args);
            } else {
                return default(ReturnType);
            }
        }
    }
}

