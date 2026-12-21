using System.IO;
using UnityEditor;
using UnityEditor.Build.Reporting;
using UnityEngine;

namespace UltimateMathsAdventure.Editor
{
    public static class AndroidBuild
    {
        public static void BuildAndroidPrototype()
        {
            if(!File.Exists(FirstPlayableDistrictBuilder.ScenePath))
                FirstPlayableDistrictBuilder.Build();
            EditorBuildSettings.scenes=new[]{new EditorBuildSettingsScene(FirstPlayableDistrictBuilder.ScenePath,true)};
            EditorUserBuildSettings.SwitchActiveBuildTarget(BuildTargetGroup.Android,BuildTarget.Android);
            PlayerSettings.applicationIdentifier="com.ultimate.mathsadventure";
            PlayerSettings.productName="Ultimate Maths Adventure";
            PlayerSettings.bundleVersion="0.1.0";
            PlayerSettings.Android.bundleVersionCode=1;
            PlayerSettings.SetScriptingBackend(BuildTargetGroup.Android,ScriptingImplementation.IL2CPP);
            PlayerSettings.Android.targetArchitectures=AndroidArchitecture.ARM64;
            PlayerSettings.defaultInterfaceOrientation=UIOrientation.LandscapeLeft;
            string output=Path.GetFullPath("Builds/Android/UltimateMathsAdventure-Prototype.apk");
            Directory.CreateDirectory(Path.GetDirectoryName(output));
            BuildPlayerOptions options=new BuildPlayerOptions
            {
                scenes=new[]{FirstPlayableDistrictBuilder.ScenePath},
                locationPathName=output,
                target=BuildTarget.Android,
                options=BuildOptions.Development
            };
            BuildReport report=BuildPipeline.BuildPlayer(options);
            if(report.summary.result!=BuildResult.Succeeded)
                throw new System.Exception("Android prototype build failed: "+report.summary.result+"; errors="+report.summary.totalErrors);
            Debug.Log("Android prototype APK built: "+output+" ("+report.summary.totalSize+" bytes). This is a greybox development build.");
        }
    }
}
