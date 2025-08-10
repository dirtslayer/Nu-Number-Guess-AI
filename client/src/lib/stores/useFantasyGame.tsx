import { create } from "zustand";
import { useAudio } from "./useAudio";

export type GamePhase = "ready" | "playing" | "won" | "lost";

interface FantasyGameState {
  phase: GamePhase;
  currentNumber: number;
  guesses: number[];
  remainingChoices: number[];
  feedback: string;
  score: number;
  round: number;
  maxRounds: number;
  
  // Actions
  makeGuess: (guess: number) => void;
  startNewGame: () => void;
  nextRound: () => void;
}

const generateRandomNumber = () => Math.floor(Math.random() * 10) + 1;

const getInitialChoices = () => Array.from({ length: 10 }, (_, i) => i + 1);

export const useFantasyGame = create<FantasyGameState>((set, get) => ({
  phase: "ready",
  currentNumber: 0,
  guesses: [],
  remainingChoices: getInitialChoices(),
  feedback: "",
  score: 0,
  round: 1,
  maxRounds: 3,

  makeGuess: (guess: number) => {
    const state = get();
    if (state.phase !== "playing") return;

    const newGuesses = [...state.guesses, guess];
    const isCorrect = guess === state.currentNumber;
    
    if (isCorrect) {
      // Correct guess - calculate score based on attempts
      const roundScore = Math.max(100 - (newGuesses.length - 1) * 20, 10);
      const { playSuccess } = useAudio.getState();
      playSuccess();
      
      set({
        phase: "won",
        guesses: newGuesses,
        feedback: `🎉 Magnificent! The crystal reveals its truth!`,
        score: state.score + roundScore,
        remainingChoices: []
      });
    } else {
      // Incorrect guess - provide feedback and filter choices
      const { playHit } = useAudio.getState();
      playHit();
      
      let newFeedback = "";
      let newChoices = [...state.remainingChoices];
      
      if (guess < state.currentNumber) {
        newFeedback = "🔮 The mystical energies whisper: 'Higher...'";
        newChoices = newChoices.filter(n => n > guess);
      } else {
        newFeedback = "🔮 The ancient spirits murmur: 'Lower...'";
        newChoices = newChoices.filter(n => n < guess);
      }
      
      // Check if maximum attempts reached (6 attempts max)
      if (newGuesses.length >= 6) {
        set({
          phase: "lost",
          guesses: newGuesses,
          feedback: `💔 The crystal's energy fades... The number was ${state.currentNumber}`,
          remainingChoices: []
        });
      } else {
        set({
          guesses: newGuesses,
          feedback: newFeedback,
          remainingChoices: newChoices
        });
      }
    }
  },

  startNewGame: () => {
    set({
      phase: "playing",
      currentNumber: generateRandomNumber(),
      guesses: [],
      remainingChoices: getInitialChoices(),
      feedback: "",
      score: 0,
      round: 1
    });
  },

  nextRound: () => {
    const state = get();
    if (state.round >= state.maxRounds) {
      set({
        phase: "ready",
        currentNumber: 0,
        guesses: [],
        remainingChoices: getInitialChoices(),
        feedback: "",
        round: 1
      });
    } else {
      set({
        phase: "playing",
        currentNumber: generateRandomNumber(),
        guesses: [],
        remainingChoices: getInitialChoices(),
        feedback: "",
        round: state.round + 1
      });
    }
  }
}));
