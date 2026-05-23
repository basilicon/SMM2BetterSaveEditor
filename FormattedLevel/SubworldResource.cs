using Godot;
using Godot.Collections;
using System;

namespace FormattedLevel
{
    [GlobalClass]
    public partial class SubworldResource : Resource, ILoadableResource
    {
        [Export] public Theme theme;
        [Export] public AutoscrollType autoscrollType;
        [Export] public BoundaryType boundaryType;
        [Export] public Orientation orientation;
        
        [Export] public byte liquidEndHeight;
        [Export] public LiquidMode liquidMode;
        [Export] public LiquidSpeed liquidSpeed;
        [Export] public byte liquidStartHeight;

        [Export] public int boundaryRight;
        [Export] public int boundaryLeft;
        [Export] public int boundaryTop;
        [Export] public int boundaryBottom;

        [Export] public int unknownFlag;
        [Export] public int unknown1;

        [Export] Array<ObjResource> objects = new(); // 2600
        [Export] Array<SoundEffectResource> sounds = new(); // 300
        [Export] Array<SnakeResource> snakes = new(); // 5
        [Export] Array<ClearPipeResource> clearPipes = new(); // 200
        [Export] Array<PiranhaCreeperResource> piranhaCreepers = new(); // 10
        [Export] Array<ExclamationBlockResource> exclamationBlocks = new(); // 10
        [Export] Array<TrackBlockResource> trackBlocks = new(); // 10
        [Export] Array<GroundResource> grounds = new(); // 4000
        [Export] Array<TrackResource> tracks = new(); // 1500
        [Export] Array<IcicleResource> icicles = new(); // 30

        [Export] byte[] unknown2 = new byte[3516];

        public void LoadFromStream(StreamPeer io)
        {
            theme = (Theme)io.GetU8();
            autoscrollType = (AutoscrollType)io.GetU8();
            boundaryType = (BoundaryType)io.GetU8();
            orientation = (Orientation)io.GetU8();
            liquidEndHeight = io.GetU8();
            liquidMode = (LiquidMode)io.GetU8();
            liquidSpeed = (LiquidSpeed)io.GetU8();
            liquidStartHeight = io.GetU8();
            boundaryRight = io.Get32();
            boundaryTop = io.Get32();
            boundaryLeft = io.Get32();
            boundaryBottom = io.Get32();
            unknownFlag = io.Get32();
            int objectCount = io.Get32();
            int soundCount = io.Get32();
            int snakeBlockCount = io.Get32();
            int clearPipeCount = io.Get32();
            int piranhaCreeperCount = io.Get32();
            int exclamationBlockCount = io.Get32();
            int trackBlockCount = io.Get32();
            unknown1 = io.Get32();
            int groundCount = io.Get32();
            int trackCount = io.Get32();
            int icicleCount = io.Get32();

            FormattedLevelUtility.ResourceMultiLoad(objects, io, objectCount);
            FormattedLevelUtility.ResourceMultiLoad(sounds, io, soundCount);
            FormattedLevelUtility.ResourceMultiLoad(snakes, io, snakeBlockCount);
            FormattedLevelUtility.ResourceMultiLoad(clearPipes, io, clearPipeCount);
            FormattedLevelUtility.ResourceMultiLoad(piranhaCreepers, io, piranhaCreeperCount);
            FormattedLevelUtility.ResourceMultiLoad(exclamationBlocks, io, exclamationBlockCount);
            FormattedLevelUtility.ResourceMultiLoad(trackBlocks, io, trackBlockCount);
            FormattedLevelUtility.ResourceMultiLoad(grounds, io, groundCount);
            FormattedLevelUtility.ResourceMultiLoad(tracks, io, trackCount);
            FormattedLevelUtility.ResourceMultiLoad(icicles, io, icicleCount);

            unknown2 = (byte[])io.GetData(0xDBC)[1];
        }

        public void SaveToStream(StreamPeer io)
        {
            io.PutU8((byte)theme);
            io.PutU8((byte)autoscrollType);
            io.PutU8((byte)boundaryType);
            io.PutU8((byte)orientation);
            io.PutU8(liquidEndHeight);
            io.PutU8((byte)liquidMode);
            io.PutU8((byte)liquidSpeed);
            io.PutU8(liquidStartHeight);
            io.Put32(boundaryRight);
            io.Put32(boundaryTop);
            io.Put32(boundaryLeft);
            io.Put32(boundaryBottom);
            io.Put32(unknownFlag);
            io.Put32(objects.Count);
            io.Put32(sounds.Count);
            io.Put32(snakes.Count);
            io.Put32(clearPipes.Count);
            io.Put32(piranhaCreepers.Count);
            io.Put32(exclamationBlocks.Count);
            io.Put32(trackBlocks.Count);
            io.Put32(unknown1);
            io.Put32(grounds.Count);
            io.Put32(tracks.Count);
            io.Put32(icicles.Count);

            FormattedLevelUtility.ResourceMultiSave(objects, io);
            FormattedLevelUtility.ResourceMultiSave(sounds, io);
            FormattedLevelUtility.ResourceMultiSave(snakes, io);
            FormattedLevelUtility.ResourceMultiSave(clearPipes, io);
            FormattedLevelUtility.ResourceMultiSave(piranhaCreepers, io);
            FormattedLevelUtility.ResourceMultiSave(exclamationBlocks, io);
            FormattedLevelUtility.ResourceMultiSave(trackBlocks, io);
            FormattedLevelUtility.ResourceMultiSave(grounds, io);
            FormattedLevelUtility.ResourceMultiSave(tracks, io);
            FormattedLevelUtility.ResourceMultiSave(icicles, io);

            io.PutData(unknown2);
        }
    }
}