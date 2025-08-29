package com.cljd.googleplaylib.data;

/**
 * 交易结果数据
 */
public class PurchaseResultData extends ResultData{

    /**
     * 订单id
     */
    public String orderID;

    /**
     * 商品ID组
     */
    public String[] skus;

    /**
     * 验证token
     */
    public String token;

    /**
     * 订单状态
     */
    public int orderState;


    public PurchaseResultData(int code, String message) {
        super(code, message);
    }
}
