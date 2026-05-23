using Godot;
using Godot.Collections;
using System;
using System.Linq;

namespace FormattedLevel {
    [GlobalClass]
    public partial class ClearPipeResource : Resource, ILoadableResource
    {
        byte index;
        ushort unknown;
        Array<ClearPipeNodeResource> nodes = new();

        public void LoadFromStream(StreamPeer io)
        {
            index = io.GetU8();
            byte numNodes = io.GetU8();
            unknown = io.GetU16();

            FormattedLevelUtility.ResourceMultiLoad(nodes, io, numNodes);
        }

        public void SaveToStream(StreamPeer io)
        {
            io.PutU8(index);
            io.PutU8((byte)nodes.Count());
            io.PutU16(unknown);

            FormattedLevelUtility.ResourceMultiSave(nodes, io);
        }
    }
}