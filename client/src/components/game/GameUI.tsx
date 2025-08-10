import { useState } from "react";
import { useFantasyGame } from "@/lib/stores/useFantasyGame";
import { useAudio } from "@/lib/stores/useAudio";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Volume2, VolumeX, Star, Sparkles } from "lucide-react";

export default function GameUI() {
  const {
    phase,
    currentNumber,
    guesses,
    remainingChoices,
    feedback,
    score,
    round,
    maxRounds,
    makeGuess,
    startNewGame,
    nextRound
  } = useFantasyGame();
  
  const { isMuted, toggleMute } = useAudio();
  const [guess, setGuess] = useState("");

  const handleGuess = () => {
    const num = parseInt(guess);
    if (num >= 1 && num <= 10) {
      makeGuess(num);
      setGuess("");
    }
  };

  const handleKeyPress = (e: React.KeyboardEvent) => {
    if (e.key === "Enter") {
      handleGuess();
    }
  };

  return (
    <div className="absolute inset-0 pointer-events-none">
      {/* Audio control */}
      <div className="absolute top-4 right-4 pointer-events-auto">
        <Button
          variant="outline"
          size="icon"
          onClick={toggleMute}
          className="bg-black/50 border-purple-500/50 text-white hover:bg-purple-900/50"
        >
          {isMuted ? <VolumeX className="h-4 w-4" /> : <Volume2 className="h-4 w-4" />}
        </Button>
      </div>

      {/* Main game interface */}
      <div className="absolute inset-0 flex items-center justify-center p-4 pointer-events-auto">
        <Card className="w-full max-w-md bg-black/80 border-purple-500/50 text-white backdrop-blur-sm">
          <CardHeader className="text-center">
            <CardTitle className="text-2xl font-bold text-purple-300 flex items-center justify-center gap-2">
              <Sparkles className="h-6 w-6" />
              Crystal Oracle
              <Sparkles className="h-6 w-6" />
            </CardTitle>
            {phase === "playing" && (
              <div className="flex justify-between text-sm text-purple-200">
                <span>Round {round}/{maxRounds}</span>
                <span className="flex items-center gap-1">
                  <Star className="h-4 w-4" />
                  Score: {score}
                </span>
              </div>
            )}
          </CardHeader>

          <CardContent className="space-y-4">
            {phase === "ready" && (
              <div className="text-center space-y-4">
                <p className="text-purple-200">
                  Welcome, mystic seeker! The Crystal Oracle awaits your wisdom.
                  Guess the sacred number between 1 and 10.
                </p>
                <Button
                  onClick={startNewGame}
                  className="w-full bg-purple-600 hover:bg-purple-700 text-white"
                >
                  Begin the Ritual
                </Button>
              </div>
            )}

            {phase === "playing" && (
              <div className="space-y-4">
                <p className="text-center text-purple-200">
                  The crystal whispers of a number between 1 and 10...
                </p>
                
                {feedback && (
                  <div className="text-center p-2 rounded bg-purple-900/50 border border-purple-500/50">
                    <p className="text-purple-300">{feedback}</p>
                  </div>
                )}

                <div className="flex gap-2">
                  <Input
                    type="number"
                    placeholder="Your guess..."
                    value={guess}
                    onChange={(e) => setGuess(e.target.value)}
                    onKeyPress={handleKeyPress}
                    min="1"
                    max="10"
                    className="bg-black/50 border-purple-500/50 text-white placeholder-purple-300"
                  />
                  <Button
                    onClick={handleGuess}
                    disabled={!guess || isNaN(parseInt(guess)) || parseInt(guess) < 1 || parseInt(guess) > 10}
                    className="bg-purple-600 hover:bg-purple-700 text-white"
                  >
                    Divine
                  </Button>
                </div>

                {remainingChoices.length > 0 && (
                  <div className="text-center">
                    <p className="text-sm text-purple-300 mb-2">Possible numbers:</p>
                    <div className="flex flex-wrap justify-center gap-1">
                      {remainingChoices.map((num) => (
                        <span
                          key={num}
                          className="px-2 py-1 bg-purple-800/50 border border-purple-400/50 rounded text-xs text-purple-200"
                        >
                          {num}
                        </span>
                      ))}
                    </div>
                  </div>
                )}

                {guesses.length > 0 && (
                  <div className="text-center">
                    <p className="text-sm text-purple-300 mb-2">Your attempts:</p>
                    <div className="flex flex-wrap justify-center gap-1">
                      {guesses.map((g, index) => (
                        <span
                          key={index}
                          className="px-2 py-1 bg-gray-800/50 border border-gray-600/50 rounded text-xs text-gray-300"
                        >
                          {g}
                        </span>
                      ))}
                    </div>
                  </div>
                )}
              </div>
            )}

            {phase === "won" && (
              <div className="text-center space-y-4">
                <div className="text-green-400">
                  <Star className="h-12 w-12 mx-auto mb-2" />
                  <p className="text-lg font-bold">Mystical Success!</p>
                  <p className="text-sm">The crystal reveals its secret: {currentNumber}</p>
                  <p className="text-sm">Attempts: {guesses.length}</p>
                </div>
                {round < maxRounds ? (
                  <Button
                    onClick={nextRound}
                    className="w-full bg-green-600 hover:bg-green-700 text-white"
                  >
                    Next Ritual
                  </Button>
                ) : (
                  <div className="space-y-2">
                    <p className="text-purple-300">Final Score: {score}</p>
                    <Button
                      onClick={startNewGame}
                      className="w-full bg-purple-600 hover:bg-purple-700 text-white"
                    >
                      New Quest
                    </Button>
                  </div>
                )}
              </div>
            )}

            {phase === "lost" && (
              <div className="text-center space-y-4">
                <div className="text-red-400">
                  <p className="text-lg font-bold">The Crystal Clouds Over...</p>
                  <p className="text-sm">The sacred number was: {currentNumber}</p>
                </div>
                {round < maxRounds ? (
                  <Button
                    onClick={nextRound}
                    className="w-full bg-red-600 hover:bg-red-700 text-white"
                  >
                    Try Another Crystal
                  </Button>
                ) : (
                  <div className="space-y-2">
                    <p className="text-purple-300">Final Score: {score}</p>
                    <Button
                      onClick={startNewGame}
                      className="w-full bg-purple-600 hover:bg-purple-700 text-white"
                    >
                      New Quest
                    </Button>
                  </div>
                )}
              </div>
            )}
          </CardContent>
        </Card>
      </div>
    </div>
  );
}
