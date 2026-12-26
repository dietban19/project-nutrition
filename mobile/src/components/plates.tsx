import { Svg, Circle, G, Path, Rect } from 'react-native-svg';

type Props = { size: number };

export function OrangePlate({ size }: Props) {
  return (
    <Svg width={size} height={size} viewBox="0 0 56 56">
      <Circle cx="28" cy="28" r="28" fill="#CFE8B4" />
      <Circle cx="28" cy="28" r="20" fill="#FF8A1F" />
      <Circle cx="28" cy="28" r="17" fill="#FFD9A8" />
      <G fill="#FF8A1F">
        <Path d="M28 26L23.500 13.500A15 15 0 0 1 32.500 13.500Z" transform="rotate(0 28 28)" />
        <Path d="M28 26L23.500 13.500A15 15 0 0 1 32.500 13.500Z" transform="rotate(45 28 28)" />
        <Path d="M28 26L23.500 13.500A15 15 0 0 1 32.500 13.500Z" transform="rotate(90 28 28)" />
        <Path d="M28 26L23.500 13.500A15 15 0 0 1 32.500 13.500Z" transform="rotate(135 28 28)" />
        <Path d="M28 26L23.500 13.500A15 15 0 0 1 32.500 13.500Z" transform="rotate(180 28 28)" />
        <Path d="M28 26L23.500 13.500A15 15 0 0 1 32.500 13.500Z" transform="rotate(225 28 28)" />
        <Path d="M28 26L23.500 13.500A15 15 0 0 1 32.500 13.500Z" transform="rotate(270 28 28)" />
        <Path d="M28 26L23.500 13.500A15 15 0 0 1 32.500 13.500Z" transform="rotate(315 28 28)" />
      </G>
    </Svg>
  );
}

export function ApplePlate({ size }: Props) {
  return (
    <Svg width={size} height={size} viewBox="0 0 56 56">
      <Circle cx="28" cy="28" r="28" fill="#CFE8B4" />
      <Path d="M28 17c8-6 18 0 16 11S34 45 28 42c-6 3-14-3-16-14s8-17 16-11z" fill="#FF8A1F" />
      <Path d="M28 21c5-3 11 1 10 8s-6 10-10 8c-4 2-9-1-10-8s5-11 10-8z" fill="#FFFFFF" />
      <Path d="M26 27c2 2 2 5 0 6-2-1-2-4 0-6zM31 27c2 2 2 5 0 6-2-1-2-4 0-6z" fill="#3A1D4D" />
    </Svg>
  );
}

export function TofuPlate({ size }: Props) {
  return (
    <Svg width={size} height={size} viewBox="0 0 56 56">
      <Circle cx="28" cy="28" r="28" fill="#EFEAF7" />
      <Circle cx="28" cy="28" r="19" fill="#FF8A1F" />
      <Path d="M28 9a19 19 0 0 1 0 38z" fill="#2F7D4F" />
      <G fill="#FFFFFF">
        <Rect x="18" y="20" width="8" height="8" rx="2" />
        <Rect x="30" y="17" width="8" height="8" rx="2" />
        <Rect x="28" y="32" width="8" height="8" rx="2" />
      </G>
    </Svg>
  );
}
