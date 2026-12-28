import { useState } from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';

import { ApiStatus } from '@/components/api-status';
import { GoogleLogo } from '@/components/google-logo';
import { ApplePlate, OrangePlate, TofuPlate } from '@/components/plates';
import { colors, fonts } from '@/theme';

export function Welcome() {
  const insets = useSafeAreaInsets();
  const [pressed, setPressed] = useState(false);

  return (
    <View style={styles.screen}>
      <View style={styles.plates} aria-hidden>
        <View style={styles.orange}>
          <OrangePlate size={300} />
        </View>
        <View style={styles.apple}>
          <ApplePlate size={164} />
        </View>
        <View style={styles.tofu}>
          <TofuPlate size={190} />
        </View>
      </View>

      <View style={styles.intro}>
        <Text role="heading" style={styles.title}>
          Log what you eat. See what’s left.
        </Text>
        <Text style={styles.body}>
          Get daily calorie and macro targets, and add food in a few taps.
        </Text>
        {__DEV__ && <ApiStatus />}
      </View>

      <View style={[styles.panel, { paddingBottom: insets.bottom + 24 }]}>
        {/* Google sign-in is the next slice. Until then the button says so. */}
        <Pressable role="button" style={styles.button} onPress={() => setPressed(true)}>
          <GoogleLogo size={22} />
          <Text style={styles.buttonText}>Continue with Google</Text>
        </Pressable>
        <Text style={styles.note} aria-live="polite">
          {pressed
            ? 'Sign-in is not set up yet.'
            : 'For adults 18 and older. General information, not medical advice.'}
        </Text>
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: colors.garlic },
  plates: { flex: 1, overflow: 'hidden' },
  orange: { position: 'absolute', left: -46, top: 84 },
  apple: { position: 'absolute', left: 226, top: 62 },
  tofu: { position: 'absolute', left: 232, top: 256 },
  intro: { paddingHorizontal: 22, paddingBottom: 28, gap: 12 },
  title: {
    fontFamily: fonts.title,
    fontSize: 38,
    lineHeight: 40,
    letterSpacing: -1,
    color: colors.aubergine,
  },
  body: { fontFamily: fonts.body, fontSize: 17, lineHeight: 25, color: colors.aubergine },
  panel: {
    backgroundColor: colors.aubergine,
    borderTopLeftRadius: 36,
    borderTopRightRadius: 36,
    paddingHorizontal: 22,
    paddingTop: 24,
    gap: 14,
  },
  button: {
    minHeight: 56,
    borderRadius: 28,
    backgroundColor: colors.white,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 12,
  },
  buttonText: { fontFamily: fonts.bodyBold, fontSize: 18, color: colors.deepAubergine },
  note: {
    fontFamily: fonts.body,
    fontSize: 15,
    lineHeight: 22,
    color: colors.onAubergine,
    textAlign: 'center',
  },
});
