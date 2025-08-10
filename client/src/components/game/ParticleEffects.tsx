import { useRef, useMemo } from "react";
import { useFrame } from "@react-three/fiber";
import * as THREE from "three";
import { useFantasyGame } from "@/lib/stores/useFantasyGame";

export default function ParticleEffects() {
  const particlesRef = useRef<THREE.Points>(null);
  const { phase } = useFantasyGame();

  // Create particle system
  const { positions, colors } = useMemo(() => {
    const count = 100;
    const positions = new Float32Array(count * 3);
    const colors = new Float32Array(count * 3);

    for (let i = 0; i < count; i++) {
      const i3 = i * 3;
      
      // Random positions around the crystal orb
      const radius = 3 + Math.random() * 5;
      const theta = Math.random() * Math.PI * 2;
      const phi = Math.random() * Math.PI;
      
      positions[i3] = radius * Math.sin(phi) * Math.cos(theta);
      positions[i3 + 1] = radius * Math.cos(phi) + 2;
      positions[i3 + 2] = radius * Math.sin(phi) * Math.sin(theta);

      // Purple-ish colors
      colors[i3] = 0.6 + Math.random() * 0.4; // R
      colors[i3 + 1] = 0.4 + Math.random() * 0.3; // G
      colors[i3 + 2] = 0.8 + Math.random() * 0.2; // B
    }

    return { positions, colors };
  }, []);

  useFrame((state) => {
    if (particlesRef.current) {
      const time = state.clock.elapsedTime;
      
      // Animate particles
      particlesRef.current.rotation.y = time * 0.1;
      
      // Pulsing effect based on game phase
      let scale = 1;
      if (phase === "won") {
        scale = 1 + Math.sin(time * 8) * 0.3;
      } else if (phase === "lost") {
        scale = 0.5 + Math.sin(time * 4) * 0.2;
      } else {
        scale = 1 + Math.sin(time * 2) * 0.1;
      }
      
      particlesRef.current.scale.setScalar(scale);
    }
  });

  return (
    <points ref={particlesRef}>
      <bufferGeometry>
        <bufferAttribute
          attach="attributes-position"
          count={positions.length / 3}
          array={positions}
          itemSize={3}
        />
        <bufferAttribute
          attach="attributes-color"
          count={colors.length / 3}
          array={colors}
          itemSize={3}
        />
      </bufferGeometry>
      <pointsMaterial
        size={0.05}
        vertexColors
        transparent
        opacity={0.8}
        sizeAttenuation
      />
    </points>
  );
}
