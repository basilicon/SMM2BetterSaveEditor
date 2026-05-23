using Godot;
using System;

namespace FormattedLevel {
    [GlobalClass]
    public partial class TrackBlockNodeResource : Resource, ILoadableResource
    {
        public byte unknown1;
        public byte direction;
        public ushort unknown2;

        public void LoadFromStream(StreamPeer io)
        {
            unknown1 = io.GetU8();
            direction = io.GetU8();
            unknown2 = io.GetU16();
        }

        public void SaveToStream(StreamPeer io)
        {
            io.PutU8(unknown1);
            io.PutU8(direction);
            io.PutU16(unknown2);
        }
    }
}