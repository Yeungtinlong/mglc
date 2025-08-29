using System;

namespace ByteDance.Union
{
    /// <summary>
    /// 处理Apm服务.
    /// </summary>
    public class LGApmService : Singeton<LGApmService>
    {
        private LGAbsApm _lgAbsApm;

        public LGApmService()
        {
#if UNITY_EDITOR
            this._lgAbsApm = new LGEditorApm();
#elif UNITY_ANDROID
            _lgAbsApm = new LGAndroidApm();
#elif UNITY_IOS
            _lgAbsApm = new LGEditorApm();
#endif
        }

        /// <summary>
        /// 上报异常.
        /// </summary>
        /// <param name="stackTrace">堆栈信息</param>
        public void ReportException(string stackTrace)
        {
            if (this._lgAbsApm != null)
            {
                this._lgAbsApm.ReportException(stackTrace);
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        /// <summary>
        /// 触发APM崩溃.
        /// </summary>
        public void TriggerCrash()
        {
            if (this._lgAbsApm != null)
            {
                this._lgAbsApm.TriggerCrash();
            }
            else
            {
                throw new NotImplementedException();
            }
        }

        public void AddApmTags(string key, string value)
        {
            if (this._lgAbsApm != null)
            {
                this._lgAbsApm.AddApmTags(key, value);
            }
            else
            {
                throw new NotImplementedException();
            }
        }
        
        public void Dispose()
        {
            if (this._lgAbsApm != null)
            {
                this._lgAbsApm.Dispose();
            }
            else
            {
                throw new NotImplementedException();
            }
        }
    }
}