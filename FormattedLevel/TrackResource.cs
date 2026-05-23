using Godot;
using System;

namespace FormattedLevel {
    [GlobalClass]
    public partial class TrackResource : Resource, ILoadableResource
    {
        ushort unknown1;
        byte flags;
        byte x;
        byte y;
        byte type;
        ushort lid;
        ushort unknown2;
        ushort unknown3;

        public void LoadFromStream(StreamPeer io)
        {
            unknown1 = io.GetU16();
            flags = io.GetU8();
            x = io.GetU8();
            y = io.GetU8();
            type = io.GetU8();
            lid = io.GetU16();
            unknown2 = io.GetU16();
            unknown3 = io.GetU16();
        }

        public void SaveToStream(StreamPeer io)
        {
            io.PutU16(unknown1);
            io.PutU8(flags);
            io.PutU8(x);
            io.PutU8(y);
            io.PutU8(type);
            io.PutU16(lid);
            io.PutU16(unknown2);
            io.PutU16(unknown3);
        }
    }
}