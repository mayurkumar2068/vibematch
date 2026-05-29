import { useNavigate, useParams } from 'react-router';
import { ArrowLeft, MapPin, Briefcase, GraduationCap, Heart, MessageCircle, Share2, MoreVertical, Sparkles, Star } from 'lucide-react';
import { motion } from 'motion/react';

const PROFILE_DATA = {
  name: 'Emma',
  age: 26,
  bio: 'Adventure seeker and coffee enthusiast ☕ | Love capturing moments through my lens 📸 | Always up for spontaneous trips ✈️',
  location: 'San Francisco, CA',
  distance: '2 km away',
  job: 'Product Designer',
  education: 'Stanford University',
  interests: ['Travel', 'Photography', 'Hiking', 'Coffee', 'Art', 'Music'],
  compatibility: 95,
  photos: [1, 2, 3, 4, 5, 6],
  verified: true
};

export default function UserProfileScreen() {
  const navigate = useNavigate();
  const { userId } = useParams();
  const isOwnProfile = userId === 'me';

  return (
    <div className="min-h-screen w-full bg-background">
      {/* Header */}
      <div className="sticky top-0 z-10 bg-card/80 backdrop-blur-sm border-b border-border p-4">
        <div className="flex items-center justify-between">
          <button onClick={() => navigate(-1)} className="p-2 hover:bg-muted rounded-xl transition-colors">
            <ArrowLeft className="w-6 h-6" />
          </button>
          <div className="flex items-center gap-2">
            {!isOwnProfile && (
              <button className="p-2 hover:bg-muted rounded-xl transition-colors">
                <Share2 className="w-5 h-5" />
              </button>
            )}
            <button
              onClick={() => navigate('/settings')}
              className="p-2 hover:bg-muted rounded-xl transition-colors"
            >
              <MoreVertical className="w-5 h-5" />
            </button>
          </div>
        </div>
      </div>

      {/* Photos Grid */}
      <div className="p-6">
        <div className="grid grid-cols-3 gap-2 mb-6">
          {PROFILE_DATA.photos.map((photo, index) => (
            <motion.div
              key={index}
              initial={{ opacity: 0, scale: 0.9 }}
              animate={{ opacity: 1, scale: 1 }}
              transition={{ delay: index * 0.05 }}
              className={`${
                index === 0 ? 'col-span-2 row-span-2' : ''
              } aspect-square bg-gradient-to-br from-primary/20 via-secondary/20 to-accent/20 rounded-2xl flex items-center justify-center text-4xl relative overflow-hidden group cursor-pointer`}
            >
              💝
              {index === 0 && PROFILE_DATA.verified && (
                <div className="absolute top-3 right-3 px-3 py-1 bg-primary rounded-full flex items-center gap-1 text-white text-xs">
                  <Star className="w-3 h-3 fill-white" />
                  Verified
                </div>
              )}
            </motion.div>
          ))}
        </div>

        {/* Profile Info */}
        <div className="mb-6">
          <div className="flex items-center justify-between mb-4">
            <div>
              <h1 className="text-3xl text-foreground mb-2">
                {PROFILE_DATA.name}, {PROFILE_DATA.age}
              </h1>
              <div className="flex items-center gap-2 text-muted-foreground mb-1">
                <MapPin className="w-4 h-4" />
                <span>{PROFILE_DATA.location}</span>
              </div>
              <span className="text-sm text-muted-foreground">{PROFILE_DATA.distance}</span>
            </div>

            {!isOwnProfile && (
              <div className="px-4 py-2 bg-gradient-to-r from-primary/10 to-secondary/10 rounded-full border border-primary/20">
                <div className="flex items-center gap-1">
                  <Sparkles className="w-4 h-4 text-primary" />
                  <span className="text-primary">{PROFILE_DATA.compatibility}% Match</span>
                </div>
              </div>
            )}
          </div>

          <p className="text-foreground leading-relaxed mb-6">{PROFILE_DATA.bio}</p>

          {/* Details */}
          <div className="space-y-3 mb-6">
            <div className="flex items-center gap-3 text-foreground">
              <Briefcase className="w-5 h-5 text-muted-foreground" />
              <span>{PROFILE_DATA.job}</span>
            </div>
            <div className="flex items-center gap-3 text-foreground">
              <GraduationCap className="w-5 h-5 text-muted-foreground" />
              <span>{PROFILE_DATA.education}</span>
            </div>
          </div>

          {/* Interests */}
          <div>
            <h3 className="text-foreground mb-3">Interests</h3>
            <div className="flex flex-wrap gap-2">
              {PROFILE_DATA.interests.map((interest) => (
                <span
                  key={interest}
                  className="px-4 py-2 bg-gradient-to-r from-primary/10 to-secondary/10 border border-primary/20 rounded-full text-sm text-foreground"
                >
                  {interest}
                </span>
              ))}
            </div>
          </div>
        </div>

        {/* Action Buttons */}
        {!isOwnProfile && (
          <div className="grid grid-cols-2 gap-4 sticky bottom-6">
            <button
              onClick={() => navigate(`/compatibility/${userId}`)}
              className="py-4 border-2 border-primary rounded-2xl hover:bg-primary/5 transition-all flex items-center justify-center gap-2"
            >
              <Sparkles className="w-5 h-5 text-primary" />
              <span className="text-primary">AI Match</span>
            </button>
            <button
              onClick={() => navigate(`/chat/${userId}`)}
              className="py-4 bg-gradient-to-r from-primary to-secondary text-white rounded-2xl hover:shadow-lg hover:shadow-primary/30 transition-all flex items-center justify-center gap-2"
            >
              <MessageCircle className="w-5 h-5" />
              <span>Message</span>
            </button>
          </div>
        )}

        {isOwnProfile && (
          <button
            onClick={() => navigate('/settings')}
            className="w-full py-4 bg-gradient-to-r from-primary to-secondary text-white rounded-2xl hover:shadow-lg hover:shadow-primary/30 transition-all"
          >
            Edit Profile
          </button>
        )}
      </div>
    </div>
  );
}
