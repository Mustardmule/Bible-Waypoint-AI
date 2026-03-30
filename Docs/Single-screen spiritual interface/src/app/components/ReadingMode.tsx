import { motion, AnimatePresence } from 'motion/react';
import { ArrowLeft, BookOpen, Search, ChevronRight } from 'lucide-react';
import { useState } from 'react';

interface ReadingModeProps {
  onBack: () => void;
  onUnderstand?: () => void;
}

interface Book {
  name: string;
  testament: 'old' | 'new';
  category: string;
  chapters: number;
}

const BIBLE_BOOKS: Book[] = [
  // Old Testament - Law
  { name: 'Genesis', testament: 'old', category: 'Law', chapters: 50 },
  { name: 'Exodus', testament: 'old', category: 'Law', chapters: 40 },
  { name: 'Leviticus', testament: 'old', category: 'Law', chapters: 27 },
  { name: 'Numbers', testament: 'old', category: 'Law', chapters: 36 },
  { name: 'Deuteronomy', testament: 'old', category: 'Law', chapters: 34 },
  
  // Old Testament - History
  { name: 'Joshua', testament: 'old', category: 'History', chapters: 24 },
  { name: 'Judges', testament: 'old', category: 'History', chapters: 21 },
  { name: 'Ruth', testament: 'old', category: 'History', chapters: 4 },
  { name: '1 Samuel', testament: 'old', category: 'History', chapters: 31 },
  { name: '2 Samuel', testament: 'old', category: 'History', chapters: 24 },
  { name: '1 Kings', testament: 'old', category: 'History', chapters: 22 },
  { name: '2 Kings', testament: 'old', category: 'History', chapters: 25 },
  
  // New Testament - Gospels
  { name: 'Matthew', testament: 'new', category: 'Gospels', chapters: 28 },
  { name: 'Mark', testament: 'new', category: 'Gospels', chapters: 16 },
  { name: 'Luke', testament: 'new', category: 'Gospels', chapters: 24 },
  { name: 'John', testament: 'new', category: 'Gospels', chapters: 21 },
  
  // New Testament - History
  { name: 'Acts', testament: 'new', category: 'History', chapters: 28 },
  
  // New Testament - Pauline Epistles
  { name: 'Romans', testament: 'new', category: 'Epistles', chapters: 16 },
  { name: '1 Corinthians', testament: 'new', category: 'Epistles', chapters: 16 },
  { name: '2 Corinthians', testament: 'new', category: 'Epistles', chapters: 13 },
  { name: 'Galatians', testament: 'new', category: 'Epistles', chapters: 6 },
  { name: 'Ephesians', testament: 'new', category: 'Epistles', chapters: 6 },
  { name: 'Philippians', testament: 'new', category: 'Epistles', chapters: 4 },
  { name: 'Colossians', testament: 'new', category: 'Epistles', chapters: 4 },
  { name: '1 Thessalonians', testament: 'new', category: 'Epistles', chapters: 5 },
  { name: '2 Thessalonians', testament: 'new', category: 'Epistles', chapters: 3 },
  { name: '1 Timothy', testament: 'new', category: 'Epistles', chapters: 6 },
  { name: '2 Timothy', testament: 'new', category: 'Epistles', chapters: 4 },
  { name: 'Titus', testament: 'new', category: 'Epistles', chapters: 3 },
  { name: 'Philemon', testament: 'new', category: 'Epistles', chapters: 1 },
  { name: 'Hebrews', testament: 'new', category: 'Epistles', chapters: 13 },
  { name: 'James', testament: 'new', category: 'Epistles', chapters: 5 },
  { name: '1 Peter', testament: 'new', category: 'Epistles', chapters: 5 },
  { name: '2 Peter', testament: 'new', category: 'Epistles', chapters: 3 },
  { name: '1 John', testament: 'new', category: 'Epistles', chapters: 5 },
  { name: '2 John', testament: 'new', category: 'Epistles', chapters: 1 },
  { name: '3 John', testament: 'new', category: 'Epistles', chapters: 1 },
  { name: 'Jude', testament: 'new', category: 'Epistles', chapters: 1 },
  { name: 'Revelation', testament: 'new', category: 'Prophecy', chapters: 22 },
];

