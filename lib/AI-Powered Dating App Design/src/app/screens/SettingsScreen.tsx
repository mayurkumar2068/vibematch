import { useState } from 'react';
import { useNavigate } from 'react-router';
import { ArrowLeft, User, Bell, Lock, Heart, HelpCircle, LogOut, ChevronRight, Crown, Shield, Eye, MapPin, Sliders } from 'lucide-react';

const SETTINGS_SECTIONS = [
  {
    title: 'Account',
    items: [
      { icon: User, label: 'Edit Profile', path: '/profile/me' },
      { icon: Crown, label: 'Upgrade to Premium', path: '/premium', highlight: true },
      { icon: Eye, label: 'Privacy Settings', path: '/settings' },
    ]
  },
  {
    title: 'Preferences',
    items: [
      { icon: Sliders, label: 'Match Preferences', path: '/settings' },
      { icon: MapPin, label: 'Location Settings', path: '/settings' },
      { icon: Bell, label: 'Notifications', path: '/settings' },
    ]
  },
  {
    title: 'Safety & Privacy',
    items: [
      { icon: Shield, label: 'Blocked Users', path: '/settings' },
      { icon: Lock, label: 'Account Security', path: '/settings' },
      { icon: Heart, label: 'Data & Privacy', path: '/settings' },
    ]
  },
  {
    title: 'Support',
    items: [
      { icon: HelpCircle, label: 'Help & Support', path: '/settings' },
      { icon: LogOut, label: 'Log Out', path: '/login', danger: true },
    ]
  },
];

export default function SettingsScreen() {
  const navigate = useNavigate();
  const [notificationsEnabled, setNotificationsEnabled] = useState(true);

  return (
    <div className="min-h-screen w-full bg-background">
      {/* Header */}
      <div className="sticky top-0 z-10 bg-card/80 backdrop-blur-sm border-b border-border p-6">
        <div className="flex items-center gap-4">
          <button onClick={() => navigate(-1)} className="p-2 hover:bg-muted rounded-xl transition-colors">
            <ArrowLeft className="w-6 h-6" />
          </button>
          <h1 className="text-2xl text-foreground">Settings</h1>
        </div>
      </div>

      {/* Profile Summary */}
      <div className="p-6 border-b border-border">
        <button
          onClick={() => navigate('/profile/me')}
          className="w-full flex items-center gap-4 p-4 bg-gradient-to-r from-primary/10 to-secondary/10 border border-primary/20 rounded-2xl hover:from-primary/20 hover:to-secondary/20 transition-all"
        >
          <div className="w-16 h-16 rounded-full bg-gradient-to-br from-primary/30 to-secondary/30 flex items-center justify-center text-3xl">
            💝
          </div>
          <div className="flex-1 text-left">
            <h3 className="text-foreground mb-1">You</h3>
            <p className="text-sm text-muted-foreground">View and edit your profile</p>
          </div>
          <ChevronRight className="w-5 h-5 text-muted-foreground" />
        </button>
      </div>

      {/* Settings Sections */}
      <div className="p-6 space-y-8">
        {SETTINGS_SECTIONS.map((section, sectionIndex) => (
          <div key={sectionIndex}>
            <h3 className="text-sm text-muted-foreground mb-3 px-2">{section.title}</h3>
            <div className="space-y-2">
              {section.items.map((item, itemIndex) => {
                const Icon = item.icon;
                return (
                  <button
                    key={itemIndex}
                    onClick={() => navigate(item.path)}
                    className={`w-full flex items-center gap-4 p-4 rounded-2xl transition-all ${
                      item.highlight
                        ? 'bg-gradient-to-r from-primary/10 to-secondary/10 border border-primary/20 hover:from-primary/20 hover:to-secondary/20'
                        : 'bg-card border border-border hover:bg-muted'
                    }`}
                  >
                    <div className={`w-10 h-10 rounded-xl flex items-center justify-center ${
                      item.highlight
                        ? 'bg-gradient-to-r from-primary to-secondary'
                        : item.danger
                        ? 'bg-destructive/10'
                        : 'bg-muted'
                    }`}>
                      <Icon className={`w-5 h-5 ${
                        item.highlight
                          ? 'text-white'
                          : item.danger
                          ? 'text-destructive'
                          : 'text-foreground'
                      }`} />
                    </div>
                    <span className={`flex-1 text-left ${
                      item.danger ? 'text-destructive' : item.highlight ? 'text-primary' : 'text-foreground'
                    }`}>
                      {item.label}
                    </span>
                    <ChevronRight className={`w-5 h-5 ${
                      item.danger ? 'text-destructive' : 'text-muted-foreground'
                    }`} />
                  </button>
                );
              })}
            </div>
          </div>
        ))}

        {/* Quick Toggles */}
        <div>
          <h3 className="text-sm text-muted-foreground mb-3 px-2">Quick Settings</h3>
          <div className="bg-card border border-border rounded-2xl overflow-hidden">
            <div className="flex items-center justify-between p-4 border-b border-border">
              <div className="flex items-center gap-3">
                <Bell className="w-5 h-5 text-foreground" />
                <span className="text-foreground">Push Notifications</span>
              </div>
              <button
                onClick={() => setNotificationsEnabled(!notificationsEnabled)}
                className={`w-12 h-7 rounded-full transition-all ${
                  notificationsEnabled ? 'bg-primary' : 'bg-border'
                }`}
              >
                <div className={`w-5 h-5 bg-white rounded-full shadow-sm transition-transform ${
                  notificationsEnabled ? 'translate-x-6' : 'translate-x-1'
                }`} />
              </button>
            </div>
          </div>
        </div>

        {/* App Info */}
        <div className="text-center text-sm text-muted-foreground space-y-2 pt-4">
          <p>VibeMatch AI v1.0.0</p>
          <div className="flex items-center justify-center gap-4">
            <button className="hover:text-foreground transition-colors">Terms</button>
            <span>•</span>
            <button className="hover:text-foreground transition-colors">Privacy</button>
            <span>•</span>
            <button className="hover:text-foreground transition-colors">Help</button>
          </div>
        </div>
      </div>
    </div>
  );
}
