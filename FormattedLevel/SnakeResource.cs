using Godot;
using Godot.Collections;
using System;
using System.Linq;

namespace FormattedLevel {
    [GlobalClass]
    public partial class SnakeResource : Resource, ILoadableResource
    {
        byte index;
        ushort unknown1;
        Array<SnakeNodeResource> nodes = new();
        
        public void LoadFromStream(StreamPeer io)
        {
            index = io.GetU8();
            byte numNodes = io.GetU8();
            unknown1 = io.GetU16();

            FormattedLevelUtility.ResourceMultiLoad(nodes, io, numNodes);
        }

        public void SaveToStream(StreamPeer io)
        {
            io.PutU8(index);
            io.PutU8((byte)nodes.Count());
            io.PutU16(unknown1);

            FormattedLevelUtility.ResourceMultiSave(nodes, io);
        }
    }
}