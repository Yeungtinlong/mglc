namespace ByteDance.Union
{
    public class VOrderInfoForNoAccountPay
    {
        // 游戏账号id 非空 唯一
        public string cp_user_id;

        // 订单号 非空 唯一
        public string order_no;

        // 订单名称 非空
        public string subject;

        // 订单金额 单位 ：分
        public string total_amount;

        // 游戏方服务端异步回调地址
        public string notify_url;

        // 商品编号
        public string product_id;

        // 订单详情（可以为空）
        public string body;

        // 订单创建时间（可为空）
        public long trade_time;

        // 订单有效期（可为空 必须0=< && <=3600 小于600 SDK默认按照600使用）
        public int valid_time;

        // 自定义回调信息（可为空）
        public string custom_callback_info;

        // 签名类型（仅支持MD5）
        public string sign_type;
    
    }
}