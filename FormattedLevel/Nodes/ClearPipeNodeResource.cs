using Godot;
using System;

namespace FormattedLevel {
    [GlobalClass]
    public partial class ClearPipeNodeResource : Resource, ILoadableResource
    {
        byte type;
        byte index;
        byte x;
        byte y;
        byte width;
        byte height;
        byte unknown1;
        byte direction;

        public void LoadFromStream(StreamPeer io)
        {
            type = io.GetU8();
            index = io.GetU8();
            x = io.GetU8();
            y = io.GetU8();
            width = io.GetU8();
            height = io.GetU8();
            unknown1 = io.GetU8();
            direction = io.GetU8();
        }

        public void SaveToStream(StreamPeer io)
        {
            io.PutU8(type);
            io.PutU8(index);
            io.PutU8(x);
            io.PutU8(y);
            io.PutU8(width);
            io.PutU8(height);
            io.PutU8(unknown1);
            io.PutU8(direction);
        }
    }
}