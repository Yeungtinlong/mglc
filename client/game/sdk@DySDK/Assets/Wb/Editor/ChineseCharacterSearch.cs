using System;
using UnityEngine;
using UnityEditor;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;

public class ChineseCharacterSearch : EditorWindow
{
    private string fileExtensions = ".txt,.csv,.json,.cs,.asset,.prefab,.unity";
    // private string fileExtensions = ".txt,.csv";
    private string folderPath = "";
    private string outputPath = "";
    private bool splitSmallFile = true;
    // private string maxCharacters = "6500";
    private const int maxChars = 6400;

    [MenuItem("Wb/收集中文字符")]
    public static void ShowWindow()
    {
        EditorWindow.GetWindow(typeof(ChineseCharacterSearch));
    }

    private void OnGUI()
    {
        GUILayout.Label("Chinese Character Search", EditorStyles.boldLabel);
        fileExtensions = EditorGUILayout.TextField("Extensions(逗号分隔): ", fileExtensions);
        splitSmallFile = EditorGUILayout.Toggle("是否分隔小文件", splitSmallFile);
        // maxCharacters = EditorGUILayout.TextField("单个文件字符数", maxCharacters);

        if (GUILayout.Button("Select Folder"))
        {
            folderPath = EditorUtility.OpenFolderPanel("Select Project Folder", "", "");
        }

        EditorGUILayout.LabelField("Folder Path: ", folderPath);

        if (GUILayout.Button("Select Output Folder"))
        {
            // outputPath = EditorUtility.SaveFilePanel("Select Output File", "", "", "");
            outputPath = EditorUtility.OpenFolderPanel("Select Output Folder", "", "");
        }

        EditorGUILayout.LabelField("Output Path: ", outputPath);

        if (GUILayout.Button("Search"))
        {
            SearchChineseCharacters();
        }
    }

    private void SearchChineseCharacters()
    {
        if (string.IsNullOrEmpty(folderPath) || string.IsNullOrEmpty(fileExtensions) || string.IsNullOrEmpty(outputPath))
        {
            Debug.LogError("Folder path, file extensions, and output path cannot be empty");
            return;
        }

        string[] extensions = fileExtensions.Split(',');
        string[] files = GetFilesWithExtensions(folderPath, extensions, SearchOption.AllDirectories);
        string outputFile = outputPath + "\\output.txt";

        using (StreamWriter writer = new StreamWriter(outputFile))
        {
            foreach (string filePath in files)
            {
                string content = File.ReadAllText(filePath);
                string chineseCharacters = Regex.Replace(content, @"[^\u4e00-\u9fff]", ""); // 使用正则表达式匹配中文字符
                if (!string.IsNullOrEmpty(chineseCharacters))
                {
                    writer.WriteLine("File: " + filePath);
                    if (chineseCharacters.Length <= maxChars)
                    {
                        writer.WriteLine(chineseCharacters);
                    }
                    else
                    {
                        for (int i = 0; i < chineseCharacters.Length; i += maxChars)
                        {
                            int len = Math.Min(maxChars, chineseCharacters.Length - i);
                            string str = chineseCharacters.Substring(i, len);
                            writer.WriteLine(str);
                        }
                    }
                }
            }
        }

        Debug.Log("Search completed. Results saved to " + outputFile);

        if (splitSmallFile)
        {
            // int maxChars = 6500;
            // if (!int.TryParse(maxCharacters, out maxChars))
            // {
                // maxChars = 6500;
            // }
            SplitTextFile(outputFile, maxChars);
        }
    }
    
    private void SplitTextFile(string filePath, int maxChars)
    {
        string directory = Path.GetDirectoryName(filePath);
        string fileName = Path.GetFileNameWithoutExtension(filePath);
        string fileExtension = Path.GetExtension(filePath);

        using (StreamReader reader = new StreamReader(filePath))
        {
            int fileCount = 0;
            int charactersWritten = 0;
            char[] buffer = new char[maxChars];

            while (!reader.EndOfStream)
            {
                string newFilePath = Path.Combine(directory, $"{fileName}_{fileCount}{fileExtension}");
                using (StreamWriter writer = new StreamWriter(newFilePath))
                {
                    int bytesRead = reader.Read(buffer, 0, maxChars);
                    writer.Write(buffer, 0, bytesRead);
                    charactersWritten += bytesRead;
                }

                fileCount++;
            }
        }

        Debug.Log("Text file split completed.");
    }

    private string[] GetFilesWithExtensions(string folderPath, string[] extensions, SearchOption searchOption)
    {
        string[] files = Directory.GetFiles(folderPath, "*.*", searchOption);
        files = FilterFilesByExtensions(files, extensions);
        return files;
    }

    private string[] FilterFilesByExtensions(string[] files, string[] extensions)
    {
        return files.Where(file => extensions.Any(ext => file.EndsWith(ext.Trim()))).ToArray();
    }
}