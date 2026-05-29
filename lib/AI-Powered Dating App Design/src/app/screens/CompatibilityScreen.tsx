import { useNavigate, useParams } from 'react-router';
import { motion } from 'motion/react';
import { ArrowLeft, Heart, MessageCircle, Sparkles, TrendingUp, Users, Smile, Target, Star } from 'lucide-react';

const COMPATIBILITY_DATA = {
  overall: 95,
  personality: 92,
  interests: 88,
  lifestyle: 94,
  values: 96,
  communication: 90
};

const AI_INSIGHTS = [
  "Both value deep conversations and intellectual connection",
  "Shared passion for travel and exploring new cultures",
  "Similar morning person routines - great for compatibility",
  "Complementary personality types: you're organized, they're spontaneous"
];

const CONVERSATION_STARTERS = [
  "I noticed you love photography! What's your favorite place you've captured?",
  "Your travel photos are amazing! What's next on your bucket list?",
  "Fellow coffee enthusiast here! Have you tried the new café downtown?"
];

export default function CompatibilityScreen() {
  const navigate = useNavigate();
  const { userId } = useParams();

  return (
    <div className="min-h-screen w-full bg-background">
      {/* Header */}
      <div className="sticky top-0 z-10 bg-card/80 backdrop-blur-sm border-b border-border p-6">
        <div className="flex items-center justify-between">
          <button onClick={() => navigate(-1)} className="p-2 hover:bg-muted rounded-xl transition-colors">
            <ArrowLeft className="w-6 h-6" />
          </button>
          <h2 className="text-foreground">AI Compatibility</h2>
          <div className="w-10" />
        </div>
      </div>

      {/* Content */}
      <div className="px-6 py-8">
        {/* Profile Header */}
        <div className="flex items-center gap-4 mb-8">
          <div className="w-20 h-20 rounded-full bg-gradient-to-br from-primary/20 to-secondary/20 flex items-center justify-center text-4xl">
            💝
          </div>
          <div className="flex-1">
            <h1 className="text-2xl text-foreground mb-1">Emma, 26</h1>
            <p className="text-muted-foreground">2 km away</p>
          </div>
        </div>

        {/* Overall Score */}
        <motion.div
          initial={{ scale: 0 }}
          animate={{ scale: 1 }}
          transition={{ type: "spring", duration: 0.6 }}
          className="relative mb-8"
        >
          <div className="bg-gradient-to-br from-primary via-secondary to-accent rounded-3xl p-8 text-center text-white relative overflow-hidden">
            <div className="absolute top-0 right-0 w-32 h-32 bg-white/10 rounded-full -translate-y-1/2 translate-x-1/2" />
            <div className="absolute bottom-0 left-0 w-24 h-24 bg-white/10 rounded-full translate-y-1/2 -translate-x-1/2" />

            <div className="relative z-10">
              <Sparkles className="w-12 h-12 mx-auto mb-4" />
              <div className="text-7xl mb-2">{COMPATIBILITY_DATA.overall}%</div>
              <p className="text-xl text-white/90">Overall Match Score</p>
              <p className="text-sm text-white/70 mt-2">Exceptionally Compatible</p>
            </div>
          </div>
        </motion.div>

        {/* Compatibility Breakdown */}
        <div className="mb-8">
          <h3 className="text-foreground mb-4 flex items-center gap-2">
            <TrendingUp className="w-5 h-5 text-primary" />
            Compatibility Breakdown
          </h3>
          <div className="space-y-4">
            {Object.entries(COMPATIBILITY_DATA).filter(([key]) => key !== 'overall').map(([key, value], index) => (
              <motion.div
                key={key}
                initial={{ opacity: 0, x: -20 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ delay: index * 0.1 }}
                className="bg-card border border-border rounded-2xl p-4"
              >
                <div className="flex items-center justify-between mb-2">
                  <span className="text-foreground capitalize">{key}</span>
                  <span className="text-primary">{value}%</span>
                </div>
                <div className="h-2 bg-muted rounded-full overflow-hidden">
                  <motion.div
                    className="h-full bg-gradient-to-r from-primary to-secondary rounded-full"
                    initial={{ width: 0 }}
                    animate={{ width: `${value}%` }}
                    transition={{ delay: index * 0.1 + 0.2, duration: 0.6 }}
                  />
                </div>
              </motion.div>
            ))}
          </div>
        </div>

        {/* AI Insights */}
        <div className="mb-8">
          <h3 className="text-foreground mb-4 flex items-center gap-2">
            <Sparkles className="w-5 h-5 text-primary" />
            AI Insights
          </h3>
          <div className="space-y-3">
            {AI_INSIGHTS.map((insight, index) => (
              <motion.div
                key={index}
                initial={{ opacity: 0, y: 10 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: index * 0.1 }}
                className="bg-primary/5 border border-primary/20 rounded-2xl p-4 flex items-start gap-3"
              >
                <Star className="w-5 h-5 text-primary shrink-0 mt-0.5 fill-primary" />
                <p className="text-foreground text-sm">{insight}</p>
              </motion.div>
            ))}
          </div>
        </div>

        {/* Conversation Starters */}
        <div className="mb-8">
          <h3 className="text-foreground mb-4 flex items-center gap-2">
            <MessageCircle className="w-5 h-5 text-primary" />
            AI-Generated Conversation Starters
          </h3>
          <div className="space-y-3">
            {CONVERSATION_STARTERS.map((starter, index) => (
              <button
                key={index}
                onClick={() => navigate(`/chat/${userId}`)}
                className="w-full bg-card border border-border rounded-2xl p-4 text-left hover:border-primary hover:bg-primary/5 transition-all group"
              >
                <p className="text-foreground text-sm group-hover:text-primary transition-colors">{starter}</p>
              </button>
            ))}
          </div>
        </div>

        {/* Action Buttons */}
        <div className="grid grid-cols-2 gap-4">
          <button
            onClick={() => navigate(`/profile/${userId}`)}
            className="py-4 border border-border rounded-2xl hover:bg-muted transition-all flex items-center justify-center gap-2"
          >
            <Users className="w-5 h-5" />
            <span>View Profile</span>
          </button>
          <button
            onClick={() => navigate(`/chat/${userId}`)}
            className="py-4 bg-gradient-to-r from-primary to-secondary text-white rounded-2xl hover:shadow-lg hover:shadow-primary/30 transition-all flex items-center justify-center gap-2"
          >
            <MessageCircle className="w-5 h-5" />
            <span>Start Chat</span>
          </button>
        </div>
      </div>
    </div>
  );
}
