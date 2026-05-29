import { useNavigate } from 'react-router';
import { Heart, MessageCircle, Share2, Bookmark, Music, MoreVertical } from 'lucide-react';

const REELS = [
  { id: 1, user: 'Emma', likes: '12.4K', comments: '342', description: 'Living my best life ✨ #travel #adventure', music: 'Summer Vibes - Artist' },
  { id: 2, user: 'Sophia', likes: '8.2K', comments: '156', description: 'Fitness journey day 30! 💪', music: 'Workout Mix 2024' },
];

export default function ReelsScreen() {
  const navigate = useNavigate();

  return (
    <div className="h-screen w-full bg-black snap-y snap-mandatory overflow-y-scroll">
      {REELS.map((reel) => (
        <div key={reel.id} className="h-screen w-full snap-start relative">
          {/* Video Content */}
          <div className="absolute inset-0 bg-gradient-to-br from-primary/40 via-secondary/40 to-accent/40 flex items-center justify-center">
            <div className="text-9xl">🎬</div>
          </div>

          {/* Right Side Actions */}
          <div className="absolute right-4 bottom-32 flex flex-col items-center gap-6">
            <button className="flex flex-col items-center gap-1">
              <div
                onClick={() => navigate(`/profile/${reel.id}`)}
                className="w-14 h-14 rounded-full bg-gradient-to-br from-primary/40 to-secondary/40 backdrop-blur-sm border-2 border-white flex items-center justify-center text-2xl relative"
              >
                💝
                <div className="absolute -bottom-2 w-6 h-6 bg-secondary rounded-full flex items-center justify-center text-white text-xs border-2 border-black">
                  +
                </div>
              </div>
            </button>

            <button className="flex flex-col items-center gap-1">
              <div className="w-12 h-12 bg-white/10 backdrop-blur-sm rounded-full flex items-center justify-center hover:bg-white/20 transition-colors">
                <Heart className="w-7 h-7 text-white" />
              </div>
              <span className="text-xs text-white">{reel.likes}</span>
            </button>

            <button className="flex flex-col items-center gap-1">
              <div className="w-12 h-12 bg-white/10 backdrop-blur-sm rounded-full flex items-center justify-center hover:bg-white/20 transition-colors">
                <MessageCircle className="w-7 h-7 text-white" />
              </div>
              <span className="text-xs text-white">{reel.comments}</span>
            </button>

            <button className="flex flex-col items-center gap-1">
              <div className="w-12 h-12 bg-white/10 backdrop-blur-sm rounded-full flex items-center justify-center hover:bg-white/20 transition-colors">
                <Share2 className="w-7 h-7 text-white" />
              </div>
            </button>

            <button className="flex flex-col items-center gap-1">
              <div className="w-12 h-12 bg-white/10 backdrop-blur-sm rounded-full flex items-center justify-center hover:bg-white/20 transition-colors">
                <Bookmark className="w-7 h-7 text-white" />
              </div>
            </button>

            <button className="flex flex-col items-center gap-1">
              <div className="w-12 h-12 bg-white/10 backdrop-blur-sm rounded-full flex items-center justify-center hover:bg-white/20 transition-colors">
                <MoreVertical className="w-7 h-7 text-white" />
              </div>
            </button>

            <div className="w-10 h-10 bg-gradient-to-br from-primary to-secondary rounded-lg flex items-center justify-center animate-spin-slow">
              <Music className="w-5 h-5 text-white" />
            </div>
          </div>

          {/* Bottom Info */}
          <div className="absolute bottom-8 left-4 right-20">
            <h3 className="text-white mb-1">@{reel.user}</h3>
            <p className="text-white/90 text-sm mb-2">{reel.description}</p>
            <div className="flex items-center gap-2 text-white/80 text-xs">
              <Music className="w-4 h-4" />
              <span>{reel.music}</span>
            </div>
          </div>
        </div>
      ))}
    </div>
  );
}
