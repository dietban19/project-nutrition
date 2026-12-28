import { Figtree_400Regular, Figtree_700Bold } from '@expo-google-fonts/figtree';
import { Gabarito_800ExtraBold } from '@expo-google-fonts/gabarito';
import { useFonts } from 'expo-font';
import { Stack } from 'expo-router';
import * as SplashScreen from 'expo-splash-screen';
import { StatusBar } from 'expo-status-bar';
import { useEffect } from 'react';

SplashScreen.preventAutoHideAsync();

export default function RootLayout() {
  const [loaded, error] = useFonts({
    Gabarito_800ExtraBold,
    Figtree_400Regular,
    Figtree_700Bold,
  });
  // If a font fails to load, show the app in the system font instead of staying on the splash screen.
  const ready = loaded || error !== null;

  useEffect(() => {
    if (ready) SplashScreen.hideAsync();
  }, [ready]);

  if (!ready) return null;

  return (
    <>
      <StatusBar style="dark" />
      <Stack screenOptions={{ headerShown: false }} />
    </>
  );
}
