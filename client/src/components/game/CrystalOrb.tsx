import { useRef } from "react";
import { useFrame } from "@react-three/fiber";
import { Sphere } from "@react-three/drei";
import * as THREE from "three";
import { useFantasyGame } from "@/lib/stores/useFantasyGame";

export default function CrystalOrb() {
  const orbRef = useRef<THREE.Mesh>(null);
  const { phase, feedback } = useFantasyGame();

  useFrame((state) => {
    if (orbRef.current) {
      // Gentle floating motion
      orbRef.current.position.y = 2 + Math.sin(state.clock.elapsedTime * 2) * 0.3;
      
      // Rotation based on game state
      orbRef.current.rotation.y += 0.01;
      orbRef.current.rotation.x = Math.sin(state.clock.elapsedTime * 1.5) * 0.1;

      // Color changes based on feedback
      const material = orbRef.current.material as THREE.MeshStandardMaterial;
      if (phase === "won") {
        material.color.setHex(0x00ff00); // Green for success
        material.emissive.setHex(0x004400);
      } else if (phase === "lost") {
        material.color.setHex(0xff0000); // Red for failure
        material.emissive.setHex(0x440000);
      } else if (feedback) {
        material.color.setHex(0x9f7aea); // Purple for feedback
        material.emissive.setHex(0x4a1a5a);
      } else {
        material.color.setHex(0x6b73ff); // Default blue
        material.emissive.setHex(0x1a1a4a);
      }
    }
  });

  return (
    <group>
      <Sphere ref={orbRef} args={[1.5, 32, 32]} position={[0, 2, 0]}>
        <meshStandardMaterial
          color="#6b73ff"
          emissive="#1a1a4a"
          roughness={0.1}
          metalness={0.8}
          transparent
          opacity={0.8}
        />
      </Sphere>
      
      {/* Inner glow */}
      <Sphere args={[1.2, 16, 16]} position={[0, 2, 0]}>
        <meshBasicMaterial
          color="#ffffff"
          transparent
          opacity={0.1}
        />
      </Sphere>
    </group>
  );
}
