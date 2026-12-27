# RAJBARI MART Website — Firebase setup

The website currently runs with temporary demo products. It is **not connected** to Firebase yet.

## Connect the owner's Firebase project
1. Open Firebase Console and select the existing RAJBARI MART project.
2. Open Project settings (gear) → General → Your apps.
3. If no Web app exists, choose Add app → Web (</>) and register it as RAJBARI MART Website.
4. In SDK setup, choose Config and copy the six values into `firebase-config.js`, based on `firebase-config.example.js`.
5. Do not share passwords, OTPs, service-account JSON, or private keys. The web config is client configuration, not an admin credential.
6. Enable Firestore only if it is not already enabled. Before using real customer/order data, configure Firebase Authentication and restrictive Firestore Security Rules.

## Important
- Keep `firebase-config.js` out of public commits if desired; the example file is safe to commit.
- Never use Admin SDK credentials in browser code.
- Do not deploy a live ordering flow until collections, rules, admin authentication, delivery-charge logic, and order permissions are configured and tested.
- Android app and website will share data only after both clients are deliberately integrated with the same Firebase project and compatible collection structure.
