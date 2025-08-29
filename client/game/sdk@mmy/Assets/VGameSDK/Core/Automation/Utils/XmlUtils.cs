using System;
using System.IO;
using System.Text;
using System.Xml;

namespace ByteDance.Union
{
    public static class XmlUtils
    {
        // 创建xml文件
        public static XmlDocument CreateConfigXml(string filePath, string rootElement)
        {
            var xml = new XmlDocument();

            // 文件声明暂时写死，后面有其他声明在做扩展 
            var xmlDeclaration = xml.CreateXmlDeclaration("1.0", "utf-8", null);
            xml.AppendChild(xmlDeclaration);
            var xmlElement = xml.CreateElement(rootElement);
            xmlElement.SetAttribute("xmlns:tools", "http://schemas.android.com/tools");
            xml.AppendChild(xmlElement);
            XmlWriteToFile(xml, filePath);
            return xml;
        }

        // 将key、value，写入到xml文件中
        public static void InsertKeyValue(string k, object v, string filePath, XmlDocument xmlDocument,
            string rootNode)
        {
            if (k == null || v == null)
            {
                // ignore key or value is null.
                return;
            }

            if (v is string[] strArray)
            {
                if (strArray.Length == 0)
                {
                    // ignore empty array
                    return;
                }
            }

            // 读取xml的配置对象
            var xmlReaderSettings = new XmlReaderSettings();

            // 忽略空行
            xmlReaderSettings.IgnoreWhitespace = true;

            // 忽略文档中的注释
            xmlReaderSettings.IgnoreComments = true;

            // xml读取类
            var xmlReader = XmlReader.Create(filePath, xmlReaderSettings);

            xmlDocument.Load(xmlReader);

            // 选择xml中的特定节点
            var selectSingleNode = xmlDocument.SelectSingleNode(rootNode);

            // 先处理xml中的数据
            if (selectSingleNode != null)
            {
                var xmlNodeList = selectSingleNode.ChildNodes;

                // 是否已经替换过value
                var isReplaceValue = false;

                // 检查是否已经有对应的key-value，如果有的话，直接替换
                foreach (XmlElement xmlElement in xmlNodeList)
                {
                    if (xmlElement.GetAttribute("name") == k)
                    {
                        if (v is string[] stringArray)
                        {
                            xmlElement.RemoveAll();
                            xmlElement.SetAttribute("name", k);
                            // 处理string 数组类型的value
                            InsertStringArrayValue(xmlDocument, xmlElement, stringArray);
                        }
                        else
                        {
                            // 处理普通数据类型
                            xmlElement.InnerText = ValueToString(v);
                        }

                        isReplaceValue = true;
                        break;
                    }
                }

                // 没有找到节点，则创建节点，添加进去
                if (!isReplaceValue)
                {
                    var element = GetXmlElementByValueType(xmlDocument, v);

                    if (v is string[] stringArray)
                    {
                        // 先移除所有子节点
                        element.RemoveAll();
                        element.SetAttribute("name", k);
                        // 处理string类型数组的value
                        InsertStringArrayValue(xmlDocument, element, stringArray);
                    }
                    else
                    {
                        element.SetAttribute("name", k);
                        // 处理普通string类型文本
                        element.InnerText = ValueToString(v);
                    }

                    selectSingleNode.AppendChild(element);
                }
            }

            xmlReader.Close();

            XmlWriteToFile(xmlDocument, filePath);
        }

        /// <summary>
        /// 插入字符串数组类型的值.
        /// </summary>
        /// <param name="xmlDocument">xmlDocument</param>
        /// <param name="xmlElement">数组中的值对应的父节点元素.</param>
        /// <param name="insertValue">需要插入的数组值.</param>
        private static void InsertStringArrayValue(XmlDocument xmlDocument, XmlElement xmlElement, string[] insertValue)
        {
            if (insertValue == null || insertValue.Length == 0)
            {
                return;
            }

            // 把需要插入的元素全部插入到节点中
            foreach (var v in insertValue)
            {
                var element = xmlDocument.CreateElement("item");
                if (!string.IsNullOrEmpty(v))
                {
                    element.InnerText = v;
                    xmlElement.AppendChild(element);
                }
            }
        }

        // 根据插入的数据类型，创建不同的节点类型
        private static XmlElement GetXmlElementByValueType(XmlDocument xml, object v)
        {
            XmlElement element;
            if (v is bool)
            {
                element = xml.CreateElement("bool");
            }
            else if (v is string)
            {
                element = xml.CreateElement("string");
            }
            else if (v is int)
            {
                element = xml.CreateElement("integer");
            }
            else if (v is Enum)
            {
                element = xml.CreateElement("integer");
            }
            else if (v is string[])
            {
                element = xml.CreateElement("string-array");
            }
            else
            {
                throw new ArgumentException("please add filed type support...");
            }

            return element;
        }

        // xml写入到文件中
        private static void XmlWriteToFile(XmlDocument xmlDocument, string filePath)
        {
            // 内存中保存的流
            var memoryStream = new MemoryStream();

            // 文本写入对象 
            var xmlWriter = new XmlTextWriter(memoryStream, Encoding.UTF8);
            xmlWriter.Indentation = 4;
            xmlWriter.Formatting = Formatting.Indented;

            // 文档内容写入到写入对象中
            xmlDocument.WriteContentTo(xmlWriter);
            xmlWriter.Close();

            File.WriteAllBytes(filePath, memoryStream.ToArray());
            memoryStream.Dispose();
        }

        // value值转化成字符串
        private static string ValueToString(object v)
        {
            if (v is Enum)
            {
                // ReSharper disable once PossibleInvalidCastException
                return ((int) v).ToString();
            }

            return v is bool ? v.ToString().ToLower() : v.ToString();
        }
    }
}