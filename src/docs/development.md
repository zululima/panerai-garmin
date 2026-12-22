# Development

What a person does by hand once, on a Mac. The build and simulator commands are in
[src/CLAUDE.md](../CLAUDE.md).

1. Install a Java runtime, which the SDK's compiler runs on, and Garmin's SDK Manager. The face was
   built with Temurin 21:

   ```bash
   brew install --cask temurin@21 connectiq-sdk-manager
   ```

2. Open the SDK Manager, sign in, and download Connect IQ SDK 9.3.0 and the Instinct 3 AMOLED 50mm
   device in it.
3. Make a developer key, from the repository's root. Git ignores it.

   ```bash
   openssl genrsa -out src/developer_key.pem 4096 && \
     openssl pkcs8 -topk8 -inform PEM -outform DER -in src/developer_key.pem \
     -out src/developer_key.der -nocrypt && \
     rm src/developer_key.pem
   ```
