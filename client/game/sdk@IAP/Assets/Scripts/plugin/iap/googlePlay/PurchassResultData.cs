/// <summary>
/// 交易结果数据
/// </summary>
public class PurchassResultData
{
    public int code;
    public string message;

    /// <summary>
    /// 订单id
    /// </summary>
    public string orderID;

    /// <summary>
    /// 商品ID组
    /// </summary>
    public string[] skus;

    /// <summary>
    /// 验证token
    /// </summary>
    public string token;

    /// <summary>
    /// 订单状态
    /// </summary>
    public int orderState;
}