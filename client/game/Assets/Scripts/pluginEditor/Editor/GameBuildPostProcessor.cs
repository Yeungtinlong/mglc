//
// Copyright (c) 2017 eppz! mobile, Gergely Borbás (SP)
//
// http://www.twitter.com/_eppz
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED,
// INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A
// PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
// HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF
// CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE
// OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
//

using System.IO;
using ShineEngine;
using UnityEngine;
using UnityEditor;
using UnityEditor.Callbacks;
using UnityEditor.iOS.Xcode;


public class GameBuildPostProcessor
{
    [PostProcessBuildAttribute(100)]
    public static void OnPostProcessBuild(BuildTarget target, string path)
    {
        if (target == BuildTarget.iOS)
        {
            FixPlist(target, path);
        } 
    }

    static void FixPlist(BuildTarget target, string path)
    {
        string _plistPath = path + "/Info.plist";
        PlistDocument _plist = new PlistDocument();
        _plist.ReadFromString(File.ReadAllText(_plistPath));
        PlistElementDict _rootDic = _plist.root;

        //中文设置

#if SHINE_CHANNEL_APPSTORE
        Ctrl.log("[build] 设置项目中文 xcode");
        _rootDic.SetString("CFBundleDevelopmentRegion", "zh_CN");
#endif

        //taptap设置
        // Ctrl.log("[build] 添加 taptap 跳转信息到 xcode");
        // PlistElementArray peArr = _rootDic.CreateArray("CFBundleURLTypes");
        // PlistElementDict ped = peArr.AddDict();
        // ped.SetString("CFBundleTypeRole", "Editor");
        // ped.SetString("CFBundleURLName", "taptap");
        // var CFBundleURLSchemes = ped.CreateArray("CFBundleURLSchemes");
        // CFBundleURLSchemes.AddString("ttI9AvPdpt6jc06ucM6F");
        //
        // var LSApplicationQueriesSchemes = _rootDic.CreateArray("LSApplicationQueriesSchemes");
        // LSApplicationQueriesSchemes.AddString("tapiosdk");
        // LSApplicationQueriesSchemes.AddString("tapsdk");

        File.WriteAllText(_plistPath, _plist.WriteToString());
    }
}