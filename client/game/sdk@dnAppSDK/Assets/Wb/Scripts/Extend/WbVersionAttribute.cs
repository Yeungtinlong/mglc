using System;

namespace Wb
{
    [AttributeUsage(AttributeTargets.All, AllowMultiple = false, Inherited = true)]
    public class WbVersionAttribute : Attribute
    {
        public WbVersionAttribute() { }

        public string MinDNAndroidVersion { get; set; }
        public double MinAndroidOSVersion { get; set; }
        public string WebGLMethod { get; set; }
        public bool IsSupportWebGL { get; set; }
    }
}
