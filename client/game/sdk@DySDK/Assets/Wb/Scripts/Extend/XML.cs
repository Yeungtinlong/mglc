
using System;
using System.Collections.Generic;
using System.Xml;
using UnityEngine;

// 示例
// Debug.Log("Xml = "+ Wb.Extend.XML.GetDoc("GameConfig.xml").Get("root").Get("vivo").Get("serve").asString);
// Debug.Log("Xml = "+ Wb.Extend.XML.GetDoc("GameConfig.xml").Get("root").Get("vivo").Get("more")?.asInt);
// Debug.Log("Xml = "+ Wb.Extend.XML.GetDoc("GameConfig.xml").Get("root/vivo/more")?.asInt);
// Debug.Log("Xml = "+ Wb.Extend.XML.GetDoc("GameConfig.xml").Get(@"root/vivo/more")?.asInt);
// Debug.Log("Xml = "+ Wb.Extend.XML.Get("GameConfig.xml", "root/vivo/more")?.asInt);
// Debug.Log("Xml = "+ Wb.Extend.XML.Get("GameConfig.xml", "root\\vivo\\more")?.asInt);

namespace Wb.Extend
{
    public static class XML
    {
        static char[] PATH_SEPARATORS = { '/', '\\' };
        static Dictionary<string, Doc> docs = new Dictionary<string, Doc>();

        public static Doc GetDoc(string filePath)
        {
            if (string.IsNullOrEmpty(filePath) || filePath.Trim().Length == 0)
            {
                return null;
            }
            Doc doc;
            if (docs.TryGetValue(filePath, out doc))
            {
                return doc;
            }
            Debug.Log("@@@@ Read xml file " + filePath);
            string xml = Wb.CoreManager.Instance.getAssetsFileData(filePath);
            if (xml.Length > 0)
            {
                XmlDocument xmlDoc = new XmlDocument();
                xmlDoc.LoadXml(xml);
                docs[filePath] = new Doc(xmlDoc);
            }
            else
            {
                docs[filePath] = null;
            }
            return docs[filePath];
        }

        public static Node Get(string filePath, string nodePath)
        {
            var doc = GetDoc(filePath);
            if (doc != null)
            {
                return doc.Get(nodePath);
            }
            return null;
        }

        public class Doc
        {
            XmlDocument xmlDoc;

            Dictionary<string, Node> nodes;

            public Doc(XmlDocument doc)
            {
                xmlDoc = doc;
            }
            public Node Get(string nodeNamePath)
            {
                if (string.IsNullOrEmpty(nodeNamePath) || nodeNamePath.Trim().Length == 0)
                {
                    return null;
                }

                var paths = nodeNamePath.Split(PATH_SEPARATORS, 2);
                Node node = getNode(paths[0]);
                if (node != null && paths.Length > 1)
                {
                    return node.Get(paths[1]);
                }
                return node;
            }
            Node getNode(string nodeName)
            {
                if (nodes == null)
                {
                    nodes = new Dictionary<string, Node>();
                    if (xmlDoc != null)
                    {
                        XmlElement node;
                        foreach (var child in xmlDoc.ChildNodes)
                        {
                            if (child is XmlElement)
                            {
                                node = child as XmlElement;
                                nodes[node.Name] = new Node(node);
                            }
                        }
                    }
                }
                Node val;
                if (nodes.TryGetValue(nodeName, out val))
                {
                    return val;
                }
                return null;
            }
        }
        public class Node
        {
            /// <summary>
            /// 节点
            /// </summary>
            XmlElement xmlNode;
            XmlAttribute xmlAttr;

            Dictionary<string, Node> childNodes;

            public Node(XmlElement node)
            {
                xmlNode = node;
            }
            public Node(XmlAttribute attr)
            {
                xmlAttr = attr;
            }

            /// <summary>
            /// 获取子节点
            /// </summary>
            /// <param name="nodeNamePath"></param>
            /// <returns></returns>
            public Node Get(string nodeNamePath)
            {
                if (string.IsNullOrEmpty(nodeNamePath) || nodeNamePath.Trim().Length == 0)
                {
                    return null;
                }

                var paths = nodeNamePath.Split(PATH_SEPARATORS);
                Node node = getNode(paths[0]);
                for (int i = 1; i < paths.Length && node != null; i++)
                {
                    node = node.getNode(paths[i]);
                }
                return node;
            }
            Node getNode(string nodeName)
            {
                if (childNodes == null)
                {
                    childNodes = new Dictionary<string, Node>();
                    if (xmlNode != null)
                    {
                        if (xmlNode.HasChildNodes)
                        {
                            XmlElement node;
                            foreach (var child in xmlNode.ChildNodes)
                            {
                                if (child is XmlElement)
                                {
                                    node = child as XmlElement;
                                    childNodes[node.Name] = new Node(node);
                                }
                            }
                        }
                        if (xmlNode.HasAttributes)
                        {
                            foreach (XmlAttribute att in xmlNode.Attributes)
                            {
                                childNodes[att.Name] = new Node(att);
                            }
                        }
                    }
                }
                Node val;
                if (childNodes.TryGetValue(nodeName, out val))
                {
                    return val;
                }
                return null;
            }
            public string asString()
            {
                return xmlNode != null ? xmlNode.InnerText : (xmlAttr != null ? xmlAttr.Value : null);
            }
            public bool asBool()
            {
                bool val;
                return bool.TryParse(asString(), out val) ? val : false;
            }
            public float asFloat()
            {
                float val;
                return float.TryParse(asString(), out val) ? val : 0;
            }
            public double asDouble()
            {
                double val;
                return double.TryParse(asString(), out val) ? val : 0;
            }
            public int asInt()
            {
                int val;
                return int.TryParse(asString(), out val) ? val : 0;
            }
            public uint asUInt()
            {
                uint val;
                return uint.TryParse(asString(), out val) ? val : 0;
            }
            public long asLong()
            {
                long val;
                return long.TryParse(asString(), out val) ? val : 0;
            }
            public ulong asULong()
            {
                ulong val;
                return ulong.TryParse(asString(), out val) ? val : 0;
            }
            public short asShort()
            {
                short val;
                return short.TryParse(asString(), out val) ? val : default(short);
            }
            public ushort asUShort()
            {
                ushort val;
                return ushort.TryParse(asString(), out val) ? val : default(ushort);
            }
            public byte asByte()
            {
                byte val;
                return byte.TryParse(asString(), out val) ? val : default(byte);
            }
            public DateTime asDateTime()
            {
                DateTime val;
                return DateTime.TryParse(asString(), out val) ? val : new DateTime();
            }
            public TimeSpan asTimeSpan()
            {
                TimeSpan val;
                return TimeSpan.TryParse(asString(), out val) ? val : new TimeSpan();
            }
        }
    }
}


