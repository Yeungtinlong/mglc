namespace ByteDance.Union
{
    // 敏感词校验枚举
    public enum SensitiveWordsEnum : int
    {
        // 校验通过
        PASS = 1,

        // 校验不通过
        REJIECT = 2,

        // 未知
        UNKNOW = 3,
    }
}