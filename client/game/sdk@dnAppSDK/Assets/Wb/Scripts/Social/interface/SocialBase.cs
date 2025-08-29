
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
    }

}