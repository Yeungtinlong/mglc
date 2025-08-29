public class TransactionResultData
{
    public int code;
    public string message;

    /// <summary>
    /// 商品id
    /// </summary>
    public string productIdentifier;

    /// <summary>
    /// 订单id
    /// </summary>
    public string transactionIdentifier;

    /// <summary>
    /// 验证token
    /// </summary>
    public string token;

    /// <summary>
    /// 订单状态
    /// </summary>
    public int transactionState;
}