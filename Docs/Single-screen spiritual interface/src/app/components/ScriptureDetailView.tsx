import { motion } from 'motion/react';
import { X, BookOpen, Share2, Heart } from 'lucide-react';

interface ScriptureDetailViewProps {
  isOpen: boolean;
  onClose: () => void;
  scripture: {
    reference: string;
    verse: string;
  } | null;
}

// Mock data for surrounding verses - in a real app, this would come from a Bible API
const getSurroundingVerses = (reference: string) => {
  const examples: Record<string, any> = {
    'Matthew 11:28': {
      book: 'Matthew',
      chapter: 11,
      startVerse: 25,
      verses: [
        { number: 25, text: 'At that time Jesus said, "I praise you, Father, Lord of heaven and earth, because you have hidden these things from the wise and learned, and revealed them to little children."' },
        { number: 26, text: 'Yes, Father, for this is what you were pleased to do.' },
        { number: 27, text: 'All things have been committed to me by my Father. No one knows the Son except the Father, and no one knows the Father except the Son and those to whom the Son chooses to reveal him.' },
        { number: 28, text: 'Come to me, all you who are weary and burdened, and I will give you rest.', highlighted: true },
        { number: 29, text: 'Take my yoke upon you and learn from me, for I am gentle and humble in heart, and you will find rest for your souls.' },
        { number: 30, text: 'For my yoke is easy and my burden is light.' }
      ]
    },
    'Philippians 4:6-7': {
      book: 'Philippians',
      chapter: 4,
      startVerse: 4,
      verses: [
        { number: 4, text: 'Rejoice in the Lord always. I will say it again: Rejoice!' },
        { number: 5, text: 'Let your gentleness be evident to all. The Lord is near.' },
        { number: 6, text: 'Do not be anxious about anything, but in every situation, by prayer and petition, with thanksgiving, present your requests to God.', highlighted: true },
        { number: 7, text: 'And the peace of God, which transcends all understanding, will guard your hearts and your minds in Christ Jesus.', highlighted: true },
        { number: 8, text: 'Finally, brothers and sisters, whatever is true, whatever is noble, whatever is right, whatever is pure, whatever is lovely, whatever is admirable—if anything is excellent or praiseworthy—think about such things.' }
      ]
    }
  };

  return examples[reference] || examples['Matthew 11:28'];
};

