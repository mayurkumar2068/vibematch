import { useState } from 'react';
import { useNavigate } from 'react-router';
import { motion, useMotionValue, useTransform } from 'motion/react';
import { ArrowLeft, Heart, X, Star, Sparkles, Info, Zap, MapPin } from 'lucide-react';

const PROFILES = [
  { id: 1, name: 'Emma', age: 26, bio: 'Adventure seeker and coffee enthusiast ☕', distance: '2 km', compatibility: 95, interests: ['Travel', 'Photography', 'Hiking'] },
  { id: 2, name: 'Sophia', age: 24, bio: 'Fitness junkie | Cooking experiments 🍳', distance: '5 km', compatibility: 92, interests: ['Fitness', 'Cooking', 'Yoga'] },
  { id: 3, name: 'Olivia', age: 28, bio: 'Artist and music lover 🎨🎵', distance: '3 km', compatibility: 89, interests: ['Music', 'Art', 'Dancing'] },
  { id: 4, name: 'Ava', age: 25, bio: 'Bookworm seeking meaningful connections 📚', distance: '7 km', compatibility: 87, interests: ['Reading', 'Coffee', 'Writing'] },
];

export default function SwipeScreen() {
  const navigate = useNavigate();
  const [currentIndex, setCurrentIndex] = useState(0);
  const [direction, setDirection] = useState<'left' | 'right' | null>(null);

  const currentProfile = PROFILES[currentIndex];

  const handleSwipe = (dir: 'left' | 'right') => {
    setDirection(dir);
    setTimeout(() => {
      if (currentIndex < PROFILES.length - 1) {
        setCurrentIndex(currentIndex + 1);
        setDirection(null);
      } else {
        navigate('/home');
      }
    }, 300);
  };

  if (!currentProfile) {
    return null;
  }

  return (
    <div className="h-screen w-full bg-background flex flex-col">
      {/* Header */}
      <div className="p-6 flex items-center justify-between border-b border-border">
        <button onClick={() => navigate('/home')} className="p-2 hover:bg-muted rounded-xl transition-colors">
          <ArrowLeft className="w-6 h-6" />
        </button>
        <h2 className="text-foreground">Discover</h2>
        <button onClick={() => navigate('/ai-assistant')} className="p-2 bg-gradient-to-r from-primary/10 to-secondary/10 rounded-xl hover:from-primary/20 hover:to-secondary/20 transition-colors">
          <Zap className="w-5 h-5 text-primary" />
        </button>
      </div>

      {/* Card Container */}
      <div className="flex-1 flex items-center justify-center p-6">
        <div className="relative w-full max-w-sm aspect-[3/4]">
          {/* Background cards */}
          {PROFILES.slice(currentIndex + 1, currentIndex + 3).map((profile, index) => (
            <div
              key={profile.id}
              className="absolute inset-0 bg-card border border-border rounded-3xl"
              style={{
                transform: `scale(${1 - (index + 1) * 0.05}) translateY(${(index + 1) * 10}px)`,
                zIndex: PROFILES.length - index - 1,
                opacity: 1 - (index + 1) * 0.3
              }}
            />
          ))}

          {/* Active Card */}
          <SwipeCard
            profile={currentProfile}
            onSwipe={handleSwipe}
            direction={direction}
            onViewProfile={() => navigate(`/profile/${currentProfile.id}`)}
            onViewCompatibility={() => navigate(`/compatibility/${currentProfile.id}`)}
          />
        </div>
      </div>

      {/* Action Buttons */}
      <div className="p-8 flex items-center justify-center gap-6">
        <button
          onClick={() => handleSwipe('left')}
          className="w-16 h-16 rounded-full border-2 border-border hover:border-destructive hover:bg-destructive/10 flex items-center justify-center transition-all group"
        >
          <X className="w-8 h-8 text-muted-foreground group-hover:text-destructive transition-colors" />
        </button>

        <button
          onClick={() => navigate(`/compatibility/${currentProfile.id}`)}
          className="w-20 h-20 rounded-full bg-gradient-to-br from-primary to-secondary flex items-center justify-center hover:shadow-lg hover:shadow-primary/30 transition-all"
        >
          <Sparkles className="w-10 h-10 text-white" />
        </button>

        <button
          onClick={() => handleSwipe('right')}
          className="w-16 h-16 rounded-full border-2 border-border hover:border-secondary hover:bg-secondary/10 flex items-center justify-center transition-all group"
        >
          <Heart className="w-8 h-8 text-muted-foreground group-hover:text-secondary transition-colors" />
        </button>
      </div>
    </div>
  );
}

