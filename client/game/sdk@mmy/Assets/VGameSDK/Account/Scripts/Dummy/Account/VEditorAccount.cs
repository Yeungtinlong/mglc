using System;
using System.Collections.Generic;

#if UNITY_EDITOR
namespace ByteDance.Union
{
    public class VEditorAccount : VAbsAccount
    {
        public override void NormalLogin()
        {
        }

        public override void SwitchAccount()
        {
        }

        public override void VisitorBindAccount()
        {
        }

        public override bool IsVisitor()
        {
            return false;
        }

        public override void QueryAccountInfo(Action<Dictionary<string, object>> onSuccess, Action<int, string> onFail)
        {
        }

        public override void UpdateNickname(Action<string> onSuccess, Action<int, string> onFail)
        {
        }

        public override void CloseAccount(Action<string> onSuccess, Action<int, string> onFail)
        {
        }

        public override void UnBind(Action<VUser> onSuccess, Action<int, string> onFail)
        {
        }

        public override void Dispose()
        {
        }
    }
}
#endif