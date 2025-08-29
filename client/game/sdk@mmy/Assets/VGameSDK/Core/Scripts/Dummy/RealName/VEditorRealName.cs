using System;

#if UNITY_EDITOR
namespace ByteDance.Union
{
    public class VEditorRealName : VAbsRealName
    {
        public override void CheckDeviceRealName(Action<bool, bool> onSuccess = null, Action<int, string> onFail = null)
        {
        }

        public override void RealNameAuth()
        {
        }

        public override void Dispose()
        {
        }
    }
}
#endif