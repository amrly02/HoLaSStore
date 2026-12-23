# Installing HoLaSStore

You need a Windows PC, Mac or Linux computer once. After that, the iPhone can refresh the app itself.
Consider using a spare Apple ID, because sign-in uses Apple services in an unofficial way.

1. Download `HoLaSStore.ipa` from the beta pre-release on the [Releases page](https://github.com/amrly02/HoLaSStore/releases).
2. Install it from the computer with a sideloading tool that accepts any IPA, signed with your Apple ID.
3. On the iPhone, trust your Apple ID in Settings > General > VPN & Device Management. On iOS 16 or later,
   also turn on Developer Mode in Settings > Privacy & Security.
4. Make a pairing file on the computer with [idevice_pair](https://github.com/jkcoxson/idevice_pair) and copy it
   to the iPhone. On iOS 26.4 or later it must be a remote pairing (RPPairing) file, because the older lockdown
   type does not work over WireGuard.
5. Open HoLaSStore and follow the setup: import the pairing file, get WireGuard, add the tunnel, turn it on,
   then sign in with the same Apple ID.
6. In My Apps, refresh HoLaSStore once to check that it can renew itself.

## Keeping it working

- Refresh before the 7 days run out, with WireGuard on and the phone on Wi-Fi.
- If HoLaSStore expires, install it again from the computer without deleting it first.
- Never share your pairing file. It gives access to your iPhone.
- The tunnel uses the same keys as SideStore, which are public. Its server only listens inside the phone.
