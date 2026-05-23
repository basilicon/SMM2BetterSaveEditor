using Godot;
using System;

namespace FormattedLevel {
    [GlobalClass]
    public partial class SnakeNodeResource : Resource, ILoadableResource
    {
        ushort index;
        ushort direction;
        uint unknown1;

        public void LoadFromStream(StreamPeer io)
        {
            index = io.GetU16();
            direction = io.GetU16();
            unknown1 = io.GetU32();
        }

        public void SaveToStream(StreamPeer io)
        {
            io.PutU16(index);
            io.PutU16(direction);
            io.PutU32(unknown1);
        }
    }
}