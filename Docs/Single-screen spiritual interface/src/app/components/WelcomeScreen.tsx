import { motion } from 'motion/react';
import { Compass, Sparkles } from 'lucide-react';

interface WelcomeScreenProps {
  onGetStarted: () => void;
}

export function WelcomeScreen({ onGetStarted }: WelcomeScreenProps) {
  return (
    <motion.div
      className="fixed inset-0 z-50 bg-gradient-to-br from-amber-100 via-orange-50 to-blue-100 flex items-center justify-center px-6"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      exit={{ opacity: 0 }}
      transition={{ duration: 0.8 }}
    >
      <div className="text-center max-w-md">
        <motion.div
          className="inline-flex items-center justify-center w-20 h-20 rounded-full bg-amber-900/10 mb-8"
          initial={{ scale: 0 }}
          animate={{ scale: 1 }}
          transition={{ delay: 0.2, type: 'spring', stiffness: 200 }}
        >
          <Compass className="w-10 h-10 text-amber-700/70" strokeWidth={1.5} />
        </motion.div>

        <motion.h1
          className="text-3xl text-amber-950/90 mb-4"
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.4 }}
        >
          Welcome to Waypoint
        </motion.h1>

        <motion.p
          className="text-base text-amber-900/70 leading-relaxed mb-8"
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.5 }}
        >
          A spiritual companion for moments when you need guidance, peace, or clarity. Share what's on your heart, and receive thoughtful reflection with scripture.
        </motion.p>

        <motion.div
          className="space-y-4 mb-8"
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          transition={{ delay: 0.6 }}
        >
          <div className="flex items-start gap-3 text-left">
            <Sparkles className="w-5 h-5 text-amber-700/60 flex-shrink-0 mt-0.5" strokeWidth={1.5} />
            <p className="text-sm text-amber-900/70">
              Express what you're going through in your own words
            </p>
          </div>
          <div className="flex items-start gap-3 text-left">
            <Sparkles className="w-5 h-5 text-amber-700/60 flex-shrink-0 mt-0.5" strokeWidth={1.5} />
            <p className="text-sm text-amber-900/70">
              Receive personalized scripture and reflections
            </p>
          </div>
          <div className="flex items-start gap-3 text-left">
            <Sparkles className="w-5 h-5 text-amber-700/60 flex-shrink-0 mt-0.5" strokeWidth={1.5} />
            <p className="text-sm text-amber-900/70">
              Return to past moments whenever you need them
            </p>
          </div>
        </motion.div>

        <motion.button
          onClick={onGetStarted}
          className="bg-amber-900/90 hover:bg-amber-900 text-white px-8 py-4 rounded-2xl text-base transition-all shadow-lg hover:shadow-xl"
          initial={{ opacity: 0, scale: 0.9 }}
          animate={{ opacity: 1, scale: 1 }}
          transition={{ delay: 0.8 }}
        >
          Begin Your Journey
        </motion.button>
      </div>
    </motion.div>
  );
}
