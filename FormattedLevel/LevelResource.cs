using Godot;
using System;
using System.Text;

namespace FormattedLevel
{
    [GlobalClass]
    public partial class LevelResource : Resource, ILoadableResource
    {
        [Export] public byte startY;
        [Export] public byte goalY;
        [Export] public short goalX;
        [Export] public short timer;

        [Export] public short year;
        [Export] public sbyte month;
        [Export] public sbyte day;
        [Export] public sbyte hour;
        [Export] public sbyte minute;

        [Export] public AutoscrollSpeed autoscrollSpeed;
        [Export] public ClearConditionCategory clearConditionCategory;
        [Export] public ClearCondition clearCondition;
        [Export] public short clearConditionMagnitude;
        [Export] public GameVersion gameVersion;
        [Export] public GameStyle gameStyle;

        // level management 
        [Export] public string levelName = ""; // MAX 66 CHARS
        [Export] public string levelDescription = ""; // MAX 202 CHARS
        [Export] public int clearAttempts;
        [Export] public int clearTime;

        // subworlds
        [Export] SubworldResource overworld = new();
        [Export] SubworldResource subworld = new();

        // unknown garbage
        [Export] public int unknownGameVersion;
        [Export] public int unknownManagementFlags;
        [Export] public uint unknownCreationId;
        [Export] public long unknownUploadId;
        [Export] byte[] unknown1 = new byte[189];
        [Export] public byte unknown2;

        public void LoadFromStream(StreamPeer io)
        {
            startY = io.GetU8();
            goalY = io.GetU8();
            goalX = io.Get16();
            timer = io.Get16();
            clearConditionMagnitude = io.Get16();
            year = io.Get16();
            month = io.Get8();
            day = io.Get8();
            hour = io.Get8();
            minute = io.Get8();
            autoscrollSpeed = (AutoscrollSpeed)io.GetU8();
            clearConditionCategory = (ClearConditionCategory)io.GetU8();
            clearCondition = (ClearCondition)io.Get32();
            unknownGameVersion = io.Get32();
            unknownManagementFlags = io.Get32();
            clearAttempts = io.Get32();
            clearTime = io.Get32();
            unknownCreationId = io.GetU32();
            unknownUploadId = io.Get64();
            gameVersion = (GameVersion)io.Get32();
            unknown1 = (byte[])io.GetData(189)[1];
            gameStyle = (GameStyle)io.Get16();
            unknown2 = io.GetU8();
            levelName = Encoding.Unicode.GetString((byte[])io.GetData(66)[1]);
            levelDescription = Encoding.Unicode.GetString((byte[])io.GetData(202)[1]);

            overworld = new SubworldResource();
            overworld.LoadFromStream(io);

            subworld = new SubworldResource();
            subworld.LoadFromStream(io);
        }

        public void SaveToStream(StreamPeer io)
        {
            io.PutU8(startY);
            io.PutU8(goalY);
            io.Put16(goalX);
            io.Put16(timer);
            io.Put16(clearConditionMagnitude);
            io.Put16(year);
            io.Put8(month);
            io.Put8(day);
            io.Put8(hour);
            io.Put8(minute);
            io.PutU8((byte)autoscrollSpeed);
            io.PutU8((byte)clearConditionCategory);
            io.Put32((int)clearCondition);
            io.Put32(unknownGameVersion);
            io.Put32(unknownManagementFlags);
            io.Put32(clearAttempts);
            io.Put32(clearTime);
            io.PutU32(unknownCreationId);
            io.Put64(unknownUploadId);
            io.PutU32((uint)gameVersion);
            io.PutData(unknown1);
            io.PutU16((ushort)gameStyle);
            io.PutU8(unknown2);

            byte[] levelNameChars = new UnicodeEncoding().GetBytes(levelName);
            byte[] levelNameBuffer = new byte[66];
            for (int i = 0; i < levelNameChars.Length; i++) levelNameBuffer[i] = levelNameChars[i];
            io.PutData(levelNameBuffer);

            byte[] descriptionChars = new UnicodeEncoding().GetBytes(levelDescription);
            byte[] descriptionBuffer = new byte[202];
            for (int i = 0; i < descriptionChars.Length; i++) descriptionBuffer[i] = descriptionChars[i];
            io.PutData(descriptionBuffer);

            overworld.SaveToStream(io);
            subworld.SaveToStream(io);
        }
    }

}