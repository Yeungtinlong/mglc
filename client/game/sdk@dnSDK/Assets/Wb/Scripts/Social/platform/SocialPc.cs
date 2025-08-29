namespace Wb
{
    internal class SocialPc : SocialBase
    {
        public override void init()
        {
        }
        
        public override void Login(int type)
        {
            
            ResponseDialog.ShowResponseDialog("模拟登录请求", (ret, info) =>
            {
                SocialManager.Instance.LoginCallBack(ret ? "true" : "false");
            });
        }

        public override void GetUserInfo(int type)
        {
            ResponseDialog.ShowResponseDialog("模拟获取用户信息请求", (ret, info)=>
            {
                SocialManager.Instance.GetUserInfoCallBack(ret
                    ? "{\"openid\":\"oYzYF1INFn3Rcb5i-XGsLDmXjDQI\", \"nickname\":\"乔巴\",\"accesstoken\":\"test_token\",\"headimgUrl\":\"headimgUrl\"}#true"
                    : "{\"openid\":\"oYzYF1INFn3Rcb5i-XGsLDmXjDQI\", \"nickname\":\"乔巴\",\"accesstoken\":\"test_token\",\"headimgUrl\":\"headimgUrl\"}#false");
            });
        }

        public override void OpenWxCustomer(string companyId, string costumerUrl)
        {
            ResponseDialog.ShowResponseDialog("模拟微信客服请求", (ret, info) =>
            {
                SocialManager.Instance.WxConsumerCallBack(ret ? "1000#打开成功" : "1001#未安装微信");
            });
        }
    }
}
