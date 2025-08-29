using System.Collections;
using System.Collections.Generic;
using UnityEngine;

namespace ByteDance.Union
{
    public enum LGADouyinOpenSDKShareMediaType
    {
        LGADouyinOpenSDKShareMediaTypeImage = 0, // 对应 PHAssetMediaTypeImage
        LGADouyinOpenSDKShareMediaTypeVideo, // 对应 PHAssetMediaTypeVideo
    };

    public enum BUAdSDKLogLevel
    {
        BUAdSDKLogLevelNone,
        BUAdSDKLogLevelError,
        BUAdSDKLogLevelDebug
    };

    public enum LGADouyinOpenSDKErrorCode
    {
        LGADouyinOpenSDKSuccess = 0,    /** 成功 */
        LGADouyinOpenSDKErrorCodeCommon = -1,   /** 通用错误类型 <包括网络错误> */
        LGADouyinOpenSDKErrorCodeUserCanceled = -2,   /** 用户手动取消 */
        LGADouyinOpenSDKErrorCodeSendFailed = -3,   /** 发送失败 */
        LGADouyinOpenSDKErrorCodeAuthDenied = -4,   /** 权限错误 */
        LGADouyinOpenSDKErrorCodeUnsupported = -5,   /** 不支持 */
    }

    public enum LGRNVerifiedResult
    {
        LGRNVerifiedResultSuccForAdult = 1,             // 认证成功且为成年人
        LGRNVerifiedResultSuccForMinorAdult = 2,        // 认证成功且为未成年人
        LGRNVerifiedResultAlreadyVerified = -1,          // 该信息已实名认证过
        LGRNVerifiedResultFailCommon = -2,               // 认证失败，通用错误，如必要模型为空等
        LGRNVerifiedResultFailNet = -3,                  // 认证失败，网络错误
        LGRNVerifiedResultFailInvalidCardID = -4,        // 认证失败，身份证号不合法
        LGRNVerifiedResultFailInvalidLoginToken = -5,    // 认证失败，登录Token非法
        LGRNVerifiedResultFailNotMatch = -6,             // 认证失败，信息不匹配
        LGRNVerifiedResultFailNotLogion = -7,            // 认证失败，因为没有登录
        LGRNVerifiedResultFailForGuest = -8,             // 认证失败，游客不提供认证功能
        LGRNVerifiedResultFailUserCancle = -9,           // 认证失败，手动关闭认证窗口
    }
}