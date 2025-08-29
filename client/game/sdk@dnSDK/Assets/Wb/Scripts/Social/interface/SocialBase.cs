
using System;
using System.Collections.Generic;

namespace Wb
{
    abstract public class SocialBase
    {
        public virtual void init() { }

        public virtual void Login(int type) { }
        public virtual void GetUserInfo(int type) { }
        public virtual void Share(Dictionary<string, string> attributes) { }
        public virtual void OpenWxCustomer(string companyId, string costumerUrl) { }
        public virtual void ShareAppMessage(string shareName, string userData) { }
        public virtual void OnShareAppMessage(string shareName, string userData) { }
        public virtual void GetUserInteractiveStorage(string keys) { }
        public virtual void SetUserInteractiveStorage(string kvList) { }
    }

}