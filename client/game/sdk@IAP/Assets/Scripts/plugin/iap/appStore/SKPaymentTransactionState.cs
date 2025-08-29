/// <summary>
/// ios交易状态
/// </summary>
public class SKPaymentTransactionState
{
    public static int SKPaymentTransactionStatePurchasing = 0;    // Transaction is being added to the server queue.
    public static int SKPaymentTransactionStatePurchased = 1;     // Transaction is in queue, user has been charged.  Client should complete the transaction.
    public static int SKPaymentTransactionStateFailed = 2;        // Transaction was cancelled or failed before being added to the server queue.
    public static int SKPaymentTransactionStateRestored = 3;      // Transaction was restored from user's purchase history.  Client should complete the transaction.
    public static int SKPaymentTransactionStateDeferred = 4;      // The transaction is in the queue, but its final status is pending
}