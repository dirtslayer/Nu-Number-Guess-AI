import { useRef } from "react";
import { useFrame, useLoader } from "@react-three/fiber";
import { TextureLoader } from "three";
import * as THREE from "three";

export default function MagicalEnvironment() {
  const platformRef = useRef<THREE.Mesh>(null);
  const grassTexture = useLoader(TextureLoader, "/textures/grass.png");
  
  // Configure texture
  grassTexture.wrapS = grassTexture.wrapT = THREE.RepeatWrapping;
  grassTexture.repeat.set(4, 4);

  useFrame((state) => {
    if (platformRef.current) {
      // Subtle floating motion for the platform
      platformRef.current.position.y = -0.5 + Math.sin(state.clock.elapsedTime * 0.5) * 0.1;
    }
  });

  return (
    <group>
      {/* Main platform */}
      <mesh ref={platformRef} position={[0, -0.5, 0]} receiveShadow>
        <cylinderGeometry args={[8, 8, 0.5, 32]} />
        <meshStandardMaterial
          map={grassTexture}
          color="#2d5a3d"
        />
      </mesh>

      {/* Mystical pillars */}
      {Array.from({ length: 6 }, (_, i) => {
        const angle = (i / 6) * Math.PI * 2;
        const x = Math.cos(angle) * 6;
        const z = Math.sin(angle) * 6;
        
        return (
          <group key={i} position={[x, 0, z]}>
            <mesh position={[0, 1.5, 0]} castShadow>
              <cylinderGeometry args={[0.3, 0.3, 3, 8]} />
              <meshStandardMaterial
                color="#4a5568"
                roughness={0.8}
                metalness={0.2}
              />
            </mesh>
            
            {/* Glowing top */}
            <mesh position={[0, 3.2, 0]}>
              <sphereGeometry args={[0.4, 8, 8]} />
              <meshBasicMaterial
                color="#9f7aea"
                transparent
                opacity={0.6}
              />
            </mesh>
          </group>
        );
      })}

      {/* Ancient runes around the platform */}
      {Array.from({ length: 12 }, (_, i) => {
        const angle = (i / 12) * Math.PI * 2;
        const x = Math.cos(angle) * 9;
        const z = Math.sin(angle) * 9;
        
        return (
          <mesh key={i} position={[x, 0.1, z]} rotation={[-Math.PI / 2, 0, angle]}>
            <planeGeometry args={[0.8, 0.8]} />
            <meshBasicMaterial
              color="#ffd700"
              transparent
              opacity={0.7}
            />
          </mesh>
        );
      })}
    </group>
  );
}
