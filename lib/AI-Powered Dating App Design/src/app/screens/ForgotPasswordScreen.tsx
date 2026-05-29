import { useState } from 'react';
import { useNavigate } from 'react-router';
import { motion } from 'motion/react';
import { Mail, ArrowLeft, Sparkles } from 'lucide-react';

export default function ForgotPasswordScreen() {
  const navigate = useNavigate();
  const [email, setEmail] = useState('');
  const [sent, setSent] = useState(false);

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    setSent(true);
  };

  return (
    <div className="min-h-screen w-full bg-background flex flex-col">
      <div className="p-6 flex items-center gap-4">
        <button onClick={() => navigate(-1)} className="p-2 hover:bg-muted rounded-xl transition-colors">
          <ArrowLeft className="w-6 h-6" />
        </button>
        <div className="flex items-center gap-3">
          <div className="bg-gradient-to-br from-primary to-secondary rounded-2xl p-3">
            <Sparkles className="w-6 h-6 text-white" />
          </div>
          <span className="text-2xl text-foreground">VibeMatch AI</span>
        </div>
      </div>

      <div className="flex-1 flex flex-col justify-center px-8">
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          className="max-w-md mx-auto w-full"
        >
          {!sent ? (
            <>
              <h1 className="text-4xl mb-3 text-foreground">Forgot Password?</h1>
              <p className="text-muted-foreground mb-8">
                No worries! Enter your email and we'll send you reset instructions
              </p>

              <form onSubmit={handleSubmit} className="space-y-6">
                <div>
                  <label className="text-sm text-muted-foreground mb-2 block">Email</label>
                  <div className="relative">
                    <Mail className="absolute left-4 top-1/2 -translate-y-1/2 w-5 h-5 text-muted-foreground" />
                    <input
                      type="email"
                      value={email}
                      onChange={(e) => setEmail(e.target.value)}
                      placeholder="Enter your email"
                      className="w-full bg-card border border-border rounded-2xl pl-12 pr-4 py-4 focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all"
                    />
                  </div>
                </div>

                <button
                  type="submit"
                  className="w-full bg-gradient-to-r from-primary to-secondary text-white py-4 rounded-2xl hover:shadow-lg hover:shadow-primary/30 transition-all duration-300"
                >
                  Send Reset Link
                </button>
              </form>
            </>
          ) : (
            <div className="text-center">
              <motion.div
                initial={{ scale: 0 }}
                animate={{ scale: 1 }}
                className="w-20 h-20 bg-gradient-to-br from-primary/10 to-secondary/10 rounded-full flex items-center justify-center mx-auto mb-8"
              >
                <Mail className="w-10 h-10 text-primary" />
              </motion.div>

              <h1 className="text-4xl mb-3 text-foreground">Check your email</h1>
              <p className="text-muted-foreground mb-8">
                We've sent password reset instructions to<br/>
                <span className="text-foreground">{email}</span>
              </p>

              <button
                onClick={() => navigate('/login')}
                className="w-full bg-gradient-to-r from-primary to-secondary text-white py-4 rounded-2xl hover:shadow-lg hover:shadow-primary/30 transition-all duration-300"
              >
                Back to Login
              </button>

              <p className="text-muted-foreground mt-6">
                Didn't receive email?{' '}
                <button
                  onClick={() => setSent(false)}
                  className="text-primary hover:text-primary/80"
                >
                  Try again
                </button>
              </p>
            </div>
          )}
        </motion.div>
      </div>
    </div>
  );
}
