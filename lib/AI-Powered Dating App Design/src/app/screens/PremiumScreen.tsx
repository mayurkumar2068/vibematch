import { useState } from 'react';
import { useNavigate } from 'react-router';
import { motion } from 'motion/react';
import { ArrowLeft, Crown, Heart, Zap, Eye, TrendingUp, MessageCircle, Check, Sparkles } from 'lucide-react';

const FEATURES = [
  { icon: Heart, title: 'Unlimited Likes', desc: 'Like as many profiles as you want' },
  { icon: Eye, title: 'See Who Likes You', desc: 'Know who liked your profile instantly' },
  { icon: Zap, title: 'Profile Boost', desc: 'Get 10x more visibility' },
  { icon: TrendingUp, title: 'Advanced AI Matching', desc: 'Priority AI compatibility analysis' },
  { icon: MessageCircle, title: 'Priority Messages', desc: 'Your messages appear first' },
  { icon: Sparkles, title: 'Exclusive Badges', desc: 'Stand out with premium badges' },
];

const PLANS = [
  { duration: '1 Month', price: '$19.99', perMonth: '$19.99/mo', popular: false },
  { duration: '3 Months', price: '$39.99', perMonth: '$13.33/mo', popular: true, save: '33% OFF' },
  { duration: '6 Months', price: '$59.99', perMonth: '$9.99/mo', popular: false, save: '50% OFF' },
];

export default function PremiumScreen() {
  const navigate = useNavigate();
  const [selectedPlan, setSelectedPlan] = useState(1);

  return (
    <div className="min-h-screen w-full bg-background">
      {/* Header */}
      <div className="bg-gradient-to-br from-primary via-secondary to-accent p-6 text-white relative overflow-hidden">
        <div className="absolute top-0 right-0 w-64 h-64 bg-white/10 rounded-full -translate-y-1/2 translate-x-1/2" />
        <div className="absolute bottom-0 left-0 w-48 h-48 bg-white/10 rounded-full translate-y-1/2 -translate-x-1/2" />

        <button onClick={() => navigate(-1)} className="relative z-10 p-2 hover:bg-white/10 rounded-xl transition-colors mb-6">
          <ArrowLeft className="w-6 h-6" />
        </button>

        <div className="relative z-10 text-center">
          <motion.div
            initial={{ scale: 0 }}
            animate={{ scale: 1 }}
            transition={{ type: "spring", duration: 0.6 }}
            className="w-20 h-20 bg-white/20 backdrop-blur-sm rounded-full flex items-center justify-center mx-auto mb-4"
          >
            <Crown className="w-10 h-10" />
          </motion.div>

          <h1 className="text-4xl mb-2">VibeMatch Premium</h1>
          <p className="text-white/90">Unlock the full potential of AI dating</p>
        </div>
      </div>

      {/* Features */}
      <div className="p-6">
        <h3 className="text-foreground mb-4">Premium Features</h3>
        <div className="grid grid-cols-2 gap-4 mb-8">
          {FEATURES.map((feature, index) => {
            const Icon = feature.icon;
            return (
              <motion.div
                key={index}
                initial={{ opacity: 0, scale: 0.9 }}
                animate={{ opacity: 1, scale: 1 }}
                transition={{ delay: index * 0.05 }}
                className="bg-card border border-border rounded-2xl p-4"
              >
                <div className="w-10 h-10 bg-gradient-to-r from-primary to-secondary rounded-xl flex items-center justify-center mb-3">
                  <Icon className="w-5 h-5 text-white" />
                </div>
                <h4 className="text-sm text-foreground mb-1">{feature.title}</h4>
                <p className="text-xs text-muted-foreground">{feature.desc}</p>
              </motion.div>
            );
          })}
        </div>

        {/* Plans */}
        <h3 className="text-foreground mb-4">Choose Your Plan</h3>
        <div className="space-y-3 mb-8">
          {PLANS.map((plan, index) => (
            <button
              key={index}
              onClick={() => setSelectedPlan(index)}
              className={`w-full p-5 rounded-2xl border-2 transition-all relative ${
                selectedPlan === index
                  ? 'border-primary bg-primary/5'
                  : 'border-border hover:border-primary/50'
              }`}
            >
              {plan.popular && (
                <div className="absolute -top-3 left-1/2 -translate-x-1/2 px-4 py-1 bg-gradient-to-r from-primary to-secondary text-white text-xs rounded-full">
                  Most Popular
                </div>
              )}

              <div className="flex items-center justify-between">
                <div className="text-left">
                  <h4 className="text-foreground mb-1">{plan.duration}</h4>
                  <p className="text-sm text-muted-foreground">{plan.perMonth}</p>
                </div>

                <div className="text-right">
                  <div className="text-2xl text-foreground mb-1">{plan.price}</div>
                  {plan.save && (
                    <div className="text-xs text-secondary">{plan.save}</div>
                  )}
                </div>

                {selectedPlan === index && (
                  <div className="absolute right-5 top-1/2 -translate-y-1/2 w-6 h-6 bg-primary rounded-full flex items-center justify-center">
                    <Check className="w-4 h-4 text-white" />
                  </div>
                )}
              </div>
            </button>
          ))}
        </div>

        {/* CTA */}
        <button className="w-full bg-gradient-to-r from-primary to-secondary text-white py-4 rounded-2xl hover:shadow-lg hover:shadow-primary/30 transition-all duration-300 mb-4">
          Continue with {PLANS[selectedPlan].duration}
        </button>

        <p className="text-center text-xs text-muted-foreground">
          Cancel anytime. Auto-renews until cancelled.
        </p>

        {/* Benefits Summary */}
        <div className="mt-8 bg-gradient-to-r from-primary/10 to-secondary/10 border border-primary/20 rounded-2xl p-6">
          <h4 className="text-foreground mb-4 flex items-center gap-2">
            <Sparkles className="w-5 h-5 text-primary" />
            What You Get
          </h4>
          <ul className="space-y-3">
            {['Unlimited swipes & likes', '10x profile visibility', 'See who likes you first', 'Advanced AI matching', 'Priority support'].map((benefit, i) => (
              <li key={i} className="flex items-center gap-3 text-sm text-foreground">
                <div className="w-5 h-5 bg-primary/20 rounded-full flex items-center justify-center shrink-0">
                  <Check className="w-3 h-3 text-primary" />
                </div>
                {benefit}
              </li>
            ))}
          </ul>
        </div>
      </div>
    </div>
  );
}
