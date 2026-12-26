// From the Evenplate design system. Every screen takes its colors and fonts from here.

export const colors = {
  garlic: '#EFEAF7',
  aubergine: '#3A1D4D',
  deepAubergine: '#2A1239',
  softAubergine: '#62487A',
  orange: '#FF8A1F',
  avocado: '#2F7D4F',
  avocadoInk: '#1F4A30',
  flesh: '#CFE8B4',
  pith: '#FFD9A8',
  track: '#DCD2EA',
  mist: '#A48FBB',
  /** Body text on aubergine. */
  onAubergine: '#E3D8EF',
  white: '#FFFFFF',
} as const;

/** Gabarito for titles and numbers, Figtree for everything else. */
export const fonts = {
  title: 'Gabarito_800ExtraBold',
  body: 'Figtree_400Regular',
  bodyBold: 'Figtree_700Bold',
} as const;
