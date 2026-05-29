import { useState } from 'react';
import { useNavigate } from 'react-router';
import { ArrowLeft, Sparkles, Heart, MessageCircle, Lightbulb, TrendingUp } from 'lucide-react';
import { motion } from 'motion/react';

const FEATURES = [
  { icon: MessageCircle, title: 'Conversation Help', desc: 'Get smart reply suggestions', color: 'from-primary to-secondary' },
  { icon: Heart, title: 'Flirting Tips', desc: 'Learn how to make a great impression', color: 'from-secondary to-accent' },
  { icon: Lightbulb, title: 'Date Ideas', desc: 'Personalized date suggestions', color: 'from-accent to-primary' },
  { icon: TrendingUp, title: 'Profile Optimization', desc: 'Improve your profile score', color: 'from-primary via-secondary to-accent' },
];

const SUGGESTIONS = [
  { category: 'Pickup Lines', text: "I noticed you love photography. What's your favorite subject to capture?" },
  { category: 'Conversation Starters', text: "Your travel photos are incredible! Where's your dream destination?" },
  { category: 'Date Ideas', text: "Based on your interests, try: Coffee at the art museum cafe" },
];

export default function AIAssistantScreen() {
  const navigate = useNavigate();
  const [activeTab, setActiveTab] = useState('suggestions');

  return (
    <div className="min-h-screen w-full bg-background">
      {/* Header */}
      <div className="bg-gradient-to-r from-primary via-secondary to-accent p-6 text-white">
        <button onClick={() => navigate(-1)} className="p-2 hover:bg-white/10 rounded-xl transition-colors mb-4">
          <ArrowLeft className="w-6 h-6" />
        </button>

        <div className="flex items-center gap-4 mb-2">
          <div className="w-16 h-16 bg-white/20 backdrop-blur-sm rounded-3xl flex items-center justify-center">
            <Sparkles className="w-8 h-8" />
          </div>
          <div>
            <h1 className="text-3xl mb-1">AI Assistant</h1>
            <p className="text-white/90">Your personal dating coach</p>
          </div>
        </div>
      </div>

      {/* Features Grid */}
      <div className="p-6 grid grid-cols-2 gap-4 mb-6">
        {FEATURES.map((feature, index) => {
          const Icon = feature.icon;
          return (
            <motion.button
              key={index}
              initial={{ opacity: 0, scale: 0.9 }}
              animate={{ opacity: 1, scale: 1 }}
              transition={{ delay: index * 0.1 }}
              className="bg-card border border-border rounded-3xl p-6 text-center hover:shadow-lg hover:shadow-primary/10 transition-all"
            >
              <div className={`w-14 h-14 bg-gradient-to-r ${feature.color} rounded-2xl flex items-center justify-center mx-auto mb-3`}>
                <Icon className="w-7 h-7 text-white" />
              </div>
              <h3 className="text-foreground mb-1">{feature.title}</h3>
              <p className="text-xs text-muted-foreground">{feature.desc}</p>
            </motion.button>
          );
        })}
      </div>

      {/* Tabs */}
      <div className="px-6 mb-6">
        <div className="bg-muted rounded-2xl p-1 flex">
          <button
            onClick={() => setActiveTab('suggestions')}
            className={`flex-1 py-3 rounded-xl transition-all ${
              activeTab === 'suggestions'
                ? 'bg-card shadow-sm text-foreground'
                : 'text-muted-foreground'
            }`}
          >
            Smart Suggestions
          </button>
          <button
            onClick={() => setActiveTab('tips')}
            className={`flex-1 py-3 rounded-xl transition-all ${
              activeTab === 'tips'
                ? 'bg-card shadow-sm text-foreground'
                : 'text-muted-foreground'
            }`}
          >
            Dating Tips
          </button>
        </div>
      </div>

      {/* Content */}
      <div className="px-6 pb-8">
        {activeTab === 'suggestions' && (
          <div className="space-y-4">
            {SUGGESTIONS.map((suggestion, index) => (
              <motion.div
                key={index}
                initial={{ opacity: 0, y: 20 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: index * 0.1 }}
                className="bg-card border border-border rounded-2xl p-5"
              >
                <div className="flex items-center gap-2 mb-3">
                  <Sparkles className="w-4 h-4 text-primary" />
                  <span className="text-sm text-primary">{suggestion.category}</span>
                </div>
                <p className="text-foreground mb-4">{suggestion.text}</p>
                <div className="flex gap-2">
                  <button className="flex-1 py-2.5 border border-border rounded-xl hover:bg-muted transition-colors text-sm">
                    Copy
                  </button>
                  <button className="flex-1 py-2.5 bg-gradient-to-r from-primary to-secondary text-white rounded-xl hover:shadow-md transition-all text-sm">
                    Use This
                  </button>
                </div>
              </motion.div>
            ))}
          </div>
        )}

        {activeTab === 'tips' && (
          <div className="space-y-4">
            {[1, 2, 3].map((i) => (
              <div key={i} className="bg-gradient-to-r from-primary/10 to-secondary/10 border border-primary/20 rounded-2xl p-5">
                <h4 className="text-foreground mb-2">Pro Tip #{i}</h4>
                <p className="text-muted-foreground text-sm">Always be authentic and show genuine interest in their passions and hobbies.</p>
              </div>
            ))}
          </div>
        )}
      </div>
    </div>
  );
}
