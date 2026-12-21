using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace UltimateMathsAdventure.Editor
{
    public static class FirstPlayableDistrictBuilder
    {
        public const string ScenePath="Assets/_Project/Scenes/AsempaDistrict_Blockout.unity";

        [MenuItem("Ultimate Maths Adventure/Build First Playable District Blockout")]
        public static void Build()
        {
            UrpProjectSetup.EnsureConfigured();
            System.IO.Directory.CreateDirectory("Assets/_Project/Scenes");
            Scene scene=EditorSceneManager.NewScene(NewSceneSetup.EmptyScene,NewSceneMode.Single);
            scene.name="AsempaDistrict_Blockout";
            GameObject clock=new GameObject("WorldClock"); clock.AddComponent<WorldClock>();
            RenderSettings.ambientLight=new Color(0.62f,0.66f,0.72f);
            GameObject sun=new GameObject("Sun"); Light light=sun.AddComponent<Light>(); light.type=LightType.Directional; light.intensity=1.15f; sun.transform.rotation=Quaternion.Euler(48f,-32f,0f);

            CreatePrimitive("District Ground",PrimitiveType.Plane,new Vector3(0,-0.12f,0),new Vector3(12,1,12),new Color(0.34f,0.48f,0.28f));
            CreatePrimitive("Welcome Square",PrimitiveType.Cube,new Vector3(0,0.03f,0),new Vector3(9,0.12f,8),new Color(0.72f,0.67f,0.52f));
            CreateBuilding("Asempa Basic School",new Vector3(0,1,18),new Vector3(12,2,7),new Color(0.82f,0.72f,0.49f));
            CreateBuilding("Market Hall",new Vector3(18,1,0),new Vector3(10,2,9),new Color(0.68f,0.48f,0.30f));
            CreateBuilding("Community Clinic",new Vector3(-18,1,0),new Vector3(8,2,7),new Color(0.75f,0.78f,0.73f));
            CreateBuilding("Builders Yard",new Vector3(0,1,-19),new Vector3(10,2,8),new Color(0.57f,0.55f,0.49f));
            CreateBuilding("Farm Store",new Vector3(28,1,-20),new Vector3(7,2,7),new Color(0.55f,0.42f,0.25f));
            for(int i=0;i<7;i++)
            {
                CreatePrimitive("Market Stall "+(i+1),PrimitiveType.Cube,new Vector3(14+i*2.1f,0.75f,7),new Vector3(1.7f,1.5f,1.4f),new Color(0.76f,0.39f,0.22f));
            }
            for(int i=0;i<24;i++)
            {
                float x=Mathf.Cos(i*0.72f)*39f, z=Mathf.Sin(i*0.72f)*32f;
                CreatePrimitive("District Tree "+i,PrimitiveType.Cylinder,new Vector3(x,1.2f,z),new Vector3(0.55f,2.4f,0.55f),new Color(0.20f,0.38f,0.19f));
            }

            GameObject player=GameObject.CreatePrimitive(PrimitiveType.Capsule);
            player.name="Player"; player.transform.position=new Vector3(0,1, -5);
            player.GetComponent<Renderer>().sharedMaterial=MakeMaterial(new Color(0.16f,0.38f,0.78f));
            Object.DestroyImmediate(player.GetComponent<CapsuleCollider>());
            CharacterController cc=player.AddComponent<CharacterController>(); cc.height=1.8f; cc.radius=0.38f; cc.center=new Vector3(0,0.9f,0);
            player.AddComponent<ThirdPersonPlayerController>();

            GameObject cameraObject=new GameObject("Main Camera"); cameraObject.tag="MainCamera";
            Camera cam=cameraObject.AddComponent<Camera>(); cam.fieldOfView=62; cam.nearClipPlane=0.1f; cam.farClipPlane=180;
            cameraObject.AddComponent<AudioListener>();
            ThirdPersonCameraRig rig=cameraObject.AddComponent<ThirdPersonCameraRig>(); rig.SetTarget(player.transform);

            Vector3[] anchors={new Vector3(-4,1,2),new Vector3(2,1,3),new Vector3(14,1,-2),new Vector3(20,1,3),new Vector3(-18,1,3),new Vector3(2,1,19),new Vector3(25,1,-20),new Vector3(0,1,-19)};
            for(int i=0;i<NpcRosterCatalog.All.Length;i++)
            {
                NpcDefinition data=NpcRosterCatalog.All[i];
                GameObject npc=GameObject.CreatePrimitive(PrimitiveType.Capsule);
                npc.name=data.id+"_"+data.fullName;
                Vector3 home=anchors[i%anchors.Length]+new Vector3((i/anchors.Length)*1.5f,0,0);
                Vector3 work=home+new Vector3((i%2==0?1:-1)*4f,0,3f);
                npc.transform.position=home;
                npc.GetComponent<Renderer>().sharedMaterial=MakeMaterial(i%3==0?new Color(0.75f,0.35f,0.22f):i%3==1?new Color(0.22f,0.48f,0.36f):new Color(0.84f,0.68f,0.42f));
                NpcScheduleAgent agent=npc.AddComponent<NpcScheduleAgent>();
                agent.Configure(data.id,data.fullName,home,work,data.workStart,data.workEnd);
            }

            GameObject marketActivity=CreatePrimitive("Market Maths Activity",PrimitiveType.Cube,new Vector3(10,0.8f,5),new Vector3(1.5f,1.6f,1.5f),new Color(0.95f,0.72f,0.18f));
            Interactable interact=marketActivity.AddComponent<Interactable>();
            SerializedObject so=new SerializedObject(interact);
            so.FindProperty("displayName").stringValue="Market Stall Challenge";
            so.FindProperty("description").stringValue="Mansa is arranging fruit baskets for the market.";
            so.FindProperty("challenge").stringValue="If 4 baskets contain 6 oranges each, how many oranges are there altogether? Press E or TALK to inspect the activity.";
            so.ApplyModifiedProperties();

            EditorSceneManager.SaveScene(scene,ScenePath);
            EditorBuildSettings.scenes=new[]{new EditorBuildSettingsScene(ScenePath,true)};
            Debug.Log("Created Asempa District blockout with player, camera, 30 schedule-driven NPC placeholders and a maths activity. This is a greybox prototype, not final art.");
        }

        private static void CreateBuilding(string name,Vector3 position,Vector3 scale,Color color)
        {
            GameObject go=CreatePrimitive(name,PrimitiveType.Cube,position,scale,color);
            CreatePrimitive(name+" Roof",PrimitiveType.Cube,position+Vector3.up*1.25f,new Vector3(scale.x*1.08f,0.5f,scale.z*1.08f),new Color(0.30f,0.22f,0.17f));
        }
        private static GameObject CreatePrimitive(string name,PrimitiveType type,Vector3 position,Vector3 scale,Color color)
        {
            GameObject go=GameObject.CreatePrimitive(type); go.name=name; go.transform.position=position; go.transform.localScale=scale;
            go.GetComponent<Renderer>().sharedMaterial=MakeMaterial(color); return go;
        }
        private static Material MakeMaterial(Color color)
        {
            Shader shader=Shader.Find("Universal Render Pipeline/Lit");
            if(shader==null) shader=Shader.Find("Standard");
            Material material=new Material(shader); material.color=color; return material;
        }
    }
}
