using Godot;
using System;

namespace FormattedLevel {
    [GlobalClass]
    public partial class IcicleResource : Resource, ILoadableResource
    {
        byte x;
        byte y;
        byte type;
        byte unknown1;

        public void LoadFromStream(StreamPeer io)
        {
            x = io.GetU8();
            y = io.GetU8();
            type = io.GetU8();
            unknown1 = io.GetU8();
        }

        public void SaveToStream(StreamPeer io)
        {
            io.PutU8(x);
            io.PutU8(y);
            io.PutU8(type);
            io.PutU8(unknown1);
        }
    }
}