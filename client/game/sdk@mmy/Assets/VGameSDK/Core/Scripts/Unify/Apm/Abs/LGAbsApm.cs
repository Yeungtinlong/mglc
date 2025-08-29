using System;

namespace ByteDance.Union
{
    /// <summary>
    /// Apm抽象.
    /// </summary>
    public abstract class LGAbsApm : IDisposable
    {
        /// <summary>
        /// 上报异常.
        /// </summary>
        /// <param name="stackTrace">堆栈信息</param>
        public abstract void ReportException(string stackTrace);

        /// <summary>
        /// 触发APM崩溃.
        /// </summary>
        public abstract void TriggerCrash();

        /// <summary>
        /// 添加tags，在崩溃异常信息上报时会携带上传的参数
        /// </summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        public abstract void AddApmTags(string key, string value);
        
        /// <summary>
        /// 将Dispose变为必须要被实现的方法，各个平台都要实现此方法去释放资源，避免内存泄漏.
        /// </summary>
        public abstract void Dispose();
    }
}