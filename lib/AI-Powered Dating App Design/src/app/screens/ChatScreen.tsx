import { useState } from 'react';
import { useNavigate, useParams } from 'react-router';
import { motion } from 'motion/react';
import { ArrowLeft, Send, Smile, Mic, Image as ImageIcon, Phone, Video, Sparkles, MoreVertical } from 'lucide-react';

const MOCK_MESSAGES = [
  { id: 1, text: "Hey! I loved your travel photos 📸", sender: 'them', time: '10:30 AM' },
  { id: 2, text: "Thanks! Have you been to Bali?", sender: 'me', time: '10:32 AM' },
  { id: 3, text: "Not yet, but it's on my bucket list! 🏝️", sender: 'them', time: '10:33 AM' },
  { id: 4, text: "You should definitely go! The sunsets are incredible", sender: 'me', time: '10:35 AM' },
  { id: 5, text: "I'm planning a trip next month actually!", sender: 'them', time: '10:36 AM' },
];

const AI_SUGGESTIONS = [
  "That sounds amazing! What's your favorite travel destination?",
  "I'd love to hear more about your photography!",
  "We should grab coffee and chat about travel stories ☕"
];

export default function ChatScreen() {
  const navigate = useNavigate();
  const { chatId } = useParams();
  const [message, setMessage] = useState('');
  const [showAI, setShowAI] = useState(false);

  const handleSend = () => {
    if (message.trim()) {
      console.log('Sending:', message);
      setMessage('');
    }
  };

  return (
    <div className="h-screen w-full bg-background flex flex-col">
      {/* Header */}
      <div className="bg-card border-b border-border p-4">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-3">
            <button onClick={() => navigate(-1)} className="p-2 hover:bg-muted rounded-xl transition-colors">
              <ArrowLeft className="w-6 h-6" />
            </button>
            <button
              onClick={() => navigate(`/profile/${chatId}`)}
              className="flex items-center gap-3 hover:bg-muted rounded-xl p-2 transition-colors"
            >
              <div className="relative">
                <div className="w-12 h-12 rounded-full bg-gradient-to-br from-primary/20 to-secondary/20 flex items-center justify-center text-xl">
                  💝
                </div>
                <span className="absolute bottom-0 right-0 w-3 h-3 bg-success rounded-full border-2 border-card" />
              </div>
              <div className="text-left">
                <h3 className="text-foreground">Emma</h3>
                <p className="text-xs text-success">Online</p>
              </div>
            </button>
          </div>

          <div className="flex items-center gap-2">
            <button className="p-2.5 hover:bg-muted rounded-xl transition-colors">
              <Phone className="w-5 h-5" />
            </button>
            <button className="p-2.5 hover:bg-muted rounded-xl transition-colors">
              <Video className="w-5 h-5" />
            </button>
            <button className="p-2.5 hover:bg-muted rounded-xl transition-colors">
              <MoreVertical className="w-5 h-5" />
            </button>
          </div>
        </div>
      </div>

      {/* Messages */}
      <div className="flex-1 overflow-y-auto p-4 space-y-4">
        {/* Date Divider */}
        <div className="flex items-center justify-center mb-6">
          <span className="text-xs text-muted-foreground bg-muted px-4 py-2 rounded-full">Today</span>
        </div>

        {MOCK_MESSAGES.map((msg, index) => (
          <motion.div
            key={msg.id}
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ delay: index * 0.1 }}
            className={`flex ${msg.sender === 'me' ? 'justify-end' : 'justify-start'}`}
          >
            <div className={`max-w-[75%] ${msg.sender === 'me' ? 'order-2' : 'order-1'}`}>
              <div className={`rounded-3xl px-5 py-3 ${
                msg.sender === 'me'
                  ? 'bg-gradient-to-r from-primary to-secondary text-white rounded-br-md'
                  : 'bg-card border border-border rounded-bl-md'
              }`}>
                <p className={msg.sender === 'me' ? 'text-white' : 'text-foreground'}>{msg.text}</p>
              </div>
              <p className={`text-xs text-muted-foreground mt-1 ${msg.sender === 'me' ? 'text-right' : 'text-left'}`}>
                {msg.time}
              </p>
            </div>
          </motion.div>
        ))}

        {/* Typing Indicator */}
        <div className="flex justify-start">
          <div className="bg-card border border-border rounded-3xl rounded-bl-md px-5 py-3 flex gap-1">
            {[0, 1, 2].map((i) => (
              <motion.div
                key={i}
                className="w-2 h-2 bg-muted-foreground rounded-full"
                animate={{ y: [0, -5, 0] }}
                transition={{ duration: 0.6, repeat: Infinity, delay: i * 0.15 }}
              />
            ))}
          </div>
        </div>
      </div>

      {/* AI Suggestions */}
      {showAI && (
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          className="px-4 pb-2"
        >
          <div className="bg-gradient-to-r from-primary/10 to-secondary/10 border border-primary/20 rounded-2xl p-4">
            <div className="flex items-center gap-2 mb-3">
              <Sparkles className="w-4 h-4 text-primary" />
              <span className="text-sm text-primary">AI Suggestions</span>
            </div>
            <div className="space-y-2">
              {AI_SUGGESTIONS.map((suggestion, index) => (
                <button
                  key={index}
                  onClick={() => {
                    setMessage(suggestion);
                    setShowAI(false);
                  }}
                  className="w-full text-left text-sm text-foreground bg-card hover:bg-muted rounded-xl px-4 py-2.5 transition-colors border border-border"
                >
                  {suggestion}
                </button>
              ))}
            </div>
          </div>
        </motion.div>
      )}

      {/* Input */}
      <div className="bg-card border-t border-border p-4">
        <div className="flex items-center gap-2">
          <button
            onClick={() => setShowAI(!showAI)}
            className={`p-2.5 rounded-xl transition-all ${
              showAI
                ? 'bg-gradient-to-r from-primary/20 to-secondary/20 text-primary'
                : 'hover:bg-muted'
            }`}
          >
            <Sparkles className="w-5 h-5" />
          </button>

          <div className="flex-1 flex items-center gap-2 bg-background border border-border rounded-2xl px-4 py-3">
            <input
              type="text"
              value={message}
              onChange={(e) => setMessage(e.target.value)}
              onKeyPress={(e) => e.key === 'Enter' && handleSend()}
              placeholder="Type a message..."
              className="flex-1 bg-transparent focus:outline-none"
            />
            <button className="p-1 hover:bg-muted rounded-lg transition-colors">
              <Smile className="w-5 h-5 text-muted-foreground" />
            </button>
            <button className="p-1 hover:bg-muted rounded-lg transition-colors">
              <ImageIcon className="w-5 h-5 text-muted-foreground" />
            </button>
          </div>

          {message ? (
            <button
              onClick={handleSend}
              className="p-3 bg-gradient-to-r from-primary to-secondary rounded-xl hover:shadow-lg hover:shadow-primary/30 transition-all"
            >
              <Send className="w-5 h-5 text-white" />
            </button>
          ) : (
            <button className="p-3 hover:bg-muted rounded-xl transition-colors">
              <Mic className="w-5 h-5" />
            </button>
          )}
        </div>
      </div>
    </div>
  );
}
