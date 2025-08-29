#if DY_MINI_GAME
namespace Wb
{
    class TrackDef
    {
        /**
        * 广告展示的 event.
        */
        public const string ADSHOW = "dnwx_ad";
        /**
        * 自统计广告展示的 event.
        */
        public const string ADSELFSHOW = "dnwx_self_ad";
        /**
        * 广告点击的 event.
        */
        public const string ADCLICK = "dnwx_clicked_ad";
        /**
        * 广告加载成功的 event.
        */
        public const string ADLOADED = "dnwx_loaded_ad";
        /**
        * 广告加载的 event.
        */
        public const string ADLOAD = "dnwx_load_ad";
        /**
        * 广告加载失败的 event.
        */
        public const string ADLOADFAIL = "dnwx_load_fail";
        /**
        * sid 字段名称.
        */
        public const string SID = "ad_sid";
        /**
        * 广告位 字段名称.
        */
        public const string POS = "ad_pos";
        /**
        * 广告位类型 字段名称.
        */
        public const string TYPE = "ad_type";
        /**
        * 广告展示类型 字段名称.
        */
        public const string OPENTYPE = "open_type";
        /**
        * 额外参数 字段名称.
        */
        public const string PARAM = "param";


        /**
        * 单个事件.
        */

        /**
        * 首日首次.
        */
        public const int LOOP_FIRST_DAY_ONCE = 1;
        /**
        * 首次.
        */
        public const int LOOP_ONCE = 2;
        /**
        * 首日每次.
        */
        public const int LOOP_FIRST_DAY = 3;
        /**
        * 每次.
        */
        public const int LOOP_FOREVER = 4;
        /**
        * 24h首次.
        */
        public const int LOOP_24_FIRST = 5;
        /**
        * 24h每次.
        */
        public const int LOOP_24_FOREVER = 6;

        /**
        * 时长类型的事件.
        */
        public const int EVENT_TYPE_TIME = 1;
        /**
        * ecpm类型的事件.
        */
        public const int EVENT_TYPE_ECPM = 2;
        /**
        * 广告event类型的事件.
        */
        public const int EVENT_TYPE_EVENT = 3;
        /**
        * 自定义事件类型的事件.
        */
        public const int EVENT_TYPE_CUSTOMER = 4;
        /**
        * 关卡类型  过关.
        */
        public const int EVENT_TYPE_LEVEL = 5;
        /**
        * arpu值 类型的事件.
        */
        public const int EVENT_TYPE_ARPU = 6;

        /**
        * 累计在线时长.
        */
        public const int TIME_TYPE_TOTAL = 1;

        /**
        * 当日累计在线时长.
        */
        public const int TIME_TYPE_DAY_TOTAL = 2;

        /**
        * 当次启动累计在线时长.
        */
        public const int TIME_TYPE_START_TOTAL = 3;

        /**
        * 24小时累计在线时长.
        */
        public const int TIME_TYPE_24_HOURS_TOTAL = 4;
        /**
        * 视频类型.
        */
        public const int AD_TYPE_VIDEO = 1;
        /**
        * 插屏类型.
        */
        public const int AD_TYPE_PLAQUE = 2;
        /**
        * 开屏类型.
        */
        public const int AD_TYPE_SPLASH = 3;
        /**
        * banner类型.
        */
        public const int AD_TYPE_BANNER = 4;
        /**
        * msg类型.
        */
        public const int AD_TYPE_MSG = 5;
        /**
        * icon类型.
        */
        public const int AD_TYPE_ICON = 6;

        /**
        * ecpm类型   任意N次ECPM达到某值.
        */
        public const int ECPM_TYPE_EVERY_VALUE = 1;
        /**
        * ecpm类型   任意N次ecpm的值.
        */
        public const int ECPM_TYPE_ANY_TIMES = 2;

        /**
        * ecpm类型   前n次的平均值.
        */
        public const int ECPM_TYPE_AVGRAGE_VALUE = 3;
        /**
        * ecpm类型   ecpm的总值.
        */
        public const int ECPM_TYPE_TOTAL_VALUE = 4;


        /**
        * ecpm类型   M次数+首次ecpm的值.
        */
        public const int ECPM_TYPE_COUNTS_EVERY_VALUE = 11;
        /**
        * ecpm类型   M次数+任意N次ecpm的值.
        */
        public const int ECPM_TYPE_COUNTS_ANY_TIMES = 12;

        /**
        * ecpm类型   M次数+前n次的平均值.
        */
        public const int ECPM_TYPE_COUNTS_AVGRAGE_VALUE = 13;
        /**
        * ecpm类型   M次数+ecpm的总值.
        */
        public const int ECPM_TYPE_COUNTS_TOTAL_VALUE = 14;

        /**
        * 关卡类型   开始关卡.
        */
        public const int LEVEL_TYPE_START = 1;

        /**
        * 关卡类型   关卡胜利.
        */
        public const int LEVEL_TYPE_WIN = 2;

        /**
        * 关卡类型   关卡失败.
        */
        public const int LEVEL_TYPE_FAIL = 3;

        /**
        * 关卡类型   关卡结束.
        */
        public const int LEVEL_TYPE_FINISH = 4;
        
        /**
         * 等于
         */
        public const int THAN_EQUAL = 1;
        /**
         * 大于
         */
        public const int THAN_LARGE = 2;
        /**
         * 小于
         */
        public const int THAN_LESS = 3;
    }
}
#endif