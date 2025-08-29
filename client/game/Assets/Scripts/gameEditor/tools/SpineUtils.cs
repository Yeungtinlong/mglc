using System.IO;
using System.Threading.Tasks;
using ShineEditor;
using ShineEngine;
using Spine.Unity;
using UnityEditor;
using UnityEngine;

public class SpineUtils
{
    [MenuItem("Shine/boxhero2/生成spine对应的GameObject")]
    private static async void resetSpineData()
    {
        string folderPath = FileUtils.fixPath(ShineToolGlobal.assetSourceStr + "/generated/spine");
        string outPath = FileUtils.fixPath(ShineToolGlobal.assetSourceStr + "/generated/unit");
        FileUtils.clearDir(outPath);
        Ctrl.log("清空旧预制体： " + outPath);

        string[] spineAssets = FileUtils.getFileList(folderPath, "asset");
        foreach (var spineAsset in spineAssets)
        {
            SkeletonDataAsset skeletonDataAsset = AssetDatabase.LoadAssetAtPath<SkeletonDataAsset>(spineAsset);
            if (skeletonDataAsset != null)
            {
                if (skeletonDataAsset.atlasAssets.Length > 1)
                {
                    Ctrl.errorLog("[出现多个纹理] 注意动画大小:" + spineAsset);
                }
                for (int index = 0; index < skeletonDataAsset.atlasAssets.Length; index++) {
                    var atlasAssets = skeletonDataAsset.atlasAssets[index];
                    foreach (var mat in atlasAssets.Materials) {
                        string materialPath = folderPath + "/" + mat.name + ".mat";
                        Ctrl.log("[更新修改材质Shader到 Spine/Skeleton Fill] " + materialPath);
                        Material material = AssetDatabase.LoadAssetAtPath(materialPath, typeof(Material)) as Material;
                        material.shader = Shader.Find("Spine/Skeleton Fill");
                    }
                }

                string tmpSpineAsset = spineAsset.Replace("_SkeletonData", "");
                GameObject gameObject = new GameObject(FileUtils.getFileNameWithoutEx(tmpSpineAsset));
                SkeletonAnimation skeletonAnimation = gameObject.AddComponent<SkeletonAnimation>();
                skeletonAnimation.skeletonDataAsset = skeletonDataAsset;
                PrefabUtility.SaveAsPrefabAsset(gameObject,outPath + "/" + gameObject.name + ".prefab");
                await Task.Delay(1);
                Ctrl.log("[生成Spine对应预制体] " + outPath + "/" + gameObject.name + ".prefab");
                GameObject.DestroyImmediate(gameObject);
            }
        }
        AssetDatabase.SaveAssets();
    }

    [MenuItem("Shine/boxhero2/导出Spine工程")]
    public static void exportSpine()
    {
        string path = EditorUtility.OpenFolderPanel("选择Spine工程所在目录", "../../../", "");
        if (string.IsNullOrEmpty(path))
            return;
        exportFont(path);
    }
    
    private static void exportFont(string targetPath)
    {
        if(Application.platform==RuntimePlatform.OSXEditor)
        {
            ToolFileUtils.toExecuteEx("../../tools/spineTools/exportSpine.sh",true, targetPath);
        }
        else if(Application.platform==RuntimePlatform.WindowsEditor)
        {
            // ToolFileUtils.toExecuteEx("../../tools/font/fontExport_win.sh",true,targetPath);
            Ctrl.errorLog("站不支持此工具");
        }
    }
}