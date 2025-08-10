import { useFrame } from "@react-three/fiber";
import { OrbitControls, Stars } from "@react-three/drei";
import { useRef } from "react";
import * as THREE from "three";
import MagicalEnvironment from "./MagicalEnvironment";
import CrystalOrb from "./CrystalOrb";
import ParticleEffects from "./ParticleEffects";

export default function GameScene() {
  const groupRef = useRef<THREE.Group>(null);

  useFrame((state) => {
    // Gentle rotation for the entire scene
    if (groupRef.current) {
      groupRef.current.rotation.y += 0.001;
    }
  });

  return (
    <>
      {/* Ambient lighting */}
      <ambientLight intensity={0.3} color="#4a5568" />
      
      {/* Main directional light */}
      <directionalLight
        position={[10, 10, 5]}
        intensity={0.8}
        color="#ffd700"
        castShadow
        shadow-mapSize-width={2048}
        shadow-mapSize-height={2048}
      />
      
      {/* Secondary mystical light */}
      <pointLight
        position={[0, 8, 0]}
        intensity={1.2}
        color="#9f7aea"
        distance={20}
      />

      {/* Stars background */}
      <Stars
        radius={100}
        depth={50}
        count={5000}
        factor={4}
        saturation={0}
        fade
        speed={1}
      />

      <group ref={groupRef}>
        <MagicalEnvironment />
        <CrystalOrb />
        <ParticleEffects />
      </group>

      {/* Camera controls */}
      <OrbitControls
        enablePan={false}
        enableZoom={true}
        maxPolarAngle={Math.PI / 2}
        minDistance={5}
        maxDistance={20}
        autoRotate
        autoRotateSpeed={0.5}
      />
    </>
  );
}
