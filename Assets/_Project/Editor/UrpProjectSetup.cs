using System;
using System.Linq;
using System.Reflection;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace UltimateMathsAdventure.Editor
{
    /// <summary>Creates and assigns a default URP asset using the factory exposed by the installed URP package.</summary>
    public static class UrpProjectSetup
    {
        private const string SettingsFolder="Assets/_Project/Settings";
        private const string RendererPath=SettingsFolder+"/Asempa_UniversalRenderer.asset";
        private const string PipelinePath=SettingsFolder+"/Asempa_URP.asset";

        public static void EnsureConfigured()
        {
            if(!AssetDatabase.IsValidFolder(SettingsFolder))
            {
                if(!AssetDatabase.IsValidFolder("Assets/_Project")) AssetDatabase.CreateFolder("Assets","_Project");
                AssetDatabase.CreateFolder("Assets/_Project","Settings");
            }

            RenderPipelineAsset pipeline=AssetDatabase.LoadAssetAtPath<RenderPipelineAsset>(PipelinePath);
            if(pipeline==null)
            {
                Type pipelineType=FindType("UnityEngine.Rendering.Universal.UniversalRenderPipelineAsset");
                Type rendererType=FindType("UnityEngine.Rendering.Universal.UniversalRendererData");
                if(pipelineType==null || rendererType==null)
                    throw new InvalidOperationException("URP package is installed but its pipeline/renderer types could not be loaded.");

                ScriptableObject renderer=AssetDatabase.LoadAssetAtPath<ScriptableObject>(RendererPath);
                if(renderer==null)
                {
                    renderer=ScriptableObject.CreateInstance(rendererType);
                    renderer.name="Asempa Universal Renderer";
                    AssetDatabase.CreateAsset(renderer,RendererPath);
                }

                MethodInfo factory=pipelineType.GetMethods(BindingFlags.Public|BindingFlags.Static)
                    .FirstOrDefault(m=>m.Name=="Create" && m.GetParameters().Length==1 &&
                        m.GetParameters()[0].ParameterType.IsAssignableFrom(rendererType));
                if(factory==null)
                    throw new InvalidOperationException("Installed URP version does not expose the expected UniversalRenderPipelineAsset.Create(renderer) factory.");

                pipeline=factory.Invoke(null,new object[]{renderer}) as RenderPipelineAsset;
                if(pipeline==null) throw new InvalidOperationException("URP pipeline asset factory returned null.");
                pipeline.name="Asempa URP";
                AssetDatabase.CreateAsset(pipeline,PipelinePath);
            }

            GraphicsSettings.defaultRenderPipeline=pipeline;
            int previous=QualitySettings.GetQualityLevel();
            try
            {
                for(int i=0;i<QualitySettings.names.Length;i++)
                {
                    QualitySettings.SetQualityLevel(i,false);
                    QualitySettings.renderPipeline=pipeline;
                }
            }
            finally { QualitySettings.SetQualityLevel(previous,false); }
            EditorUtility.SetDirty(pipeline);
            AssetDatabase.SaveAssets();
            Debug.Log("URP configured using "+AssetDatabase.GetAssetPath(pipeline));
        }

        private static Type FindType(string fullName)
        {
            foreach(Assembly assembly in AppDomain.CurrentDomain.GetAssemblies())
            {
                Type type=assembly.GetType(fullName,false);
                if(type!=null) return type;
            }
            return null;
        }
    }
}
