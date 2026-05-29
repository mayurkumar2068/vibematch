import { useState } from 'react';
import { useNavigate } from 'react-router';
import { motion, AnimatePresence } from 'motion/react';
import { Heart, Sparkles, MessageCircle, ChevronRight, ChevronLeft } from 'lucide-react';

const slides = [
  {
    icon: Heart,
    title: "AI-Powered Matching",
    description: "Our advanced AI analyzes compatibility based on personality, interests, and values to find your perfect match",
    gradient: "from-primary to-secondary"
  },
  {
    icon: Sparkles,
    title: "Smart Conversations",
    description: "Get personalized conversation starters and relationship advice powered by artificial intelligence",
    gradient: "from-secondary to-accent"
  },
  {
    icon: MessageCircle,
    title: "Meaningful Connections",
    description: "Build real relationships with verified profiles and authentic conversations in a safe environment",
    gradient: "from-accent to-primary"
  }
];

export default function OnboardingScreen() {
  const [currentSlide, setCurrentSlide] = useState(0);
  const navigate = useNavigate();

  const handleNext = () => {
    if (currentSlide < slides.length - 1) {
      setCurrentSlide(currentSlide + 1);
    } else {
      navigate('/login');
    }
  };

  const handlePrev = () => {
    if (currentSlide > 0) {
      setCurrentSlide(currentSlide - 1);
    }
  };

  const handleSkip = () => {
    navigate('/login');
  };

  const slide = slides[currentSlide];
  const Icon = slide.icon;

  return (
    <div className="h-screen w-full bg-background flex flex-col">
      {/* Header */}
      <div className="flex justify-between items-center p-6">
        <button
          onClick={handleSkip}
          className="text-muted-foreground hover:text-foreground transition-colors"
        >
          Skip
        </button>
        <div className="flex gap-2">
          {slides.map((_, index) => (
            <div
              key={index}
              className={`h-1.5 rounded-full transition-all duration-300 ${
                index === currentSlide
                  ? 'w-8 bg-primary'
                  : 'w-1.5 bg-border'
              }`}
            />
          ))}
        </div>
      </div>

      {/* Content */}
      <div className="flex-1 flex flex-col items-center justify-center px-8">
        <AnimatePresence mode="wait">
          <motion.div
            key={currentSlide}
            initial={{ opacity: 0, x: 50 }}
            animate={{ opacity: 1, x: 0 }}
            exit={{ opacity: 0, x: -50 }}
            transition={{ duration: 0.3 }}
            className="flex flex-col items-center text-center max-w-md"
          >
            {/* Icon with gradient background */}
            <motion.div
              initial={{ scale: 0 }}
              animate={{ scale: 1 }}
              transition={{ delay: 0.2, type: "spring", stiffness: 200 }}
              className={`mb-12 relative`}
            >
              <div className={`absolute inset-0 bg-gradient-to-br ${slide.gradient} opacity-20 rounded-3xl blur-2xl`} />
              <div className={`relative bg-gradient-to-br ${slide.gradient} rounded-3xl p-8`}>
                <Icon className="w-20 h-20 text-white" strokeWidth={1.5} />
              </div>
            </motion.div>

            {/* Text content */}
            <motion.h2
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.3 }}
              className="text-4xl mb-4 text-foreground"
            >
              {slide.title}
            </motion.h2>
            <motion.p
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.4 }}
              className="text-lg text-muted-foreground leading-relaxed"
            >
              {slide.description}
            </motion.p>
          </motion.div>
        </AnimatePresence>
      </div>

      {/* Navigation */}
      <div className="p-8 flex items-center justify-between gap-4">
        <button
          onClick={handlePrev}
          className={`p-3 rounded-full border border-border transition-all ${
            currentSlide === 0
              ? 'opacity-0 pointer-events-none'
              : 'opacity-100 hover:bg-muted'
          }`}
        >
          <ChevronLeft className="w-6 h-6" />
        </button>

        <button
          onClick={handleNext}
          className="flex-1 bg-gradient-to-r from-primary to-secondary text-white py-4 px-8 rounded-2xl hover:shadow-lg hover:shadow-primary/30 transition-all duration-300 flex items-center justify-center gap-2 group"
        >
          <span className="text-lg">{currentSlide === slides.length - 1 ? "Get Started" : "Continue"}</span>
          <ChevronRight className="w-5 h-5 group-hover:translate-x-1 transition-transform" />
        </button>
      </div>
    </div>
  );
}