function SwipeCard({ profile, onSwipe, direction, onViewProfile, onViewCompatibility }: {
  profile: typeof PROFILES[0];
  onSwipe: (dir: 'left' | 'right') => void;
  direction: 'left' | 'right' | null;
  onViewProfile: () => void;
  onViewCompatibility: () => void;
}) {
  const x = useMotionValue(0);
  const rotate = useTransform(x, [-200, 200], [-30, 30]);
  const opacity = useTransform(x, [-200, -100, 0, 100, 200], [0, 1, 1, 1, 0]);

  return (
    <motion.div
      className="absolute inset-0 bg-card border border-border rounded-3xl overflow-hidden cursor-grab active:cursor-grabbing"
      style={{ x, rotate, opacity }}
      drag="x"
      dragConstraints={{ left: 0, right: 0 }}
      onDragEnd={(_, info) => {
        if (Math.abs(info.offset.x) > 100) {
          onSwipe(info.offset.x > 0 ? 'right' : 'left');
        }
      }}
      animate={direction ? {
        x: direction === 'right' ? 500 : -500,
        opacity: 0,
        transition: { duration: 0.3 }
      } : {}}
    >
      {/* Profile Image */}
      <div className="h-3/5 bg-gradient-to-br from-primary/20 via-secondary/20 to-accent/20 flex items-center justify-center text-8xl relative">
        💝

        {/* Compatibility Badge */}
        <div className="absolute top-4 right-4 px-4 py-2 bg-card/90 backdrop-blur-sm rounded-full flex items-center gap-2 border border-border">
          <Star className="w-4 h-4 text-accent fill-accent" />
          <span className="text-sm">{profile.compatibility}%</span>
        </div>

        {/* Info Button */}
        <button
          onClick={onViewProfile}
          className="absolute top-4 left-4 w-10 h-10 bg-card/90 backdrop-blur-sm rounded-full flex items-center justify-center border border-border hover:bg-card transition-colors"
        >
          <Info className="w-5 h-5" />
        </button>
      </div>

      {/* Profile Info */}
      <div className="h-2/5 p-6 flex flex-col">
        <div className="flex items-start justify-between mb-3">
          <div className="flex-1">
            <h2 className="text-3xl text-foreground mb-1">{profile.name}, {profile.age}</h2>
            <div className="flex items-center gap-1 text-muted-foreground text-sm mb-2">
              <MapPin className="w-4 h-4" />
              <span>{profile.distance} away</span>
            </div>
          </div>
        </div>

        <p className="text-muted-foreground mb-4 line-clamp-2">{profile.bio}</p>

        <div className="flex flex-wrap gap-2 mb-4">
          {profile.interests.map((interest) => (
            <span key={interest} className="text-xs px-3 py-1.5 bg-muted rounded-full">
              {interest}
            </span>
          ))}
        </div>

        <button
          onClick={onViewCompatibility}
          className="w-full py-3 bg-gradient-to-r from-primary/10 to-secondary/10 text-primary rounded-2xl flex items-center justify-center gap-2 hover:from-primary/20 hover:to-secondary/20 transition-all border border-primary/20"
        >
          <Sparkles className="w-4 h-4" />
          <span className="text-sm">View AI Compatibility</span>
        </button>
      </div>

      {/* Swipe Indicators */}
      <motion.div
        className="absolute inset-0 flex items-center justify-center pointer-events-none"
        style={{ opacity: useTransform(x, [0, 100], [0, 1]) }}
      >
        <div className="px-8 py-4 border-4 border-secondary rounded-2xl rotate-12">
          <span className="text-4xl text-secondary">LIKE</span>
        </div>
      </motion.div>

      <motion.div
        className="absolute inset-0 flex items-center justify-center pointer-events-none"
        style={{ opacity: useTransform(x, [-100, 0], [1, 0]) }}
      >
        <div className="px-8 py-4 border-4 border-destructive rounded-2xl -rotate-12">
          <span className="text-4xl text-destructive">NOPE</span>
        </div>
      </motion.div>
    </motion.div>
  );
}
