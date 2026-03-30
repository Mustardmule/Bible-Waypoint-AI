import { motion } from 'motion/react';
import { X } from 'lucide-react';

interface SettingsPanelProps {
  isOpen: boolean;
  onClose: () => void;
}

export function SettingsPanel({ isOpen, onClose }: SettingsPanelProps) {
  if (!isOpen) return null;

  return (
    <motion.div
      className="fixed inset-0 z-50 flex items-end"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      exit={{ opacity: 0 }}
      onClick={onClose}
    >
      {/* Backdrop */}
      <div className="absolute inset-0 bg-slate-900/20 backdrop-blur-sm" />
      
      {/* Panel */}
      <motion.div
        className="relative w-full bg-white rounded-t-3xl shadow-2xl"
        initial={{ y: '100%' }}
        animate={{ y: 0 }}
        exit={{ y: '100%' }}
        transition={{ type: 'spring', damping: 30, stiffness: 300 }}
        onClick={(e) => e.stopPropagation()}
      >
        <div className="px-6 py-8">
          {/* Header */}
          <div className="flex items-center justify-between mb-8">
            <h2 className="text-xl text-amber-950/90">Settings</h2>
            <button
              onClick={onClose}
              className="text-amber-900/40 hover:text-amber-900/60 transition-colors"
            >
              <X className="w-6 h-6" strokeWidth={1.5} />
            </button>
          </div>

          {/* Settings List */}
          <div className="space-y-6">
            <div>
              <label className="block text-sm text-amber-900/60 mb-2">Tone</label>
              <select className="w-full bg-amber-50/50 border border-amber-900/10 rounded-xl px-4 py-3 text-amber-950/80 focus:outline-none focus:ring-2 focus:ring-amber-700/20">
                <option>Gentle & Comforting</option>
                <option>Direct & Clear</option>
                <option>Contemplative</option>
              </select>
            </div>

            <div>
              <label className="block text-sm text-amber-900/60 mb-2">Experience Depth</label>
              <select className="w-full bg-amber-50/50 border border-amber-900/10 rounded-xl px-4 py-3 text-amber-950/80 focus:outline-none focus:ring-2 focus:ring-amber-700/20">
                <option>Brief Moment</option>
                <option>Full Reflection</option>
                <option>Extended Study</option>
              </select>
            </div>

            <div>
              <label className="block text-sm text-amber-900/60 mb-2">Scripture Translation</label>
              <select className="w-full bg-amber-50/50 border border-amber-900/10 rounded-xl px-4 py-3 text-amber-950/80 focus:outline-none focus:ring-2 focus:ring-amber-700/20">
                <option>NIV</option>
                <option>ESV</option>
                <option>KJV</option>
                <option>NLT</option>
                <option>NKJV</option>
              </select>
            </div>

            <div className="flex items-center justify-between py-2">
              <span className="text-base text-amber-950/80">Include Prayer</span>
              <button className="relative w-12 h-7 bg-amber-700 rounded-full shadow-inner">
                <div className="absolute top-1 right-1 w-5 h-5 bg-white rounded-full shadow-sm" />
              </button>
            </div>

            <div className="flex items-center justify-between py-2">
              <span className="text-base text-amber-950/80">Daily Reminders</span>
              <button className="relative w-12 h-7 bg-amber-200 rounded-full shadow-inner">
                <div className="absolute top-1 left-1 w-5 h-5 bg-white rounded-full shadow-sm" />
              </button>
            </div>
          </div>
        </div>
      </motion.div>
    </motion.div>
  );
}
