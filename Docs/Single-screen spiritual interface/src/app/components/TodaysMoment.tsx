import { motion } from 'motion/react';

interface TodaysMomentProps {
  onReadMore: () => void;
}

export function TodaysMoment({ onReadMore }: TodaysMomentProps) {
  return (
    <motion.div
      className="w-full px-6 pt-32"
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.8, ease: [0.4, 0, 0.2, 1] }}
    >
      <div className="text-center">
        <motion.p
          className="text-sm tracking-widest text-amber-900/50 mb-6 uppercase"
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          transition={{ delay: 0.3 }}
        >
          Today's Moment
        </motion.p>
        
        <motion.h2
          className="text-2xl text-amber-950/90 mb-12 leading-relaxed px-8"
          initial={{ opacity: 0, y: 10 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.5 }}
        >
          Start your morning with stillness...
        </motion.h2>

        <motion.button
          onClick={onReadMore}
          className="bg-slate-700/80 hover:bg-slate-700/90 text-white/90 px-8 py-3 rounded-full text-base transition-all shadow-lg"
          initial={{ opacity: 0, scale: 0.9 }}
          animate={{ opacity: 1, scale: 1 }}
          transition={{ delay: 0.7 }}
        >
          Read More
        </motion.button>
      </div>
    </motion.div>
  );
}