// Mock chapter content - in real app would fetch from Bible API
const getChapterContent = (book: string, chapter: number) => {
  if (book === 'John' && chapter === 3) {
    return [
      { verse: 1, text: 'Now there was a Pharisee, a man named Nicodemus who was a member of the Jewish ruling council.' },
      { verse: 2, text: 'He came to Jesus at night and said, "Rabbi, we know that you are a teacher who has come from God. For no one could perform the signs you are doing if God were not with him."' },
      { verse: 3, text: 'Jesus replied, "Very truly I tell you, no one can see the kingdom of God unless they are born again."' },
      { verse: 4, text: '"How can someone be born when they are old?" Nicodemus asked. "Surely they cannot enter a second time into their mother\'s womb to be born!"' },
      { verse: 5, text: 'Jesus answered, "Very truly I tell you, no one can enter the kingdom of God unless they are born of water and the Spirit."' },
      { verse: 16, text: 'For God so loved the world that he gave his one and only Son, that whoever believes in him shall not perish but have eternal life.' },
      { verse: 17, text: 'For God did not send his Son into the world to condemn the world, but to save the world through him.' },
    ];
  }
  return [
    { verse: 1, text: 'This is sample verse text. In a real application, this would be fetched from a Bible API.' },
    { verse: 2, text: 'Each verse would contain the actual scripture content from the selected book and chapter.' },
  ];
};

type View = 'books' | 'chapters' | 'reading';

