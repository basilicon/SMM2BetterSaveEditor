using Godot;
using System;

namespace FormattedLevel
{
    [GlobalClass]
    public partial class ObjResource : Resource, ILoadableResource
    {
        public int x = 0; // 1/160 space
        public int y = 0; // 1/160 space
        public short unknown1 = 0;
        public byte width = 0;
        public byte height = 0;
        public uint flag = 0;
        public uint cflag = 0;
        public uint ex = 0;
        public ObjId id = 0;
        public ObjId cid = 0;
        public short lid = 0;
        public short sid = 0;

        public void LoadFromStream(StreamPeer io)
        {
            x = io.Get32();
            y = io.Get32();
            unknown1 = io.Get16();
            width = io.GetU8();
            height = io.GetU8();
            flag = io.GetU32();
            cflag = io.GetU32();
            ex = io.GetU32();
            id = (ObjId)io.Get16();
            cid = (ObjId)io.Get16();
            lid = io.Get16();
            sid = io.Get16();
        }

        public void SaveToStream(StreamPeer io)
        {
            io.Put32(x);
            io.Put32(y);
            io.Put16(unknown1);
            io.PutU8(width);
            io.PutU8(height);
            io.PutU32(flag);
            io.PutU32(cflag);
            io.PutU32(ex);
            io.Put16((short)id);
            io.Put16((short)cid);
            io.Put16(lid);
            io.Put16(sid);
        }

        // enums
        public enum ObjId : ushort
        {
            Goomba = 0,
            Koopa = 1,
            PiranhaPlant = 2,
            HammerBro = 3,
            Block = 4,
            QuestionBlock = 5,
            HardBlock = 6,
            Ground = 7,
            Coin = 8,
            Pipe = 9,
            Spring = 10,
            Lift = 11,
            Thwomp = 12,
            Blaster = 13,
            MushroomPlatform = 14,
            BobOmb = 15,
            SemisolidPlatform = 16,
            Bridge = 17,
            PSwitch = 18,
            Pow = 19,
            Mushroom = 20,
            DonutBlock = 21,
            Cloud = 22,
            NoteBlock = 23,
            FireBar = 24,
            Spiny = 25,
            GoalGround = 26,
            Goal = 27,
            BuzzyBeetle = 28,
            HiddenBlock = 29,
            Lakitu = 30,
            LakituCloud = 31,
            BanzaiBill = 32,
            OneUp = 33,
            FireFlower = 34,
            SuperStar = 35,
            LavaLift = 36,
            StartingBrick = 37,
            StartingArrow = 38,
            Magikoopa = 39,
            SpikeTop = 40,
            Boo = 41,
            ClownCar = 42,
            Spikes = 43,
            MegaMush = 44,
            ShoeGoomba = 45,
            DryBones = 46,
            Cannon = 47,
            Blooper = 48,
            CastleBridge = 49,
            HopChop = 50,
            Skipsqueak = 51,
            Wiggler = 52,
            ConveyorBelt = 53,
            Burner = 54,
            Door = 55,
            CheepCheep = 56,
            Muncher = 57,
            RockyWrench = 58,
            Track = 59,
            LavaBuiole = 60,
            ChainChomp = 61,
            Bowser = 62,
            IceBlock = 63,
            Vine = 64,
            Stingby = 65,
            Arrow = 66,
            OneWay = 67,
            Saw = 68,
            Player = 69,
            BigCoin = 70,
            Semisolid3DW = 71,
            KoopaCar = 72,
            Toad = 73,
            SpikeBall = 74,
            Stone = 75,
            Twister = 76,
            BoomBoom = 77,
            Pokey = 78,
            PBlock = 79,
            SprintPlatform = 80,
            SMB2Mushroom = 81,
            Donut = 82,
            Skewer = 83,
            SnakeBlock = 84,
            TrackBlock = 85,
            Charvaargh = 86,
            ShallowSlope = 87,
            SteepSlope = 88,
            CustomAutoBird = 89,
            CheckpointFlag = 90,
            Seesaw = 91,
            RedCoin = 92,
            ClearPipe = 93,
            ConveyorBeltSloped = 94,
            Key = 95,
            AntTrooper = 96,
            WarpBox = 97,
            BowserJr = 98,
            OnOffBlock = 99,
            DottedLineBlock = 100,
            WaterMarker = 101,
            MontyMole = 102,
            FishBone = 103,
            AngrySun = 104,
            SwingingClaw = 105,
            Tree = 106,
            PiranhaCreeper = 107,
            BlinkingBlock = 108,
            SoundEffect = 109,
            SpikeBlock = 110,
            Mechakoopa = 111,
            Crate = 112,
            MushroomTrampoline = 113,
            Porkupuffer = 114,
            ToadetteCage = 115,
            SuperHammer = 116,
            Bully = 117,
            Icicle = 118,
            ExclamationBlock = 119,
            Lemmy = 120,
            Morton = 121,
            Larry = 122,
            Wendy = 123,
            Iggy = 124,
            Roy = 125,
            Ludwig = 126,
            CannonBox = 127,
            PropellerBox = 128,
            GoombaMask = 129,
            BulletBillMask = 130,
            RedPowBox = 131,
            OnOffTrampoline = 132,
            None = 0xFFFF
        }

        public enum ObjFlag : uint
        {
            InPipe = 0x1,
            Wings = 0x2,
            AltForm22 = 0x4,
            DirectionA1 = 0x8,
            DirectionA2 = 0x10,
            FaceLeft = 0x20 | 0x40,
            PipeLeft = 0x20,
            PipeUp = 0x40,
            Always = 0x40 | 0x6000000, // PERMANENT FLAG
            IsContainer = 0x80,
            HasContents = 0x80,
            Stretch = 0x100,
            InClowncar = 0x200,
            OnATrack = 0x400,
            InStack = 0x1000,
            Medium = 0x2000,
            Big = 0x4000,
            Is2x2 = 0x4000,
            Parachute = 0x8000,
            InCloud = 0x10000 | 0x20000,
            AltForm23 = 0x40000 | 0x80000,
            LeftTracks = 0x100000,
            BeginEntryIndex = 0x1000000,
            VertTracks = 0x200000,
            ContEntryIndex = 0x200000 | 0x400000 | 0x800000 | 0x10000000,
            AltForm1N = 0x400000,
            AltForm3N = 0x800000,
            AltForm5N = 0x1000000,
            LWallHang = 0x2000000,
            GroundHang = 0x6000000,
            InClaw = 0x8000000,
        }

        public enum CannonRotation : uint
        {
            deg135 = 0x0,
            deg180 = 0x400000,
            deg225 = 0x800000,
            deg270 = 0xC00000,
            deg90 = 0x1000000,
        }

        public enum ArrowRotation : uint
        {
            Right       = 0x0,
            Down        = 0x0800000,
            Left        = 0x1000000,
            Up          = 0x1800000,
            DownRight   = 0x0400000,
            DownLeft    = 0x0C00000,
            UpRight     = 0x1C00000,
            UpLeft      = 0x1400000
        }

        public enum PipeRotation : uint
        {
            Right = 0,
            Left = 0x20,
            Up = 0x40,
            Down = 0x60,
        }

        public enum Sizes : uint
        {
            Small = 0,
            Medium = 0x2000,
            Big = 0x4000
        }
    }
}