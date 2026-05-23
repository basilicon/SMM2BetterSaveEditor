using Godot;
using System;

namespace FormattedLevel {
    [GlobalClass]
    public partial class GroundResource : Resource, ILoadableResource
    {
        public byte x;
        public byte y;
        public byte id;
        public byte backgroundId;

        public void LoadFromStream(StreamPeer io)
        {
            x = io.GetU8();
            y = io.GetU8();
            id = io.GetU8();
            backgroundId = io.GetU8();
        }

        public void SaveToStream(StreamPeer io)
        {
            io.PutU8(x);
            io.PutU8(y);
            io.PutU8(id);
            io.PutU8(backgroundId);
        }
    }
}