export function ReadingMode({ onBack, onUnderstand }: ReadingModeProps) {
  const [view, setView] = useState<View>('books');
  const [selectedBook, setSelectedBook] = useState<Book | null>(null);
  const [selectedChapter, setSelectedChapter] = useState<number>(1);
  const [searchQuery, setSearchQuery] = useState('');

  const handleBookSelect = (book: Book) => {
    setSelectedBook(book);
    setView('chapters');
  };

  const handleChapterSelect = (chapter: number) => {
    setSelectedChapter(chapter);
    setView('reading');
  };

  const handleBackToBooks = () => {
    setView('books');
    setSelectedBook(null);
  };

  const handleBackToChapters = () => {
    setView('chapters');
  };

  const filteredBooks = BIBLE_BOOKS.filter(book =>
    book.name.toLowerCase().includes(searchQuery.toLowerCase())
  );

  const oldTestamentBooks = filteredBooks.filter(b => b.testament === 'old');
  const newTestamentBooks = filteredBooks.filter(b => b.testament === 'new');

  // Get chapters for selected book
  const chapters = selectedBook ? Array.from({ length: selectedBook.chapters }, (_, i) => i + 1) : [];
  const chapterContent = selectedBook ? getChapterContent(selectedBook.name, selectedChapter) : [];

  return (
    <motion.div
      className="fixed inset-0 z-50 bg-gradient-to-br from-amber-100 via-orange-50 to-blue-100"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      exit={{ opacity: 0 }}
      transition={{ duration: 0.3 }}
    >
      {/* Background Image */}
      <div className="absolute inset-0 opacity-30">
        <img 
          src="https://images.unsplash.com/photo-1717208381831-665a7aa46265?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtaXN0eSUyMG1vdW50YWluJTIwc3VucmlzZSUyMHBlYWNlZnVsfGVufDF8fHx8MTc3NDgzMjQyMHww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral"
          alt="Background"
          className="w-full h-full object-cover"
        />
      </div>

      <div className="relative w-full max-w-md mx-auto h-full flex flex-col">
        <AnimatePresence mode="wait">
          {/* Books List View */}
          {view === 'books' && (
            <motion.div
              key="books"
              className="flex flex-col h-full"
              initial={{ opacity: 0, x: -20 }}
              animate={{ opacity: 1, x: 0 }}
              exit={{ opacity: 0, x: -20 }}
              transition={{ duration: 0.3 }}
            >
              {/* Header */}
              <div className="px-6 pt-16 pb-6">
                <div className="flex items-center justify-between mb-6">
                  <button
                    onClick={onBack}
                    className="text-amber-900/60 hover:text-amber-900/80 transition-colors"
                  >
                    <ArrowLeft className="w-6 h-6" strokeWidth={1.5} />
                  </button>
                  <h1 className="text-xl text-amber-950/90">Books of the Bible</h1>
                  <div className="w-6" />
                </div>

                {/* Search */}
                <div className="relative">
                  <Search className="absolute left-4 top-1/2 -translate-y-1/2 w-5 h-5 text-amber-900/30" strokeWidth={1.5} />
                  <input
                    type="text"
                    placeholder="Search book or chapter"
                    value={searchQuery}
                    onChange={(e) => setSearchQuery(e.target.value)}
                    className="w-full bg-white/60 backdrop-blur-sm border-0 rounded-2xl pl-12 pr-4 py-3 text-sm text-amber-950/80 placeholder:text-amber-900/30 focus:outline-none focus:ring-2 focus:ring-amber-700/20"
                  />
                </div>
              </div>

              {/* Books List */}
              <div className="flex-1 overflow-y-auto px-6 pb-6">
                {/* Old Testament */}
                {oldTestamentBooks.length > 0 && (
                  <div className="mb-8">
                    <h2 className="text-xs uppercase tracking-wider text-amber-900/50 mb-3">Old Testament</h2>
                    <div className="space-y-2">
                      {oldTestamentBooks.map((book) => (
                        <button
                          key={book.name}
                          onClick={() => handleBookSelect(book)}
                          className="w-full bg-white/60 backdrop-blur-sm hover:bg-white/80 rounded-xl p-4 transition-all text-left flex items-center justify-between group"
                        >
                          <div>
                            <p className="text-base text-amber-950/90 font-medium">{book.name}</p>
                            <p className="text-xs text-amber-900/50">{book.category}</p>
                          </div>
                          <ChevronRight className="w-5 h-5 text-amber-900/30 group-hover:text-amber-900/50 transition-colors" strokeWidth={1.5} />
                        </button>
                      ))}
                    </div>
                  </div>
                )}

                {/* New Testament */}
                {newTestamentBooks.length > 0 && (
                  <div>
                    <h2 className="text-xs uppercase tracking-wider text-amber-900/50 mb-3">New Testament</h2>
                    <div className="space-y-2">
                      {newTestamentBooks.map((book) => (
                        <button
                          key={book.name}
                          onClick={() => handleBookSelect(book)}
                          className="w-full bg-white/60 backdrop-blur-sm hover:bg-white/80 rounded-xl p-4 transition-all text-left flex items-center justify-between group"
                        >
                          <div>
                            <p className="text-base text-amber-950/90 font-medium">{book.name}</p>
                            <p className="text-xs text-amber-900/50">{book.category}</p>
                          </div>
                          <ChevronRight className="w-5 h-5 text-amber-900/30 group-hover:text-amber-900/50 transition-colors" strokeWidth={1.5} />
                        </button>
                      ))}
                    </div>
                  </div>
                )}
              </div>
            </motion.div>
          )}

          {/* Chapters View */}
          {view === 'chapters' && selectedBook && (
            <motion.div
              key="chapters"
              className="flex flex-col h-full"
              initial={{ opacity: 0, x: 20 }}
              animate={{ opacity: 1, x: 0 }}
              exit={{ opacity: 0, x: 20 }}
              transition={{ duration: 0.3 }}
            >
              {/* Header */}
              <div className="px-6 pt-16 pb-6">
                <div className="flex items-center justify-between mb-6">
                  <button
                    onClick={handleBackToBooks}
                    className="text-amber-900/60 hover:text-amber-900/80 transition-colors"
                  >
                    <ArrowLeft className="w-6 h-6" strokeWidth={1.5} />
                  </button>
                  <h1 className="text-xl text-amber-950/90">{selectedBook.name}</h1>
                  <div className="w-6" />
                </div>

                {/* Book Info */}
                <div className="bg-white/50 backdrop-blur-sm rounded-2xl p-4">
                  <p className="text-xs text-amber-900/50 mb-1">
                    {selectedBook.chapters} Chapters • {selectedBook.category}
                  </p>
                  <p className="text-sm text-amber-950/70 leading-relaxed">
                    {selectedBook.name === 'Genesis' && 'Genesis records the creation of the world, the beginnings of humanity, and the covenant with Abraham\'s descendants.'}
                    {selectedBook.name === 'John' && 'The Gospel of John reveals Jesus as the Word made flesh, emphasizing His divine nature and eternal life through belief in Him.'}
                    {selectedBook.name !== 'Genesis' && selectedBook.name !== 'John' && 'Select a chapter to begin reading.'}
                  </p>
                </div>
              </div>

              {/* Chapters Grid */}
              <div className="flex-1 overflow-y-auto px-6 pb-6">
                <h2 className="text-xs uppercase tracking-wider text-amber-900/50 mb-4">Select a chapter to begin reading</h2>
                <div className="grid grid-cols-5 gap-3">
                  {chapters.map((chapter) => (
                    <button
                      key={chapter}
                      onClick={() => handleChapterSelect(chapter)}
                      className="aspect-square bg-white/60 backdrop-blur-sm hover:bg-amber-700/90 hover:text-white rounded-xl flex items-center justify-center text-base text-amber-950/80 font-medium transition-all shadow-sm"
                    >
                      {chapter}
                    </button>
                  ))}
                </div>
              </div>
            </motion.div>
          )}

          {/* Reading View */}
          {view === 'reading' && selectedBook && (
            <motion.div
              key="reading"
              className="flex flex-col h-full"
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              transition={{ duration: 0.3 }}
            >
              {/* Hero Image Header */}
              <div className="relative h-56 shrink-0">
                <img 
                  src="https://images.unsplash.com/photo-1504052434569-70ad5836ab65?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxvcGVuJTIwYmlibGUlMjBjYW5kbGVzfGVufDF8fHx8MTc3NDgzMjQyMHww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral"
                  alt="Scripture reading"
                  className="w-full h-full object-cover"
                />
                <div className="absolute inset-0 bg-gradient-to-b from-transparent via-amber-950/30 to-amber-950/80" />
                
                <button
                  onClick={handleBackToChapters}
                  className="absolute top-14 left-6 bg-white/30 backdrop-blur-sm border border-white/40 text-white p-2.5 rounded-full hover:bg-white/40 transition-all"
                >
                  <ArrowLeft className="w-5 h-5" strokeWidth={1.5} />
                </button>

                <div className="absolute bottom-6 left-6 right-6">
                  <h1 className="text-3xl font-medium text-white mb-1">{selectedBook.name} {selectedChapter}</h1>
                  <p className="text-base text-white/90">{selectedBook.category}</p>
                </div>
              </div>

              {/* Scripture Content */}
              <div className="flex-1 overflow-y-auto bg-white/70 backdrop-blur-sm">
                <div className="px-6 py-8">
                  <div className="space-y-6">
                    {chapterContent.map((item) => (
                      <div key={item.verse} className="flex gap-4">
                        <span className="text-sm text-amber-900/40 flex-shrink-0 font-medium pt-1">
                          {item.verse}
                        </span>
                        <p 
                          className="text-base leading-relaxed text-amber-950/80 font-serif"
                          style={{ fontFamily: 'var(--font-serif)' }}
                        >
                          {item.text}
                        </p>
                      </div>
                    ))}
                  </div>
                </div>
              </div>

              {/* Bottom Toolbar */}
              <div className="bg-white/80 backdrop-blur-sm border-t border-amber-900/10 px-6 py-4">
                <div className="flex items-center justify-around">
                  <button className="flex flex-col items-center gap-1 text-amber-900/60 hover:text-amber-900/80 transition-colors">
                    <BookOpen className="w-5 h-5" strokeWidth={1.5} />
                    <span className="text-xs">Font</span>
                  </button>
                  <button className="flex flex-col items-center gap-1 text-amber-900/60 hover:text-amber-900/80 transition-colors">
                    <svg className="w-5 h-5" fill="none" stroke="currentColor" strokeWidth={1.5} viewBox="0 0 24 24">
                      <path strokeLinecap="round" strokeLinejoin="round" d="M9.568 3H5.25A2.25 2.25 0 003 5.25v4.318c0 .597.237 1.17.659 1.591l9.581 9.581c.699.699 1.78.872 2.607.33a18.095 18.095 0 005.223-5.223c.542-.827.369-1.908-.33-2.607L11.16 3.66A2.25 2.25 0 009.568 3z" />
                      <path strokeLinecap="round" strokeLinejoin="round" d="M6 6h.008v.008H6V6z" />
                    </svg>
                    <span className="text-xs">Highlight</span>
                  </button>
                  <button className="flex flex-col items-center gap-1 text-amber-900/60 hover:text-amber-900/80 transition-colors">
                    <svg className="w-5 h-5" fill="none" stroke="currentColor" strokeWidth={1.5} viewBox="0 0 24 24">
                      <path strokeLinecap="round" strokeLinejoin="round" d="M16.862 4.487l1.687-1.688a1.875 1.875 0 112.652 2.652L10.582 16.07a4.5 4.5 0 01-1.897 1.13L6 18l.8-2.685a4.5 4.5 0 011.13-1.897l8.932-8.931zm0 0L19.5 7.125M18 14v4.75A2.25 2.25 0 0115.75 21H5.25A2.25 2.25 0 013 18.75V8.25A2.25 2.25 0 015.25 6H10" />
                    </svg>
                    <span className="text-xs">Notes</span>
                  </button>
                  <button className="flex flex-col items-center gap-1 text-amber-900/60 hover:text-amber-900/80 transition-colors">
                    <svg className="w-5 h-5" fill="none" stroke="currentColor" strokeWidth={1.5} viewBox="0 0 24 24">
                      <path strokeLinecap="round" strokeLinejoin="round" d="M17.593 3.322c1.1.128 1.907 1.077 1.907 2.185V21L12 17.25 4.5 21V5.507c0-1.108.806-2.057 1.907-2.185a48.507 48.507 0 0111.186 0z" />
                    </svg>
                    <span className="text-xs">Save</span>
                  </button>
                </div>
              </div>
            </motion.div>
          )}
        </AnimatePresence>
      </div>
    </motion.div>
  );
}
