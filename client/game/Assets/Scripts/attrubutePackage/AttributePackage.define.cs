public partial class AttributePackage
{
    /// <summary>
    /// 属性计算方式
    /// </summary>
    public class EnumAttributeCalculateType
    {
        public const int mulValue = 1; //乘改变当前值
        public const int addValue = 2; //加改变当前值
        public const int subValue = 3; //减改变当前值
        public const int mulMax = 4; //乘法最大值
        public const int addMax = 5; //加法最大值
        public const int equivalentMulValue = 6; //等价乘改变当前值
        public const int mulMin = 7; //乘法最小值
        public const int addMin = 8; //加法最小值


        public const int size = 9;
    }
    
    /// <summary>
    /// 属性叠加动作类型
    /// </summary>
    public class EnumAttributesAction {
        public const int ADD = 1; //加   
        public const int MUL = 2; //乘
        public const int MAX = 3; //修改最大值
        public const int MIN = 4; //修改最小值
    }
    
    /// <summary>
    /// 属性合并方式
    /// </summary>
    public class EnumAttributeMargeType
    {
        public const short add = 1;
        public const short max = 2;
        public const short min = 3;
    }
    
    /// <summary>
    /// 属性影响类型
    /// </summary>
    public class EnumAttributeOpposeMargeType
    {
        /// <summary>
        /// 对方影响自己
        /// </summary>
        public const short own = 1;
        
        /// <summary>
        /// 自己影响对方
        /// </summary>
        public const short other = 2;
        
        /// <summary>
        /// 双方互相影响
        /// </summary>
        public const short all = 3;
    }

    /// <summary>
    /// 默认行为容器长度
    /// </summary>
    public const int defaultActionLen = 10;
    
    /// <summary>
    /// 默认属性包记录容器长度
    /// </summary>
    public const int defaultRecordLen = 10;
}