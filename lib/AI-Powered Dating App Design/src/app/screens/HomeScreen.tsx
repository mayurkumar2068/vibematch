import { useNavigate } from 'react-router';
import { motion } from 'motion/react';
import { Sparkles, Heart, MessageCircle, User, Settings, Bell, Search, Filter, Flame, Star, Zap } from 'lucide-react';

const MOCK_MATCHES = [
  { id: 1, name: 'Emma', age: 26, compatibility: 95, distance: '2 km', interests: ['Travel', 'Photography'], online: true },
  { id: 2, name: 'Sophia', age: 24, compatibility: 92, distance: '5 km', interests: ['Fitness', 'Cooking'], online: true },
  { id: 3, name: 'Olivia', age: 28, compatibility: 89, distance: '3 km', interests: ['Music', 'Art'], online: false },
  { id: 4, name: 'Ava', age: 25, compatibility: 87, distance: '7 km', interests: ['Reading', 'Coffee'], online: true },
];

const STORIES = [
  { id: 1, name: 'Emma', hasStory: true },
  { id: 2, name: 'Sophia', hasStory: true },
  { id: 3, name: 'Olivia', hasStory: true },
  { id: 4, name: 'Ava', hasStory: true },
  { id: 5, name: 'Mia', hasStory: true },
];

