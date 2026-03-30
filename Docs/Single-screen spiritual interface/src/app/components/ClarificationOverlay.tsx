import { motion } from 'motion/react';

interface ClarificationOverlayProps {
  onSelect: (choice: string) => void;
  onDismiss: () => void;
}

export function ClarificationOverlay({ onSelect, onDismiss }: ClarificationOverlayProps) {
  return (
    <motion.div
      className="fixed inset-0 z-50 flex items-center justify-center px-6"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      exit={{ opacity: 0 }}
      transition={{ duration: 0.3 }}
      onClick={onDismiss}
    >
      {/* Backdrop */}
      <div className="absolute inset-0 bg-slate-900/40 backdrop-blur-md" />
      
      {/* Content */}
      <motion.div
        className="relative bg-gradient-to-br from-slate-700/90 to-slate-800/90 backdrop-blur-xl rounded-3xl p-8 max-w-sm w-full shadow-2xl"
        initial={{ scale: 0.9, y: 20 }}
        animate={{ scale: 1, y: 0 }}
        exit={{ scale: 0.9, y: 20 }}
        transition={{ duration: 0.4, ease: [0.4, 0, 0.2, 1] }}
        onClick={(e) => e.stopPropagation()}
      >
        <h3 className="text-xl text-white/90 mb-6 leading-relaxed">
          Is this more about fear... or uncertainty?
        </h3>
        
        <div className="space-y-3 mb-6">
          <button
            onClick={() => onSelect('fear')}
            className="w-full bg-slate-800/80 hover:bg-slate-700/80 text-white/90 rounded-2xl px-6 py-4 text-base transition-all shadow-lg hover:shadow-xl"
          >
            Fear
          </button>
          <button
            onClick={() => onSelect('uncertainty')}
            className="w-full bg-slate-800/80 hover:bg-slate-700/80 text-white/90 rounded-2xl px-6 py-4 text-base transition-all shadow-lg hover:shadow-xl"
          >
            Uncertainty
          </button>
        </div>

        <div className="border-t border-white/10 pt-6">
          <h4 className="text-base text-white/70 mb-3">
            Is it about something specific... or everything at once?
          </h4>
          <div className="flex gap-3">
            <button
              onClick={() => onSelect('specific')}
              className="flex-1 bg-slate-800/60 hover:bg-slate-700/60 text-white/80 rounded-xl px-4 py-3 text-sm transition-all"
            >
              Something specific
            </button>
            <button
              onClick={() => onSelect('everything')}
              className="flex-1 bg-slate-800/60 hover:bg-slate-700/60 text-white/80 rounded-xl px-4 py-3 text-sm transition-all"
            >
              Everything at once
            </button>
          </div>
        </div>
      </motion.div>
    </motion.div>
  );
}
