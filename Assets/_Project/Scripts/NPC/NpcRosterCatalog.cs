using System;
using UnityEngine;

namespace UltimateMathsAdventure
{
    [Serializable]
    public sealed class NpcDefinition
    {
        public string id, fullName, occupation, homeLocation, workLocation;
        public float workStart, workEnd;
        public NpcDefinition(string id,string name,string job,string home,string work,float start,float end)
        { this.id=id; fullName=name; occupation=job; homeLocation=home; workLocation=work; workStart=start; workEnd=end; }
    }

    public static class NpcRosterCatalog
    {
        // Canonical named cast for the first district. Coordinates are blockout anchors, refined during world art production.
        public static readonly NpcDefinition[] All =
        {
            new NpcDefinition("N01","Ama Serwaa","Community guide","Welcome Square home","Welcome Square",8,18),
            new NpcDefinition("N02","Mr. Kofi Mensah","Headteacher","Residential Crescent","Asempa Basic School",7,17),
            new NpcDefinition("N03","Esi Owusu","Mathematics teacher","Residential Crescent","Asempa Basic School",8,16),
            new NpcDefinition("N04","Kojo Antwi","Environment teacher","Residential Crescent","School and Riverwalk",8,16),
            new NpcDefinition("N05","Abena Boateng","School librarian","Residential Crescent","School Library",8,16),
            new NpcDefinition("N06","Yaw Asare","School caretaker","Residential Crescent","School Grounds",6,17),
            new NpcDefinition("N07","Akosua Frimpong","Canteen owner","Residential Crescent","School Canteen",7,16),
            new NpcDefinition("N08","Nana Kwame","Student and football captain","Residential Crescent","School and Sports Park",8,17),
            new NpcDefinition("N09","Adjoa Nyarko","Student and art-club organizer","Residential Crescent","School Art Room",8,17),
            new NpcDefinition("N10","Mr. Daniel Ofori","Market coordinator","Residential Crescent","Market Office",7,17),
            new NpcDefinition("N11","Mansa Quaye","Fruit and vegetable seller","Residential Crescent","Market Stall A",7,17),
            new NpcDefinition("N12","Kwesi Badu","Provisions shopkeeper","Residential Crescent","Market Stall B",7,18),
            new NpcDefinition("N13","Efua Sarpong","Cloth and craft seller","Residential Crescent","Market Stall C",8,17),
            new NpcDefinition("N14","Ibrahim Sule","Measurement attendant","Residential Crescent","Market Weighing Point",7,16),
            new NpcDefinition("N15","Akua Danso","Market storekeeper","Residential Crescent","Market Storage",7,17),
            new NpcDefinition("N16","Kwaku Frimpong","Trotro driver","Transport Junction","Transport Route",6,18),
            new NpcDefinition("N17","Maame Yaa","Taxi driver","Transport Junction","Taxi Stand",7,17),
            new NpcDefinition("N18","Seth Agyeman","School bus driver","Transport Junction","School Route",6,17),
            new NpcDefinition("N19","Linda Appiah","Transport dispatcher","Transport Junction","Junction Kiosk",6,17),
            new NpcDefinition("N20","Yaw Boateng","Farmer","Greenfield Farm","Farm Plots",6,17),
            new NpcDefinition("N21","Abena Kusi","Irrigation coordinator","Greenfield Farm","Irrigation Channel",7,17),
            new NpcDefinition("N22","Michael Tetteh","Produce delivery coordinator","Greenfield Farm","Farm Depot",7,16),
            new NpcDefinition("N23","Josephine Addo","Builder and site supervisor","Residential Crescent","Builders Yard",7,17),
            new NpcDefinition("N24","Daniel Koomson","Carpenter","Residential Crescent","Builders Workshop",8,17),
            new NpcDefinition("N25","Mary Amponsah","Sports coach","Residential Crescent","Sports Park",6,18),
            new NpcDefinition("N26","Emmanuel Osei","Scorekeeper and equipment steward","Residential Crescent","Sports Park",8,17),
            new NpcDefinition("N27","Nurse Akua Mensimah","Community health educator","Residential Crescent","Community Clinic",8,17),
            new NpcDefinition("N28","Peter Nartey","Community project coordinator","Residential Crescent","Help Centre",8,17),
            new NpcDefinition("N29","Afia Sika","Nature volunteer","Riverwalk","Riverwalk",7,17),
            new NpcDefinition("N30","Uncle Yaw","Repair and bicycle shop owner","Residential Crescent","Bicycle Shop",8,17)
        };
    }
}
