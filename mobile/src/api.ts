import Constants from 'expo-constants';

// In development the API runs on the same computer as Expo, so a phone finds it at the address
// it loaded the app from. Set EXPO_PUBLIC_API_URL to use another API.
function getApiUrl() {
  if (process.env.EXPO_PUBLIC_API_URL) return process.env.EXPO_PUBLIC_API_URL;
  const host = Constants.expoConfig?.hostUri?.split(':')[0] ?? 'localhost';
  return `http://${host}:3000/v1`;
}

export const apiUrl = getApiUrl();

/** True when the API answers within 5 seconds. */
export async function isApiRunning() {
  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), 5000);
  try {
    const response = await fetch(`${apiUrl}/health`, { signal: controller.signal });
    return response.ok;
  } catch {
    return false;
  } finally {
    clearTimeout(timeout);
  }
}
