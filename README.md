# sentry_jailbird

A minimal Flutter app for verifying the sentry-native native backend in a
strictly confined snap.

- [getsentry/sentry-dart#4237](https://github.com/getsentry/sentry-dart/pull/4237):
  opt-in native backend for Flutter
- [getsentry/sentry-native#2347](https://github.com/getsentry/sentry-native/pull/2347):
  support for sandboxed Linux apps

## Snap

Build sentry-native from `source-branch` or `source-tag` in
`snap/snapcraft.yaml`, then:

```bash
snapcraft pack
sudo snap install --dangerous sentry-jailbird_0.1_amd64.snap
SENTRY_DSN=<dsn> sentry-jailbird
```

Pass `crash` to abort right after init. Run `snapcraft clean sentry-native`
after switching the sentry-native source.

## Local

```bash
export SENTRY_NATIVE_BACKEND=native
export SENTRY_NATIVE_SOURCE_DIR=/path/to/sentry-native # optional
flutter build linux
SENTRY_DSN=<dsn> build/linux/x64/release/bundle/sentry_jailbird
```
