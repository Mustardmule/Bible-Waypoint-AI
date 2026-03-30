import { motion } from 'motion/react';
import { X, Plus, Calendar, MessageCircle } from 'lucide-react';

interface Moment {
  id: string;
  title: string;
  preview: string;
  timestamp: Date;
  userInput: string;
}

interface HistoryPanelProps {
  isOpen: boolean;
  onClose: () => void;
  moments: Moment[];
  currentMomentId: string | null;
  onSelectMoment: (moment: Moment) => void;
  onNewMoment: () => void;
}

export function HistoryPanel({
  isOpen,
  onClose,
  moments,
  currentMomentId,
  onSelectMoment,
  onNewMoment
}: HistoryPanelProps) {
  if (!isOpen) return null;

  const formatDate = (date: Date) => {
    const now = new Date();
    const diff = now.getTime() - date.getTime();
    const days = Math.floor(diff / (1000 * 60 * 60 * 24));
    
    if (days === 0) return 'Today';
    if (days === 1) return 'Yesterday';
    if (days < 7) return `${days} days ago`;
    
    return date.toLocaleDateString('en-US', { month: 'short', day: 'numeric' });
  };

  // Group moments by date
  const groupedMoments = moments.reduce((acc, moment) => {
    const dateKey = formatDate(moment.timestamp);
    if (!acc[dateKey]) acc[dateKey] = [];
    acc[dateKey].push(moment);
    return acc;
  }, {} as Record<string, Moment[]>);

  return (
    <motion.div
      className="fixed inset-0 z-50 flex"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      exit={{ opacity: 0 }}
    >
      {/* Backdrop */}
      <div 
        className="absolute inset-0 bg-slate-900/20 backdrop-blur-sm"
        onClick={onClose}
      />
      
      {/* Panel */}
      <motion.div
        className="relative w-full max-w-sm bg-gradient-to-br from-white via-amber-50/30 to-amber-100/40 shadow-2xl overflow-hidden"
        initial={{ x: '-100%' }}
        animate={{ x: 0 }}
        exit={{ x: '-100%' }}
        transition={{ type: 'spring', damping: 30, stiffness: 300 }}
      >
        <div className="h-full flex flex-col">
          {/* Header */}
          <div className="px-6 py-6 border-b border-amber-900/10">
            <div className="flex items-center justify-between mb-4">
              <h2 className="text-xl text-amber-950/90">Your Waypoints</h2>
              <button
                onClick={onClose}
                className="text-amber-900/40 hover:text-amber-900/60 transition-colors"
              >
                <X className="w-6 h-6" strokeWidth={1.5} />
              </button>
            </div>
            
            {/* New Moment Button */}
            <button
              onClick={onNewMoment}
              className="w-full bg-amber-900/90 hover:bg-amber-900 text-white rounded-2xl px-5 py-3 text-base transition-all shadow-sm flex items-center justify-center gap-2"
            >
              <Plus className="w-5 h-5" strokeWidth={2} />
              New Moment
            </button>
          </div>

          {/* Moments List */}
          <div className="flex-1 overflow-y-auto px-6 py-4">
            {moments.length === 0 ? (
              <div className="flex flex-col items-center justify-center h-full text-center px-8">
                <MessageCircle className="w-12 h-12 text-amber-900/20 mb-4" strokeWidth={1.5} />
                <p className="text-base text-amber-900/50">
                  Your spiritual moments will appear here
                </p>
              </div>
            ) : (
              <div className="space-y-6">
                {Object.entries(groupedMoments).map(([dateKey, dateMoments]) => (
                  <div key={dateKey}>
                    <div className="flex items-center gap-2 mb-3">
                      <Calendar className="w-3.5 h-3.5 text-amber-900/40" strokeWidth={1.5} />
                      <h3 className="text-xs tracking-wider text-amber-900/50 uppercase">
                        {dateKey}
                      </h3>
                    </div>
                    
                    <div className="space-y-2">
                      {dateMoments.map((moment) => (
                        <button
                          key={moment.id}
                          onClick={() => onSelectMoment(moment)}
                          className={`w-full text-left bg-white/60 hover:bg-white/80 backdrop-blur-sm rounded-xl p-4 transition-all ${
                            currentMomentId === moment.id 
                              ? 'ring-2 ring-amber-700/30 bg-white/80' 
                              : ''
                          }`}
                        >
                          <h4 className="text-sm text-amber-950/90 mb-1 line-clamp-1">
                            {moment.title}
                          </h4>
                          <p className="text-xs text-amber-900/60 line-clamp-2">
                            {moment.preview}
                          </p>
                          <p className="text-xs text-amber-900/40 mt-2">
                            {moment.timestamp.toLocaleTimeString('en-US', { 
                              hour: 'numeric', 
                              minute: '2-digit',
                              hour12: true 
                            })}
                          </p>
                        </button>
                      ))}
                    </div>
                  </div>
                ))}
              </div>
            )}
          </div>
        </div>
      </motion.div>
    </motion.div>
  );
}
