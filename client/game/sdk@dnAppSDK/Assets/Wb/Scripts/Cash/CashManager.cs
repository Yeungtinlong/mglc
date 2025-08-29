
using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Events;

namespace Wb
{
    public class CashManager : Extend.MonoSingleton<CashManager, CashBase>, Extend.SingletonInterface<CashManager>
    {
        public void init()
        {
            if (mInterface == null)
            {
#if UNITY_ANDROID
                mInterface = new CashAndroid();
#elif UNITY_IOS
                mInterface = new CashIos();
#else
                mInterface = new CashPc();
#endif
                mInterface.init();
            }
        }

        public void setDomainType(DomainType type)
        {
            if (mInterface!=null)
            {
                mInterface.setDomainType(type);
            }

        }
        [System.Obsolete("This function is obsolete")]
        public void getCashConfig(){ mInterface.getCashConfig();}
        [System.Obsolete("This function is obsolete")]
        public void reportBalance(int redBalance, int videoNumbs){ mInterface.reportBalance(redBalance, videoNumbs);}
        [System.Obsolete("This function is obsolete")]
        public void cashMoney(int type, string openid, string accessToken, float amount, int withdrawType)
        { 
            mInterface.cashMoney(type, openid, accessToken, amount, withdrawType);
        }
        public void getCashConfig(RedPacketInfoCallback callFun){ GetRedPacketInfo(callFun); mInterface.getCashConfig();}
        public void reportBalance(int redBalance, int videoNumbs, RedPacketInfoCallback callFun){ GetRedPacketInfo(callFun); mInterface.reportBalance(redBalance, videoNumbs);}
        public void cashMoney(int type, string openid, string accessToken, float amount, int withdrawType, RedPacketInfoCallback callFun)
        { 
            GetRedPacketInfo(callFun);
            mInterface.cashMoney(type, openid, accessToken, amount, withdrawType);
        }
        public delegate void RedPacketInfoCallback(bool result, string info);
        RedPacketInfoCallback getRedPacketInfoCallFun = null;
        public void GetRedPacketInfo(RedPacketInfoCallback callFun)
        {
            getRedPacketInfoCallFun = callFun;
        }
        public void GetCashInfoCallBack(string result)
        {
            if (getRedPacketInfoCallFun == null) return;
            // print(result);
   
            string[] paramList = result.Split(new char[]{'#'}, 3);
            string info = paramList[0];
            //tag 0上报事件;1余额提交;2获取提现相关配置;3提现;4钻石
            string tag = paramList[1];
            //status 0 success;1 fail; 2 net error
            string status = paramList[2];
            bool isSuccess = false;
            if (status.Equals("0"))
            {
                isSuccess = true;
            }
            // switch (tag)
            // {
            //     case "0":
            //         print("事件上报");
            //         break;
            //     case "1":
            //         print("1余额提交");
            //         break;
            //     case "2":
            //         print("2获取提现相关配置");
            //         break;
            //     case "3":
            //         print("3提现");
            //         break;
            //     case "4":
            //         print("4钻石");
            //         break;
            //     default:
            //         print("没有该事件");
            //         break;
            // }
            getRedPacketInfoCallFun(isSuccess, info);
            getRedPacketInfoCallFun = null;
        }
    }
}
