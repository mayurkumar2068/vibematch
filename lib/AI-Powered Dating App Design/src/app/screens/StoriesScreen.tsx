import { useState } from 'react';
import { useNavigate } from 'react-router';
import { motion } from 'motion/react';
import { X, Heart, Send, Pause, Play } from 'lucide-react';

export default function StoriesScreen() {
  const navigate = useNavigate();
  const [isPaused, setIsPaused] = useState(false);
  const [progress, setProgress] = useState(45);

  return (
    <div className="h-screen w-full bg-black relative">
      {/* Story Content */}
      <div className="absolute inset-0 bg-gradient-to-br from-primary/60 via-secondary/60 to-accent/60 flex items-center justify-center">
        <div className="text-8xl">🌟</div>
      </div>

      {/* Progress Bars */}
      <div className="absolute top-0 left-0 right-0 p-4 flex gap-2">
        {[1, 2, 3].map((_, i) => (
          <div key={i} className="flex-1 h-1 bg-white/30 rounded-full overflow-hidden">
            <motion.div
              className="h-full bg-white rounded-full"
              style={{ width: i === 1 ? `${progress}%` : i < 1 ? '100%' : '0%' }}
            />
          </div>
        ))}
      </div>

      {/* Header */}
      <div className="absolute top-6 left-0 right-0 px-4 pt-8">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-3">
            <div className="w-10 h-10 rounded-full bg-gradient-to-br from-primary/40 to-secondary/40 backdrop-blur-sm border border-white/20 flex items-center justify-center text-xl">
              💝
            </div>
            <div>
              <h3 className="text-white">Emma</h3>
              <p className="text-xs text-white/80">2 hours ago</p>
            </div>
          </div>

          <div className="flex items-center gap-2">
            <button
              onClick={() => setIsPaused(!isPaused)}
              className="p-2 bg-white/10 backdrop-blur-sm rounded-full hover:bg-white/20 transition-colors"
            >
              {isPaused ? <Play className="w-5 h-5 text-white" /> : <Pause className="w-5 h-5 text-white" />}
            </button>
            <button
              onClick={() => navigate(-1)}
              className="p-2 bg-white/10 backdrop-blur-sm rounded-full hover:bg-white/20 transition-colors"
            >
              <X className="w-5 h-5 text-white" />
            </button>
          </div>
        </div>
      </div>

      {/* Story Text */}
      <div className="absolute bottom-32 left-0 right-0 px-8">
        <p className="text-white text-lg text-center">Exploring new adventures ✨</p>
      </div>

      {/* Input */}
      <div className="absolute bottom-8 left-4 right-4 flex items-center gap-2">
        <input
          type="text"
          placeholder="Reply to Emma..."
          className="flex-1 bg-white/10 backdrop-blur-sm border border-white/20 text-white placeholder:text-white/60 rounded-full px-6 py-3 focus:outline-none focus:ring-2 focus:ring-white/30"
        />
        <button className="p-3 bg-white/10 backdrop-blur-sm rounded-full hover:bg-white/20 transition-colors">
          <Heart className="w-6 h-6 text-white" />
        </button>
        <button className="p-3 bg-white/10 backdrop-blur-sm rounded-full hover:bg-white/20 transition-colors">
          <Send className="w-6 h-6 text-white" />
        </button>
      </div>
    </div>
  );
}