export default function HomeScreen() {
  const navigate = useNavigate();

  return (
    <div className="h-screen w-full bg-background flex flex-col">
      {/* Header */}
      <div className="p-6 border-b border-border bg-card/50 backdrop-blur-sm">
        <div className="flex items-center justify-between mb-6">
          <div className="flex items-center gap-3">
            <div className="bg-gradient-to-br from-primary to-secondary rounded-2xl p-2.5">
              <Sparkles className="w-6 h-6 text-white" />
            </div>
            <div>
              <h1 className="text-2xl text-foreground">VibeMatch AI</h1>
              <p className="text-xs text-muted-foreground">Discover your perfect match</p>
            </div>
          </div>
          <div className="flex items-center gap-2">
            <button
              onClick={() => navigate('/notifications')}
              className="relative p-2.5 hover:bg-muted rounded-xl transition-colors"
            >
              <Bell className="w-6 h-6" />
              <span className="absolute top-2 right-2 w-2 h-2 bg-secondary rounded-full" />
            </button>
            <button
              onClick={() => navigate('/ai-assistant')}
              className="p-2.5 bg-gradient-to-r from-primary/10 to-secondary/10 rounded-xl hover:from-primary/20 hover:to-secondary/20 transition-colors"
            >
              <Zap className="w-6 h-6 text-primary" />
            </button>
          </div>
        </div>

        {/* Search Bar */}
        <div className="relative">
          <Search className="absolute left-4 top-1/2 -translate-y-1/2 w-5 h-5 text-muted-foreground" />
          <input
            type="text"
            placeholder="Search matches, interests..."
            className="w-full bg-background border border-border rounded-2xl pl-12 pr-12 py-3.5 focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all"
          />
          <button className="absolute right-3 top-1/2 -translate-y-1/2 p-2 hover:bg-muted rounded-xl transition-colors">
            <Filter className="w-5 h-5 text-muted-foreground" />
          </button>
        </div>
      </div>

      {/* Content */}
      <div className="flex-1 overflow-y-auto">
        {/* Stories */}
        <div className="p-6 border-b border-border">
          <h3 className="mb-4 text-foreground">Stories</h3>
          <div className="flex gap-4 overflow-x-auto pb-2 scrollbar-hide">
            {STORIES.map((story) => (
              <button
                key={story.id}
                onClick={() => navigate('/stories')}
                className="flex flex-col items-center gap-2 shrink-0"
              >
                <div className="relative">
                  <div className="w-16 h-16 rounded-full bg-gradient-to-br from-primary via-secondary to-accent p-0.5">
                    <div className="w-full h-full rounded-full bg-gradient-to-br from-primary/20 to-secondary/20 flex items-center justify-center text-2xl">
                      😊
                    </div>
                  </div>
                  {story.hasStory && (
                    <span className="absolute bottom-0 right-0 w-4 h-4 bg-primary rounded-full border-2 border-card" />
                  )}
                </div>
                <span className="text-xs text-muted-foreground">{story.name}</span>
              </button>
            ))}
          </div>
        </div>

        {/* AI Matches Section */}
        <div className="p-6">
          <div className="flex items-center justify-between mb-4">
            <div className="flex items-center gap-2">
              <Sparkles className="w-5 h-5 text-primary" />
              <h3 className="text-foreground">AI Recommended</h3>
            </div>
            <button
              onClick={() => navigate('/swipe')}
              className="text-primary hover:text-primary/80 text-sm"
            >
              View All
            </button>
          </div>

          <div className="grid gap-4">
            {MOCK_MATCHES.map((match, index) => (
              <motion.div
                key={match.id}
                initial={{ opacity: 0, y: 20 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: index * 0.1 }}
                onClick={() => navigate(`/profile/${match.id}`)}
                className="bg-card border border-border rounded-3xl p-4 hover:shadow-lg hover:shadow-primary/10 transition-all cursor-pointer overflow-hidden group"
              >
                <div className="flex gap-4">
                  {/* Profile Image */}
                  <div className="relative shrink-0">
                    <div className="w-24 h-24 rounded-2xl bg-gradient-to-br from-primary/20 to-secondary/20 flex items-center justify-center text-4xl">
                      💝
                    </div>
                    {match.online && (
                      <span className="absolute bottom-1 right-1 w-4 h-4 bg-success rounded-full border-2 border-card" />
                    )}
                  </div>

                  {/* Info */}
                  <div className="flex-1 min-w-0">
                    <div className="flex items-start justify-between mb-2">
                      <div>
                        <h4 className="text-foreground flex items-center gap-2">
                          {match.name}, {match.age}
                          <span className="text-xs px-2 py-0.5 bg-primary/10 text-primary rounded-full">
                            {match.distance}
                          </span>
                        </h4>
                        <div className="flex items-center gap-1 mt-1">
                          <Star className="w-4 h-4 text-accent fill-accent" />
                          <span className="text-sm text-muted-foreground">{match.compatibility}% Match</span>
                        </div>
                      </div>
                    </div>

                    <div className="flex flex-wrap gap-2 mb-3">
                      {match.interests.map((interest) => (
                        <span key={interest} className="text-xs px-3 py-1 bg-muted rounded-full text-muted-foreground">
                          {interest}
                        </span>
                      ))}
                    </div>

                    <div className="flex gap-2">
                      <button
                        onClick={(e) => {
                          e.stopPropagation();
                          navigate('/swipe');
                        }}
                        className="flex-1 py-2.5 border border-border rounded-xl hover:bg-muted transition-colors flex items-center justify-center gap-2"
                      >
                        <Heart className="w-4 h-4" />
                        <span className="text-sm">Like</span>
                      </button>
                      <button
                        onClick={(e) => {
                          e.stopPropagation();
                          navigate(`/compatibility/${match.id}`);
                        }}
                        className="flex-1 py-2.5 bg-gradient-to-r from-primary to-secondary text-white rounded-xl hover:shadow-md transition-all flex items-center justify-center gap-2"
                      >
                        <Sparkles className="w-4 h-4" />
                        <span className="text-sm">AI Analysis</span>
                      </button>
                    </div>
                  </div>
                </div>
              </motion.div>
            ))}
          </div>

          {/* Upgrade CTA */}
          <motion.div
            initial={{ opacity: 0, scale: 0.95 }}
            animate={{ opacity: 1, scale: 1 }}
            className="mt-6 bg-gradient-to-r from-primary via-secondary to-accent rounded-3xl p-6 text-white relative overflow-hidden"
          >
            <div className="absolute top-0 right-0 w-32 h-32 bg-white/10 rounded-full -translate-y-1/2 translate-x-1/2" />
            <div className="absolute bottom-0 left-0 w-24 h-24 bg-white/10 rounded-full translate-y-1/2 -translate-x-1/2" />

            <div className="relative z-10">
              <div className="flex items-center gap-2 mb-2">
                <Flame className="w-6 h-6" />
                <h3>Unlock Premium Features</h3>
              </div>
              <p className="text-white/90 text-sm mb-4">Get unlimited likes, see who liked you, and boost your profile</p>
              <button
                onClick={() => navigate('/premium')}
                className="bg-white text-primary px-6 py-2.5 rounded-xl hover:bg-white/90 transition-colors"
              >
                Upgrade Now
              </button>
            </div>
          </motion.div>
        </div>
      </div>

      {/* Bottom Navigation */}
      <div className="border-t border-border bg-card/50 backdrop-blur-sm">
        <div className="flex items-center justify-around px-4 py-3">
          <button className="flex flex-col items-center gap-1 text-primary">
            <Flame className="w-6 h-6" />
            <span className="text-xs">Discover</span>
          </button>
          <button onClick={() => navigate('/swipe')} className="flex flex-col items-center gap-1 text-muted-foreground hover:text-foreground transition-colors">
            <Heart className="w-6 h-6" />
            <span className="text-xs">Matches</span>
          </button>
          <button onClick={() => navigate('/reels')} className="flex flex-col items-center gap-1 text-muted-foreground hover:text-foreground transition-colors">
            <Sparkles className="w-6 h-6" />
            <span className="text-xs">Reels</span>
          </button>
          <button onClick={() => navigate('/chat/1')} className="flex flex-col items-center gap-1 text-muted-foreground hover:text-foreground transition-colors relative">
            <MessageCircle className="w-6 h-6" />
            <span className="text-xs">Chats</span>
            <span className="absolute top-0 right-2 w-2 h-2 bg-secondary rounded-full" />
          </button>
          <button onClick={() => navigate('/profile/me')} className="flex flex-col items-center gap-1 text-muted-foreground hover:text-foreground transition-colors">
            <User className="w-6 h-6" />
            <span className="text-xs">Profile</span>
          </button>
        </div>
      </div>
    </div>
  );
}