export function ScriptureDetailView({ isOpen, onClose, scripture }: ScriptureDetailViewProps) {
  if (!isOpen || !scripture) return null;
  
  const passage = getSurroundingVerses(scripture.reference);

  return (
    <motion.div
      className="fixed inset-0 z-50 bg-gradient-to-br from-amber-100 via-orange-50 to-blue-100"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      exit={{ opacity: 0 }}
      transition={{ duration: 0.3 }}
    >
      {/* Background Pattern */}
      <div className="absolute inset-0 opacity-30">
        <img 
          src="https://images.unsplash.com/photo-1717208381831-665a7aa46265?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtaXN0eSUyMG1vdW50YWluJTIwc3VucmlzZSUyMHBlYWNlZnVsfGVufDF8fHx8MTc3NDgzMjQyMHww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral"
          alt="Background"
          className="w-full h-full object-cover"
        />
      </div>

      <div className="relative w-full max-w-md mx-auto h-full flex flex-col">
        {/* Header */}
        <motion.div
          className="flex items-center justify-between px-6 pt-16 pb-6"
          initial={{ y: -20, opacity: 0 }}
          animate={{ y: 0, opacity: 1 }}
          transition={{ delay: 0.1 }}
        >
          <button
            onClick={onClose}
            className="text-amber-900/60 hover:text-amber-900/80 transition-colors"
          >
            <X className="w-6 h-6" strokeWidth={1.5} />
          </button>
          
          <div className="flex items-center gap-2">
            <BookOpen className="w-5 h-5 text-amber-700/60" strokeWidth={1.5} />
            <h1 className="text-lg text-amber-900/80">{passage.book} {passage.chapter}</h1>
          </div>

          <button className="text-amber-900/60 hover:text-amber-900/80 transition-colors">
            <Share2 className="w-5 h-5" strokeWidth={1.5} />
          </button>
        </motion.div>

        {/* Scripture Content */}
        <motion.div
          className="flex-1 overflow-y-auto px-6 pb-24"
          initial={{ y: 20, opacity: 0 }}
          animate={{ y: 0, opacity: 1 }}
          transition={{ delay: 0.2 }}
        >
          <div className="bg-white/70 backdrop-blur-sm rounded-3xl p-8 shadow-sm">
            <div className="space-y-6">
              {passage.verses.map((v: any) => (
                <motion.div
                  key={v.number}
                  className={`flex gap-4 ${v.highlighted ? 'bg-amber-100/60 -mx-4 px-4 py-3 rounded-xl' : ''}`}
                  initial={{ opacity: 0 }}
                  animate={{ opacity: 1 }}
                  transition={{ delay: 0.3 + v.number * 0.05 }}
                >
                  <span className="text-sm text-amber-900/40 flex-shrink-0 font-medium">
                    {v.number}
                  </span>
                  <p 
                    className={`text-base leading-relaxed font-serif ${
                      v.highlighted 
                        ? 'text-amber-950/95' 
                        : 'text-amber-950/75'
                    }`}
                    style={{ fontFamily: 'var(--font-serif)' }}
                  >
                    {v.text}
                  </p>
                </motion.div>
              ))}
            </div>
          </div>

          {/* Context Note */}
          <motion.div
            className="mt-6 p-6 bg-white/50 backdrop-blur-sm rounded-2xl"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ delay: 0.8 }}
          >
            <p className="text-sm text-amber-900/70 leading-relaxed">
              <span className="font-medium text-amber-950/80">Context: </span>
              Jesus is inviting those who are struggling and weary to find rest in Him. 
              This promise of rest is not just physical, but a deep spiritual peace that comes 
              from trusting in His care.
            </p>
          </motion.div>
        </motion.div>

        {/* Bottom Actions */}
        <motion.div
          className="absolute bottom-0 left-0 right-0 bg-gradient-to-t from-amber-100/95 via-amber-50/90 to-transparent backdrop-blur-sm border-t border-amber-900/5"
          initial={{ y: 100 }}
          animate={{ y: 0 }}
          transition={{ delay: 0.3, type: 'spring', damping: 30, stiffness: 300 }}
        >
          <div className="px-6 py-6 flex items-center justify-center gap-8">
            <button className="flex flex-col items-center gap-2 text-amber-900/60 hover:text-amber-900/80 transition-colors">
              <div className="w-12 h-12 rounded-full bg-white/60 backdrop-blur-sm flex items-center justify-center shadow-sm">
                <Heart className="w-5 h-5" strokeWidth={1.5} />
              </div>
              <span className="text-xs">Save</span>
            </button>

            <button className="flex flex-col items-center gap-2 text-amber-900/60 hover:text-amber-900/80 transition-colors">
              <div className="w-12 h-12 rounded-full bg-white/60 backdrop-blur-sm flex items-center justify-center shadow-sm">
                <Share2 className="w-5 h-5" strokeWidth={1.5} />
              </div>
              <span className="text-xs">Share</span>
            </button>

            <button className="flex flex-col items-center gap-2 text-amber-900/60 hover:text-amber-900/80 transition-colors">
              <div className="w-12 h-12 rounded-full bg-white/60 backdrop-blur-sm flex items-center justify-center shadow-sm">
                <BookOpen className="w-5 h-5" strokeWidth={1.5} />
              </div>
              <span className="text-xs">Notes</span>
            </button>
          </div>
        </motion.div>
      </div>
    </motion.div>
  );
}
