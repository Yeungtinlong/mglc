using System;

namespace ByteDance.Union
{
    /// <summary>
    /// 提供debug服务.
    /// </summary>
    public class LGDebugService : Singeton<LGDebugService>
    {
        private LGAbsDebug _lgAbsDebug;

        public LGDebugService()
        {
            
#if UNITY_EDITOR
            this._lgAbsDebug = new LGEditorDebug();
#elif UNITY_ANDROID
            _lgAbsDebug = new LGAndroidDebug();
#elif UNITY_IOS
            _lgAbsDebug = new LGEditorDebug();
#endif
        }

        /// <summary>
        /// 展示sdk版本号.
        /// </summary>
        public void ShowSdkVersion()
        {
            if (this._lgAbsDebug != null)
            {
                this._lgAbsDebug.ShowSdkVersion();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 获取sdk版本号.
        /// </summary>
        public string GetSDKVersion()
        {
            if (this._lgAbsDebug != null)
            {
                return this._lgAbsDebug.GetSDKVersion();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 播放背景音乐.
        /// </summary>
        public void PlayBackgroundMusic()
        {
            if (this._lgAbsDebug != null)
            {
                this._lgAbsDebug.PlayBackgroundMusic();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 停止播放背景音乐.
        /// </summary>
        public void StopBackgroundMusic()
        {
            if (this._lgAbsDebug != null)
            {
                this._lgAbsDebug.StopBackgroundMusic();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
    }
}