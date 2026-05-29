import { useNavigate } from 'react-router';
import { ArrowLeft, Heart, MessageCircle, Star, UserPlus, Sparkles } from 'lucide-react';
import { motion } from 'motion/react';

const NOTIFICATIONS = [
  { id: 1, type: 'like', user: 'Emma', message: 'liked your profile', time: '2m ago', unread: true },
  { id: 2, type: 'match', user: 'Sophia', message: 'It\'s a match! Start chatting', time: '1h ago', unread: true },
  { id: 3, type: 'message', user: 'Olivia', message: 'sent you a message', time: '3h ago', unread: false },
  { id: 4, type: 'ai', user: 'AI Assistant', message: 'has new tips for you', time: '5h ago', unread: false },
  { id: 5, type: 'like', user: 'Ava', message: 'liked your profile', time: '1d ago', unread: false },
];

const ICON_MAP = {
  like: { icon: Heart, color: 'text-secondary bg-secondary/10' },
  match: { icon: Sparkles, color: 'text-primary bg-primary/10' },
  message: { icon: MessageCircle, color: 'text-accent bg-accent/10' },
  ai: { icon: Star, color: 'text-primary bg-primary/10' },
};

export default function NotificationsScreen() {
  const navigate = useNavigate();

  return (
    <div className="min-h-screen w-full bg-background">
      {/* Header */}
      <div className="sticky top-0 z-10 bg-card/80 backdrop-blur-sm border-b border-border p-6">
        <div className="flex items-center justify-between mb-6">
          <div className="flex items-center gap-4">
            <button onClick={() => navigate(-1)} className="p-2 hover:bg-muted rounded-xl transition-colors">
              <ArrowLeft className="w-6 h-6" />
            </button>
            <h1 className="text-2xl text-foreground">Notifications</h1>
          </div>
          <button className="text-sm text-primary hover:text-primary/80">
            Mark all read
          </button>
        </div>

        {/* Tabs */}
        <div className="flex gap-2">
          <button className="px-4 py-2 bg-primary text-white rounded-xl text-sm">All</button>
          <button className="px-4 py-2 text-muted-foreground hover:bg-muted rounded-xl text-sm">Likes</button>
          <button className="px-4 py-2 text-muted-foreground hover:bg-muted rounded-xl text-sm">Messages</button>
          <button className="px-4 py-2 text-muted-foreground hover:bg-muted rounded-xl text-sm">Matches</button>
        </div>
      </div>

      {/* Notifications List */}
      <div className="p-6 space-y-3">
        {NOTIFICATIONS.map((notification, index) => {
          const { icon: Icon, color } = ICON_MAP[notification.type as keyof typeof ICON_MAP];
          return (
            <motion.button
              key={notification.id}
              initial={{ opacity: 0, x: -20 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ delay: index * 0.05 }}
              onClick={() => {
                if (notification.type === 'message' || notification.type === 'match') {
                  navigate(`/chat/${notification.id}`);
                } else if (notification.type === 'like') {
                  navigate(`/profile/${notification.id}`);
                } else if (notification.type === 'ai') {
                  navigate('/ai-assistant');
                }
              }}
              className={`w-full flex items-center gap-4 p-4 rounded-2xl transition-all hover:shadow-md ${
                notification.unread
                  ? 'bg-primary/5 border border-primary/20'
                  : 'bg-card border border-border hover:bg-muted'
              }`}
            >
              <div className={`w-12 h-12 rounded-full ${color} flex items-center justify-center shrink-0`}>
                <Icon className="w-6 h-6" />
              </div>

              <div className="flex-1 text-left">
                <p className="text-foreground">
                  <span className={notification.unread ? 'font-semibold' : ''}>{notification.user}</span>
                  {' '}{notification.message}
                </p>
                <span className="text-xs text-muted-foreground">{notification.time}</span>
              </div>

              {notification.unread && (
                <div className="w-2 h-2 bg-primary rounded-full shrink-0" />
              )}
            </motion.button>
          );
        })}
      </div>
    </div>
  );
}
