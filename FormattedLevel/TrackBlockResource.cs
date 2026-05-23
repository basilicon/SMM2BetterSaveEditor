using Godot;
using Godot.Collections;
using System;

namespace FormattedLevel {
    [GlobalClass]
    public partial class TrackBlockResource : Resource, ILoadableResource
    {
        public byte unknown1;
        public byte index;
        public byte unknown2;
        Array<TrackBlockNodeResource> nodes = new();    

        public void LoadFromStream(StreamPeer io)
        {
            unknown1 = io.GetU8();
            index = io.GetU8();
            byte numNodes = io.GetU8();
            unknown2 = io.GetU8();

            FormattedLevelUtility.ResourceMultiLoad(nodes, io, numNodes);
        }

        public void SaveToStream(StreamPeer io)
        {
            io.PutU8(unknown1);
            io.PutU8(index);
            io.PutU8((byte)nodes.Count);
            io.PutU8(unknown2);

            FormattedLevelUtility.ResourceMultiSave(nodes, io);
        }
    }
}