import { useEffect, useState } from 'react';
import { StyleSheet, Text } from 'react-native';

import { apiUrl, isApiRunning } from '@/api';
import { colors, fonts } from '@/theme';

/** Development only: shows whether the app can reach the API. */
export function ApiStatus() {
  const [running, setRunning] = useState<boolean>();

  useEffect(() => {
    let active = true;
    isApiRunning().then((result) => {
      if (active) setRunning(result);
    });
    return () => {
      active = false;
    };
  }, []);

  let text = 'Looking for the API…';
  if (running === true) text = 'Connected to the API';
  if (running === false) text = `Can't reach the API at ${apiUrl}`;

  return <Text style={styles.text}>{text}</Text>;
}

const styles = StyleSheet.create({
  text: { fontFamily: fonts.body, fontSize: 15, color: colors.softAubergine },
});
