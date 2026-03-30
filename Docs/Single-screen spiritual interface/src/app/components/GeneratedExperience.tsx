import { motion } from 'motion/react';
import { Headphones, BookOpen, Heart } from 'lucide-react';

interface GeneratedExperienceProps {
  userInput: string;
  onScriptureClick?: (reference: string, verse: string) => void;
}

export function GeneratedExperience({ userInput, onScriptureClick }: GeneratedExperienceProps) {
  // Mock generated content based on user input
  const content = {
    reflection: "That feeling of everything piling up... it's heavy.",
    scripture: {
      text: "Come to me, all who are weary and burdened, and I will give you rest.",
      reference: "Matthew 11:28"
    },
    prayer: "Lord, help me release what I can't control and find rest in You.",
    actionStep: "Choose one thing to release today."
  };

  return (
    <motion.div
      className="w-full px-6 pb-8"
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.6, ease: [0.4, 0, 0.2, 1], delay: 0.3 }}
    >
      {/* Reflection */}
      <motion.div
        className="mb-8"
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        transition={{ delay: 0.5 }}
      >
        <p className="text-lg text-amber-950/70 leading-relaxed italic">
          {content.reflection}
        </p>
      </motion.div>

      {/* Scripture - Now Interactive */}
      <motion.button
        onClick={() => onScriptureClick?.(content.scripture.reference, content.scripture.text)}
        className="w-full bg-gradient-to-br from-amber-50/80 to-white/60 backdrop-blur-sm rounded-3xl p-8 mb-8 shadow-sm hover:shadow-md transition-all text-left active:scale-[0.98]"
        initial={{ opacity: 0, y: 10 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.7 }}
        whileHover={{ scale: 1.01 }}
        whileTap={{ scale: 0.98 }}
      >
        <div className="flex items-start justify-between gap-4 mb-3">
          <p className="text-xl text-amber-950/90 leading-relaxed font-serif flex-1" style={{ fontFamily: 'var(--font-serif)' }}>
            "{content.scripture.text}"
          </p>
          <BookOpen className="w-5 h-5 text-amber-900/30 flex-shrink-0 mt-1" strokeWidth={1.5} />
        </div>
        <p className="text-sm text-amber-900/50 tracking-wide">
          — {content.scripture.reference}
        </p>
        <p className="text-xs text-amber-900/40 mt-2">
          Tap to read more
        </p>
      </motion.button>

      {/* Prayer */}
      <motion.div
        className="mb-8"
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        transition={{ delay: 0.9 }}
      >
        <p className="text-base text-amber-950/70 leading-relaxed">
          {content.prayer}
        </p>
      </motion.div>

      {/* Action Step */}
      <motion.div
        className="bg-white/50 backdrop-blur-sm rounded-2xl p-6 mb-8 shadow-sm"
        initial={{ opacity: 0, y: 10 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 1.1 }}
      >
        <p className="text-base text-amber-950/90">
          {content.actionStep}
        </p>
      </motion.div>

      {/* Action Buttons */}
      <motion.div
        className="flex items-center justify-center gap-6"
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        transition={{ delay: 1.3 }}
      >
        <button className="flex flex-col items-center gap-2 text-amber-900/60 hover:text-amber-900/80 transition-colors">
          <div className="w-12 h-12 rounded-full bg-white/60 backdrop-blur-sm flex items-center justify-center shadow-sm">
            <Headphones className="w-5 h-5" strokeWidth={1.5} />
          </div>
          <span className="text-xs">Listen</span>
        </button>
        
        <button className="flex flex-col items-center gap-2 text-amber-900/60 hover:text-amber-900/80 transition-colors">
          <div className="w-12 h-12 rounded-full bg-white/60 backdrop-blur-sm flex items-center justify-center shadow-sm">
            <BookOpen className="w-5 h-5" strokeWidth={1.5} />
          </div>
          <span className="text-xs">Journal</span>
        </button>
        
        <button className="flex flex-col items-center gap-2 text-amber-900/60 hover:text-amber-900/80 transition-colors">
          <div className="w-12 h-12 rounded-full bg-white/60 backdrop-blur-sm flex items-center justify-center shadow-sm">
            <Heart className="w-5 h-5" strokeWidth={1.5} />
          </div>
          <span className="text-xs">Save</span>
        </button>
      </motion.div>
    </motion.div>
  );
}