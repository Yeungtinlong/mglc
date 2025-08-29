namespace ByteDance.Union
{
    public class VInitSuccessInfo
    {
        /// <summary>
        /// 设备id
        /// </summary>
        public string DeviceID;

        /// <summary>
        /// 安装id,用来标识一次安装的id
        /// </summary>
        public string InstallID;

        /// <summary>
        /// SSId，注册服务维护的Id，针对于账号系统，用来标识一个设备多个用户，一个用户多个设备的唯一性.
        /// </summary>
        public string SsID;

        /// <summary>
        /// UserUniqueID,账号体系内的用户标识，默认采用did填充，即认为一个设备一个用户.
        /// </summary>
        public string UserUniqueID;
    }
}