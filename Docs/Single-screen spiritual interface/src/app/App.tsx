import { useState } from 'react';
import { InputState } from './components/InputState';
import { GeneratedExperience } from './components/GeneratedExperience';
import { ClarificationOverlay } from './components/ClarificationOverlay';
import { ReadingMode } from './components/ReadingMode';
import { SettingsPanel } from './components/SettingsPanel';
import { HistoryPanel } from './components/HistoryPanel';
import { ScriptureDetailView } from './components/ScriptureDetailView';
import { Menu, Compass, BookOpen } from 'lucide-react';

type AppState = 'input' | 'generated' | 'clarification' | 'reading' | 'settings';

interface Moment {
  id: string;
  title: string;
  preview: string;
  timestamp: Date;
  userInput: string;
}

export default function App() {
  const [state, setState] = useState<AppState>('input');
  const [userInput, setUserInput] = useState('');
  const [showClarification, setShowClarification] = useState(false);
  const [showSettings, setShowSettings] = useState(false);
  const [showHistory, setShowHistory] = useState(false);
  
  // Scripture detail view
  const [showScriptureDetail, setShowScriptureDetail] = useState(false);
  const [selectedScripture, setSelectedScripture] = useState<{
    reference: string;
    verse: string;
  } | null>(null);
  
  // Moments/conversations management
  const [moments, setMoments] = useState<Moment[]>([
    {
      id: '1',
      title: 'I need peace',
      preview: 'Come to me, all who are weary and burdened...',
      timestamp: new Date(Date.now() - 2 * 60 * 60 * 1000), // 2 hours ago
      userInput: 'I need peace'
    },
    {
      id: '2',
      title: 'Feeling overwhelmed',
      preview: 'That feeling of everything piling up...',
      timestamp: new Date(Date.now() - 24 * 60 * 60 * 1000), // Yesterday
      userInput: 'I feel overwhelmed'
    },
    {
      id: '3',
      title: 'I need direction',
      preview: 'Trust in the Lord with all your heart...',
      timestamp: new Date(Date.now() - 3 * 24 * 60 * 60 * 1000), // 3 days ago
      userInput: 'I need direction in my life'
    }
  ]);
  const [currentMomentId, setCurrentMomentId] = useState<string | null>(null);

  const handleSubmit = (input: string) => {
    setUserInput(input);
    
    // Create a new moment
    const newMoment: Moment = {
      id: Date.now().toString(),
      title: input.length > 30 ? input.substring(0, 30) + '...' : input,
      preview: 'Come to me, all who are weary and burdened...',
      timestamp: new Date(),
      userInput: input
    };
    
    setMoments(prev => [newMoment, ...prev]);
    setCurrentMomentId(newMoment.id);
    
    // Randomly show clarification for demo purposes
    if (Math.random() > 0.6) {
      setShowClarification(true);
    } else {
      setState('generated');
    }
  };

  const handleClarificationSelect = (choice: string) => {
    setUserInput(prev => `${prev} (${choice})`);
    setShowClarification(false);
    setState('generated');
  };

  const handleJustRead = () => {
    setState('reading');
  };

  const handleBackFromReading = () => {
    setState('input');
  };

  const handleUnderstand = () => {
    setState('generated');
    setUserInput('Help me understand Matthew 11:28');
  };

  const handleSettings = () => {
    setShowSettings(true);
  };

  const handleCloseSettings = () => {
    setShowSettings(false);
  };

  const handleHistory = () => {
    setShowHistory(true);
  };

  const handleCloseHistory = () => {
    setShowHistory(false);
  };

  const handleSelectMoment = (moment: Moment) => {
    setCurrentMomentId(moment.id);
    setUserInput(moment.userInput);
    setState('generated');
    setShowHistory(false);
  };

  const handleNewMoment = () => {
    setCurrentMomentId(null);
    setUserInput('');
    setState('input');
    setShowHistory(false);
  };

  const handleScriptureClick = (reference: string, verse: string) => {
    setSelectedScripture({ reference, verse });
    setShowScriptureDetail(true);
  };

  const handleCloseScriptureDetail = () => {
    setShowScriptureDetail(false);
    setSelectedScripture(null);
  };

  const currentMoment = moments.find(m => m.id === currentMomentId);

  return (
    <div className="relative w-full min-h-screen bg-gradient-to-br from-amber-100 via-orange-50 to-blue-100 overflow-hidden">
      {/* Background Image */}
      <div className="fixed inset-0 z-0">
        <img 
          src="https://images.unsplash.com/photo-1717208381831-665a7aa46265?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtaXN0eSUyMG1vdW50YWluJTIwc3VucmlzZSUyMHBlYWNlZnVsfGVufDF8fHx8MTc3NDgzMjQyMHww&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral"
          alt="Peaceful mountains"
          className="w-full h-full object-cover opacity-40"
        />
        <div className="absolute inset-0 bg-gradient-to-b from-transparent via-amber-50/20 to-amber-100/60" />
      </div>

      {/* Main Content Surface */}
      <div className="relative z-10 w-full max-w-md mx-auto min-h-screen flex flex-col">
        {state === 'input' ? (
          /* Full screen centered input for initial state */
          <InputState 
            isCompressed={false}
            onSubmit={handleSubmit}
            onJustRead={handleJustRead}
            onSettings={handleSettings}
            onHistory={handleHistory}
            isViewingSavedMoment={currentMomentId !== null}
          />
        ) : (
          /* Chat-like layout with scrollable content and fixed input */
          <>
            {/* Scrollable Content Area */}
            <div className="flex-1 overflow-y-auto pb-4">
              {/* Header */}
              <div className="flex items-center justify-between px-6 pt-16 pb-6">
                <button
                  onClick={handleHistory}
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
                    onClick={handleJustRead}
                    className="text-amber-900/40 hover:text-amber-900/60 transition-colors"
                    title="Read Bible"
                  >
                    <BookOpen className="w-5 h-5" strokeWidth={1.5} />
                  </button>
                  <button
                    onClick={handleSettings}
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

              {/* Generated Experience */}
              {state === 'generated' && (
                <GeneratedExperience 
                  userInput={userInput}
                  onScriptureClick={handleScriptureClick}
                />
              )}
            </div>

            {/* Fixed Input at Bottom */}
            <InputState 
              isCompressed={true}
              onSubmit={handleSubmit}
              onJustRead={handleJustRead}
              onSettings={handleSettings}
              onHistory={handleHistory}
              isViewingSavedMoment={currentMomentId !== null}
            />
          </>
        )}
      </div>

      {/* Overlays and Full-Screen States */}
      {showClarification && (
        <ClarificationOverlay
          onSelect={handleClarificationSelect}
          onDismiss={() => setShowClarification(false)}
        />
      )}

      {state === 'reading' && (
        <ReadingMode
          onBack={handleBackFromReading}
          onUnderstand={handleUnderstand}
        />
      )}

      <SettingsPanel
        isOpen={showSettings}
        onClose={handleCloseSettings}
      />

      <HistoryPanel
        isOpen={showHistory}
        onClose={handleCloseHistory}
        moments={moments}
        currentMomentId={currentMomentId}
        onSelectMoment={handleSelectMoment}
        onNewMoment={handleNewMoment}
      />

      <ScriptureDetailView
        isOpen={showScriptureDetail}
        onClose={handleCloseScriptureDetail}
        scripture={selectedScripture}
      />
    </div>
  );
}