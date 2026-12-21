using System;
using System.IO;
using UnityEngine;

namespace UltimateMathsAdventure
{
    [Serializable] public sealed class LocalGameSave
    {
        public int schemaVersion=1;
        public string profileName="Learner";
        public float playerX,playerY,playerZ;
        public string[] completedActivities=Array.Empty<string>();
    }

    public static class LocalSaveService
    {
        private static string SavePath => Path.Combine(Application.persistentDataPath,"asempadistrict-save.json");
        public static void Save(Transform player,string profileName)
        {
            if(player==null) throw new ArgumentNullException(nameof(player));
            LocalGameSave save=new LocalGameSave { profileName=profileName, playerX=player.position.x, playerY=player.position.y, playerZ=player.position.z };
            string json=JsonUtility.ToJson(save,true);
            string temp=SavePath+".tmp";
            File.WriteAllText(temp,json);
            if(File.Exists(SavePath)) File.Delete(SavePath);
            File.Move(temp,SavePath);
        }
        public static bool TryLoad(out LocalGameSave save)
        {
            save=null;
            if(!File.Exists(SavePath)) return false;
            try { save=JsonUtility.FromJson<LocalGameSave>(File.ReadAllText(SavePath)); return save!=null && save.schemaVersion==1; }
            catch(Exception ex) { Debug.LogError("Save could not be read: "+ex.Message); return false; }
        }
    }
}
