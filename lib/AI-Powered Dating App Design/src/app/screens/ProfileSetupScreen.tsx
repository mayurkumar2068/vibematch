import { useState } from 'react';
import { useNavigate } from 'react-router';
import { motion } from 'motion/react';
import { Camera, Plus, X, Sparkles } from 'lucide-react';

const INTERESTS = [
  'Travel', 'Music', 'Movies', 'Fitness', 'Cooking', 'Reading',
  'Photography', 'Art', 'Gaming', 'Dancing', 'Yoga', 'Hiking',
  'Food', 'Coffee', 'Wine', 'Tech', 'Fashion', 'Sports'
];

export default function ProfileSetupScreen() {
  const navigate = useNavigate();
  const [step, setStep] = useState(1);
  const [photos, setPhotos] = useState<number[]>([]);
  const [selectedInterests, setSelectedInterests] = useState<string[]>([]);
  const [bio, setBio] = useState('');

  const addPhoto = () => {
    if (photos.length < 6) {
      setPhotos([...photos, photos.length + 1]);
    }
  };

  const removePhoto = (index: number) => {
    setPhotos(photos.filter((_, i) => i !== index));
  };

  const toggleInterest = (interest: string) => {
    if (selectedInterests.includes(interest)) {
      setSelectedInterests(selectedInterests.filter(i => i !== interest));
    } else if (selectedInterests.length < 10) {
      setSelectedInterests([...selectedInterests, interest]);
    }
  };

  const handleContinue = () => {
    if (step < 3) {
      setStep(step + 1);
    } else {
      navigate('/home');
    }
  };

  return (
    <div className="min-h-screen w-full bg-background flex flex-col">
      {/* Header */}
      <div className="p-6">
        <div className="flex items-center justify-between mb-6">
          <div className="flex items-center gap-3">
            <div className="bg-gradient-to-br from-primary to-secondary rounded-2xl p-3">
              <Sparkles className="w-6 h-6 text-white" />
            </div>
            <span className="text-2xl text-foreground">VibeMatch AI</span>
          </div>
          <span className="text-muted-foreground">Step {step} of 3</span>
        </div>

        {/* Progress Bar */}
        <div className="h-2 bg-muted rounded-full overflow-hidden">
          <motion.div
            className="h-full bg-gradient-to-r from-primary to-secondary"
            initial={{ width: '33%' }}
            animate={{ width: `${(step / 3) * 100}%` }}
            transition={{ duration: 0.3 }}
          />
        </div>
      </div>

      {/* Content */}
      <div className="flex-1 px-8 pb-8 overflow-y-auto">
        {step === 1 && (
          <motion.div
            initial={{ opacity: 0, x: 20 }}
            animate={{ opacity: 1, x: 0 }}
            className="max-w-md mx-auto"
          >
            <h1 className="text-4xl mb-3 text-foreground">Add your photos</h1>
            <p className="text-muted-foreground mb-8">Add at least 2 photos to continue</p>

            <div className="grid grid-cols-3 gap-4 mb-8">
              {Array.from({ length: 6 }).map((_, index) => (
                <div key={index}>
                  {photos[index] ? (
                    <div className="relative aspect-square bg-gradient-to-br from-primary/20 to-secondary/20 rounded-2xl overflow-hidden group">
                      <div className="w-full h-full flex items-center justify-center text-4xl">
                        📷
                      </div>
                      <button
                        onClick={() => removePhoto(index)}
                        className="absolute top-2 right-2 p-1.5 bg-black/50 rounded-full backdrop-blur-sm opacity-0 group-hover:opacity-100 transition-opacity"
                      >
                        <X className="w-4 h-4 text-white" />
                      </button>
                    </div>
                  ) : (
                    <button
                      onClick={addPhoto}
                      disabled={index > photos.length}
                      className="aspect-square border-2 border-dashed border-border rounded-2xl flex items-center justify-center hover:border-primary hover:bg-primary/5 transition-all disabled:opacity-50 disabled:cursor-not-allowed"
                    >
                      {index === photos.length && (
                        <Plus className="w-8 h-8 text-muted-foreground" />
                      )}
                    </button>
                  )}
                </div>
              ))}
            </div>

            <div className="bg-accent/10 border border-accent/20 rounded-2xl p-4 mb-8">
              <p className="text-sm text-accent flex items-start gap-2">
                <Camera className="w-5 h-5 shrink-0 mt-0.5" />
                <span>Upload high-quality photos showing your face clearly. First photo will be your profile picture.</span>
              </p>
            </div>
          </motion.div>
        )}

        {step === 2 && (
          <motion.div
            initial={{ opacity: 0, x: 20 }}
            animate={{ opacity: 1, x: 0 }}
            className="max-w-md mx-auto"
          >
            <h1 className="text-4xl mb-3 text-foreground">Your interests</h1>
            <p className="text-muted-foreground mb-8">Select at least 5 interests ({selectedInterests.length}/10)</p>

            <div className="flex flex-wrap gap-3 mb-8">
              {INTERESTS.map((interest) => (
                <button
                  key={interest}
                  onClick={() => toggleInterest(interest)}
                  className={`px-6 py-3 rounded-full border-2 transition-all ${
                    selectedInterests.includes(interest)
                      ? 'bg-gradient-to-r from-primary to-secondary text-white border-transparent'
                      : 'border-border hover:border-primary/50'
                  }`}
                >
                  {interest}
                </button>
              ))}
            </div>
          </motion.div>
        )}

        {step === 3 && (
          <motion.div
            initial={{ opacity: 0, x: 20 }}
            animate={{ opacity: 1, x: 0 }}
            className="max-w-md mx-auto"
          >
            <h1 className="text-4xl mb-3 text-foreground">About you</h1>
            <p className="text-muted-foreground mb-8">Write a bio to stand out</p>

            <div className="mb-6">
              <label className="text-sm text-muted-foreground mb-2 block">Bio</label>
              <textarea
                value={bio}
                onChange={(e) => setBio(e.target.value)}
                placeholder="Tell others about yourself, your passions, and what you're looking for..."
                rows={6}
                maxLength={500}
                className="w-full bg-card border border-border rounded-2xl px-4 py-4 focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all resize-none"
              />
              <p className="text-sm text-muted-foreground mt-2 text-right">{bio.length}/500</p>
            </div>

            <div className="space-y-4">
              <div>
                <label className="text-sm text-muted-foreground mb-2 block">Relationship Goal</label>
                <select className="w-full bg-card border border-border rounded-2xl px-4 py-4 focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all">
                  <option>Long-term relationship</option>
                  <option>Short-term relationship</option>
                  <option>Friendship</option>
                  <option>Not sure yet</option>
                </select>
              </div>

              <div>
                <label className="text-sm text-muted-foreground mb-2 block">Education</label>
                <input
                  type="text"
                  placeholder="e.g., Bachelor's in Computer Science"
                  className="w-full bg-card border border-border rounded-2xl px-4 py-4 focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all"
                />
              </div>

              <div>
                <label className="text-sm text-muted-foreground mb-2 block">Profession</label>
                <input
                  type="text"
                  placeholder="e.g., Software Engineer"
                  className="w-full bg-card border border-border rounded-2xl px-4 py-4 focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all"
                />
              </div>
            </div>
          </motion.div>
        )}
      </div>

      {/* Footer */}
      <div className="p-8 border-t border-border">
        <button
          onClick={handleContinue}
          disabled={(step === 1 && photos.length < 2) || (step === 2 && selectedInterests.length < 5)}
          className="w-full bg-gradient-to-r from-primary to-secondary text-white py-4 rounded-2xl hover:shadow-lg hover:shadow-primary/30 transition-all duration-300 disabled:opacity-50 disabled:cursor-not-allowed disabled:shadow-none"
        >
          {step === 3 ? 'Complete Setup' : 'Continue'}
        </button>
      </div>
    </div>
  );
}
