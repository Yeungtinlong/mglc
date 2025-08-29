using System;

namespace ByteDance.Union
{
    /// <summary>
    /// 反射帮助类.
    /// </summary>
    public static class ReflectionHelper
    {
        /// <summary>
        /// 调用单利中的方法.
        /// </summary>
        /// <param name="className">类名包含命名空间.</param>
        /// <param name="methodName">方法名.</param>
        /// <param name="singletonFieldName">单例字段名.</param>
        /// <param name="invokeResult"></param>
        public static void InvokeSingletonMethod(string className, string methodName,
            string singletonFieldName = "Instance", Action<bool> invokeResult = null)
        {
            try
            {
                var type = Type.GetType(className);
                if (type != null)
                {
                    if (type.BaseType != null)
                    {
                        var propertyInfo = type.BaseType.GetProperty(singletonFieldName);
                        if (propertyInfo != null)
                        {
                            var instance = propertyInfo.GetValue(null);
                            var methodInfo = type.GetMethod(methodName);
                            if (methodInfo != null)
                            {
                                methodInfo.Invoke(instance, null);
                                if (invokeResult != null)
                                {
                                    invokeResult.Invoke(true);
                                }
                                else
                                {
                                    Log.D("invokeResult is null  and invoke success...");
                                }

                                return;
                            }
                        }
                    }
                }

                // 反射调用失败.
                if (invokeResult != null)
                {
                    invokeResult.Invoke(false);
                }
                else
                {
                    Log.D("invokeResult is null and invoke fail...");
                }
            }
            catch (Exception e)
            {
                if (invokeResult != null)
                {
                    invokeResult.Invoke(false);
                }
                else
                {
                    Log.D("invokeResult is null and invoke fail...");
                }
            }
        }

        public static void InvokeStaticMethod(string className, string methodName, Action<bool> invokeResult = null)
        {
            try
            {
                var type = Type.GetType(className);
                if (type != null)
                {
                    var method = type.GetMethod(methodName, System.Reflection.BindingFlags.IgnoreCase
                                                    | System.Reflection.BindingFlags.NonPublic
                                                    | System.Reflection.BindingFlags.Static);
                    if (method != null)
                    {
                        method.Invoke(null, null);
                        invokeResult.Invoke(true);
                        return;
                    }
                }

                // 反射调用失败.
                if (invokeResult != null)
                {
                    invokeResult.Invoke(false);
                }
                else
                {
                    Log.D("invokeResult is null and invoke fail...");
                }
            }
            catch (Exception e)
            {
                if (invokeResult != null)
                {
                    invokeResult.Invoke(false);
                }
                else
                {
                    Log.D("invokeResult is null and invoke fail...");
                }
            }
        }
    }
}