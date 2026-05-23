using Godot;
using System;

namespace FormattedLevel {
    [GlobalClass]
    public partial class SoundEffectResource : Resource, ILoadableResource
    {
        byte id;
        byte x;
        byte y;
        byte unknown1;
        
        public void LoadFromStream(StreamPeer io)
        {
            id = io.GetU8();
            x = io.GetU8();
            y = io.GetU8();
            unknown1 = io.GetU8();
        }

        public void SaveToStream(StreamPeer io)
        {
            io.PutU8(id);
            io.PutU8(x);
            io.PutU8(y);
            io.PutU8(unknown1);
        }
    }
}