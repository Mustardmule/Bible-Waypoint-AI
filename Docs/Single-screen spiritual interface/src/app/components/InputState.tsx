import { motion } from 'motion/react';
import { Compass, Menu, Send, BookOpen } from 'lucide-react';
import { useState } from 'react';

interface InputStateProps {
  isCompressed: boolean;
  onSubmit: (input: string) => void;
  onJustRead: () => void;
  onSettings: () => void;
  onHistory: () => void;
  isViewingSavedMoment?: boolean;
  currentMomentTitle?: string;
}

const suggestions = [
  "I need peace",
  "I feel overwhelmed",
  "I need direction",
  "I'm struggling"
];

export function InputState({ 
  isCompressed, 
  onSubmit, 
  onJustRead, 
  onSettings, 
  onHistory, 
  isViewingSavedMoment, 
  currentMomentTitle 
}: InputStateProps) {
  const [input, setInput] = useState('');

  const handleSubmit = (e: React.FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    if (input.trim()) {
      onSubmit(input);
      setInput('');
    }
  };

  const handleSuggestionClick = (suggestion: string) => {
    onSubmit(suggestion);
  };

  if (isCompressed) {
    // Bottom fixed input (chat mode)
    return (
      <motion.div 
        className="w-full bg-gradient-to-t from-amber-100/95 via-amber-50/90 to-transparent backdrop-blur-sm border-t border-amber-900/5"
        initial={{ y: 100 }}
        animate={{ y: 0 }}
        transition={{ type: 'spring', damping: 30, stiffness: 300 }}
      >
        <div className="px-6 py-4">
          <form onSubmit={handleSubmit} className="flex items-end gap-3">
            <div className="flex-1">
              <textarea
                value={input}
                onChange={(e) => setInput(e.target.value)}
                placeholder="Continue the conversation..."
                rows={1}
                className="w-full bg-white/70 backdrop-blur-sm border-0 rounded-2xl px-5 py-4 text-base text-amber-950/80 placeholder:text-amber-900/30 focus:outline-none focus:ring-2 focus:ring-amber-700/20 shadow-sm resize-none"
                style={{
                  minHeight: '56px',
                  maxHeight: '120px',
                }}
                onInput={(e) => {
                  const target = e.target as HTMLTextAreaElement;
                  target.style.height = 'auto';
                  target.style.height = Math.min(target.scrollHeight, 120) + 'px';
                }}
              />
            </div>
            <button
              type="submit"
              disabled={!input.trim()}
              className="bg-amber-900/90 hover:bg-amber-900 disabled:bg-amber-900/40 text-white p-4 rounded-2xl transition-all shadow-sm disabled:cursor-not-allowed flex-shrink-0"
            >
              <Send className="w-5 h-5" strokeWidth={2} />
            </button>
          </form>
        </div>
      </motion.div>
    );
  }

  // Full screen centered input (initial state)
  return (
    <motion.div
      className="w-full min-h-screen flex flex-col px-6 pt-16 pb-8"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      transition={{ duration: 0.5 }}
    >
      {/* Header */}
      <div className="flex items-center justify-between mb-16">
        <button
          onClick={onHistory}
          className="text-amber-900/40 hover:text-amber-900/60 transition-colors"
        >
          <Menu className="w-5 h-5" strokeWidth={1.5} />
        </button>
        <div className="flex items-center gap-2">
          <Compass className="w-5 h-5 text-amber-700/60" strokeWidth={1.5} />
          <h1 className="text-lg tracking-wide text-amber-900/80">Waypoint</h1>
        </div>
        <div className="flex items-center gap-3">
          <button
            onClick={onJustRead}
            className="text-amber-900/40 hover:text-amber-900/60 transition-colors"
            title="Read Bible"
          >
            <BookOpen className="w-5 h-5" strokeWidth={1.5} />
          </button>
          <button
            onClick={onSettings}
            className="text-amber-900/40 hover:text-amber-900/60 transition-colors"
          >
            <svg width="20" height="20" viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
              <circle cx="10" cy="3" r="1.5" fill="currentColor"/>
              <circle cx="10" cy="10" r="1.5" fill="currentColor"/>
              <circle cx="10" cy="17" r="1.5" fill="currentColor"/>
            </svg>
          </button>
        </div>
      </div>

      {/* Centered Content */}
      <div className="flex-1 flex flex-col justify-center">
        <motion.div
          initial={{ y: 20, opacity: 0 }}
          animate={{ y: 0, opacity: 1 }}
          transition={{ delay: 0.2, duration: 0.6 }}
        >
          <h2 className="text-3xl mb-3 text-amber-950/90 text-center">
            What are you going through?
          </h2>
          <p className="text-base text-amber-900/60 mb-10 text-center">
            Share what's on your heart
          </p>

          <form onSubmit={handleSubmit}>
            <textarea
              value={input}
              onChange={(e) => setInput(e.target.value)}
              placeholder="I'm feeling..."
              rows={3}
              className="w-full bg-white/70 backdrop-blur-sm border-0 rounded-2xl px-6 py-5 text-base text-amber-950/80 placeholder:text-amber-900/30 focus:outline-none focus:ring-2 focus:ring-amber-700/20 shadow-sm resize-none"
              autoFocus
            />
            
            {input.trim() && (
              <motion.button
                type="submit"
                className="w-full mt-4 bg-amber-900/90 hover:bg-amber-900 text-white py-4 rounded-2xl transition-all shadow-sm"
                initial={{ opacity: 0, y: -10 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.3 }}
              >
                Continue
              </motion.button>
            )}
          </form>

          {/* Suggestion Chips */}
          {!input.trim() && (
            <motion.div
              className="flex flex-wrap gap-3 mt-6 justify-center"
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              transition={{ delay: 0.4 }}
            >
              {suggestions.map((suggestion, i) => (
                <button
                  key={i}
                  onClick={() => handleSuggestionClick(suggestion)}
                  className="px-5 py-2.5 bg-white/50 backdrop-blur-sm rounded-full text-sm text-amber-900/70 hover:bg-white/70 transition-colors shadow-sm"
                >
                  {suggestion}
                </button>
              ))}
            </motion.div>
          )}

          {/* Just Read Scripture Link */}
          {!input.trim() && (
            <motion.button
              onClick={onJustRead}
              className="mt-8 text-sm text-amber-900/50 hover:text-amber-900/70 transition-colors flex items-center gap-1 mx-auto"
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              transition={{ delay: 0.5 }}
            >
              Just read scripture →
            </motion.button>
          )}
        </motion.div>
      </div>
    </motion.div>
  );
}