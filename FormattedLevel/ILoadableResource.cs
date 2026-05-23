using Godot;
using System;

namespace FormattedLevel {
    public interface ILoadableResource {
        public void LoadFromStream(StreamPeer io);
        public void SaveToStream(StreamPeer io);
    }

    
}