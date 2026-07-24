# Guide d'installation Firebase pour l'application Brave

Ce document décrit, pas à pas, ce que vous devez faire côté Firebase pour synchroniser et sécuriser l'application Flutter `Brave` (Auth, Firestore, Storage, FCM). Suivez chaque section dans l'ordre.

---

## Pré-requis
- Compte Google / accès à la console Firebase
- Avoir le projet Flutter ouvert (chemin: `app/brave`)
- SDK Flutter installé et `flutter pub get` OK
- Accès à la configuration Android (package name) et iOS (bundle id)

---

## 1) Créer le projet Firebase

1. Ouvrir https://console.firebase.google.com/ et créer un nouveau projet (`Brave` ou le nom souhaité).
2. Si vous prévoyez d'utiliser Storage/Cloud Functions/Firestore intensivement, activez la facturation (Spark a des limites).

---

## 2) Ajouter l'application Android

1. Dans la console Firebase → Project Overview → Add app → Android.
2. Package name: utilisez le `applicationId` de `android/app/build.gradle` (ex: `com.yourcompany.brave`).
3. (Optionnel mais recommandé) Ajoutez les empreintes SHA-1 et SHA-256 (pour certains services Google, Google Sign-In, App Check, etc.). Obtenez-les via:

```powershell
keytool -list -v -keystore %USERPROFILE%\.android\debug.keystore -alias androiddebugkey -storepass android -keypass android
```

4. Téléchargez `google-services.json` et placez-le dans `android/app/`.

5. Modifier les fichiers Gradle (si non déjà configurés) :

- `android/build.gradle` (project level): ajouter le classpath

```groovy
buildscript {
  dependencies {
    classpath 'com.google.gms:google-services:4.3.15'
  }
}
```

- `android/app/build.gradle`: en bas du fichier, appliquer le plugin

```groovy
apply plugin: 'com.google.gms.google-services'
```

6. Vérifier `minSdkVersion` (pour firebase_messaging, minSdk 21 est recommandé). Editer `android/app/build.gradle` si besoin.

---

## 3) Ajouter l'application iOS

1. Dans Firebase Console → Add app → iOS.
2. Bundle ID: utilisez le `PRODUCT_BUNDLE_IDENTIFIER` de Xcode / `ios/Runner.xcodeproj` (ex: `com.yourcompany.brave`).
3. Téléchargez `GoogleService-Info.plist` et ajoutez-le au runner iOS (Xcode → Runner → Add Files).
4. Ouvrir `ios/Podfile` et s'assurer que la platform est >= 11.0 :

```ruby
platform :ios, '11.0'
```

5. Activer la capability Push Notifications et Background Modes (fetch) dans Xcode.
6. Pour FCM iOS, dans Firebase Console → Project Settings → Cloud Messaging, upload your APNs Auth Key (p8) with key ID and Team ID.

---

## 4) Activer Authentication

1. Dans Firebase Console → Authentication → Sign-in method → activer `Email/Password`.
2. Désactiver l'inscription publique (if desired): vous contrôlez la création de comptes via la console Admin ou via un outil d'administration.
3. Créer au moins un compte test via Console → Users ou par Admin SDK.

Gestion des rôles (recommandé):
- Utiliser les `custom claims` pour stocker `role` (`admin`, `manager`, `employee`, `guest`).

Exemple Node.js (Admin SDK) pour ajouter un claim :

```js
const admin = require('firebase-admin');
admin.auth().setCustomUserClaims(uid, { role: 'admin' })
  .then(() => console.log('Claim set'))
  .catch(console.error);
```

Note: les `custom claims` nécessitent l'Admin SDK (Cloud Functions ou script serveur). Vous pouvez créer une interface d'administration pour automatiser cela.

---

## 5) Firestore (database)

1. Dans Firebase Console → Firestore Database → Create database → Production mode (ou test mais adaptez règles).
2. Choisir la localisation (eu-west, europe-west1, etc.) proximité de vos utilisateurs.

### Structure recommandée (exemples)

- `users/{uid}`
  - `name` (string)
  - `email` (string)
  - `role` (string)
  - `department` (string)
  - `avatarUrl` (string)
  - `joinedAt` (timestamp)
  - `fcmTokens` (map/array or subcollection `fcmTokens/{tokenDoc}`)

- `posts/{postId}`
  - `authorId`, `content`, `imageUrl` (optional), `createdAt`, `audience` ('company'|'department'), `department`

- `comments/{commentId}` or subcollection `posts/{postId}/comments/{commentId}`
  - `authorId`, `text`, `createdAt`

- `reactions` either as map on post `reactions: {like: 12, clap: 3}` and per-user documents to prevent multi-react abuse: `posts/{postId}/reactions/{userId}`

- `conversations/{convId}`
  - `participants: [uid1, uid2]`, `lastMessage`, `updatedAt`

- `conversations/{convId}/messages/{msgId}`
  - `senderId`, `text`, `attachments`, `createdAt`, `seenBy: [uid]`

- `notifications/{notifId}`
  - `type`, `targetId`, `recipientId`, `data`, `createdAt`, `read: bool`

### Indexes
- Pour queries par `createdAt` ou `updatedAt`, créez des index composite via la console si Firestore vous le demande.

---

## 6) Règles de sécurité Firestore (exemple)

Copiez-collez et adaptez ces règles dans Firebase → Firestore → Rules.

```js
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    // Users: each user can read their own doc; admins can read all
    match /users/{userId} {
      allow read: if request.auth != null && (request.auth.uid == userId || request.auth.token.role == 'admin');
      allow create: if request.auth != null && request.auth.uid == userId;
      allow update: if request.auth != null && request.auth.uid == userId;
      allow delete: if request.auth != null && request.auth.token.role == 'admin';
    }

    // Posts: authenticated users can create; author or admin can edit/delete
    match /posts/{postId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && request.resource.data.authorId == request.auth.uid;
      allow update, delete: if request.auth != null && (resource.data.authorId == request.auth.uid || request.auth.token.role == 'admin');
    }

    // Conversations & messages: participants only
    match /conversations/{convId} {
      allow read: if request.auth != null && request.auth.uid in resource.data.participants;
      allow create: if request.auth != null && request.resource.data.participants is list && request.auth.uid in request.resource.data.participants;

      match /messages/{msgId} {
        allow read: if request.auth != null && request.auth.uid in get(/databases/$(database)/documents/conversations/$(convId)).data.participants;
        allow create: if request.auth != null && request.resource.data.senderId == request.auth.uid;
      }
    }

    // Notifications: recipient only
    match /notifications/{nid} {
      allow read, update: if request.auth != null && resource.data.recipientId == request.auth.uid;
      allow create: if request.auth != null; // created by trusted backend
    }
  }
}
```

> Adaptez les règles selon vos besoins. Tester avec l'outil de simulation avant de mettre en production.

---

## 7) Storage (images & documents)

1. Dans Firebase Console → Storage → Get started → choisir emplacement.
2. Structure suggérée:
  - `profile_pictures/{uid}/{filename}`
  - `post_images/{postId}/{filename}`
  - `documents/{docId}/{filename}`

### Règles Storage (exemple)

```js
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    // profile pictures: only owner can write, any authenticated can read
    match /profile_pictures/{userId}/{file} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }

    // post images: authenticated users can upload; deletes by owner or admin
    match /post_images/{postId}/{file} {
      allow read: if request.auth != null;
      allow write: if request.auth != null; // additional validation via Firestore integrity checks recommended
    }

    // default deny
    match /{allPaths=**} { allow read, write: if false; }
  }
}
```

---

## 7.1) Stockage Cloudinary pour les images

Dans ce projet, les fichiers image seront envoyés sur Cloudinary via un backend sécurisé. Firebase continuera de gérer l'authentification et Firestore, mais les images de post seront stockées sur Cloudinary.

1. Ouvrir `https://cloudinary.com/`.
2. Cliquer sur `Sign up` en haut à droite.
3. Cliquer sur `Create free account`.
4. Remplir le formulaire avec ton nom, email et mot de passe.
5. Confirmer l'email si Cloudinary le demande.
6. Depuis le dashboard Cloudinary, aller dans `Account Details` ou `API Environment variable`.
7. Copier les valeurs suivantes :
  - `cloud_name`
  - `api_key`
  - `api_secret`

8. Dans le dossier `app/brave/cloudinary-backend`, créer un fichier `.env` :

```env
CLOUDINARY_CLOUD_NAME=ton_cloud_name
CLOUDINARY_API_KEY=ton_api_key
CLOUDINARY_API_SECRET=ton_api_secret
PORT=3000
```

9. Installer les dépendances backend :

```powershell
cd app\brave\cloudinary-backend
npm install
```

10. Démarrer le backend :

```powershell
npm start
```

11. Vérifier le backend dans le navigateur :

```text
http://localhost:3000/
```

12. L'endpoint d'upload est :

- `POST http://localhost:3000/upload`
- champ `file` en `multipart/form-data`

13. Pour les simulateurs/emulateurs Flutter :
  - Android emulator : utiliser `http://10.0.2.2:3000`
  - iOS simulator : utiliser `http://localhost:3000`
  - vrai appareil : utiliser l'IP de ta machine `http://<ton-ip-local>:3000`

14. Ne jamais stocker `CLOUDINARY_API_SECRET` côté client Flutter.

15. Dans Flutter, envoyer l'image au backend, puis stocker l'URL retournée (`secure_url`) dans Firestore ou dans ton backend de posts.

---

## 8) FCM (push notifications)

1. Dans Firebase Console → Cloud Messaging, notez les clés (Server key si besoin pour serveur); pour iOS, téléversez la clé APNs (p8).
2. Dans l'app Flutter: récupérer le token et le stocker en Firestore (`users/{uid}/fcmTokens/{tokenDoc}`).

Exemple Flutter (concept):

```dart
import 'package:firebase_messaging/firebase_messaging.dart';

final fcm = FirebaseMessaging.instance;
final token = await fcm.getToken();
// stocker token dans users/{uid}/fcmTokens
```

3. Sur le backend (Cloud Functions) : envoyer notification lors d'un nouvel élément (message/comment): utiliser `admin.messaging().send()`.

Exemple basique Node Cloud Function:

```js
const functions = require('firebase-functions');
const admin = require('firebase-admin');
admin.initializeApp();

exports.onNewMessage = functions.firestore.document('conversations/{convId}/messages/{msgId}').onCreate(async (snap, ctx) => {
  const msg = snap.data();
  const tokens = [...]; // récupérer tokens des participants
  const payload = { notification: { title: 'Nouveau message', body: msg.text } };
  return admin.messaging().sendToDevice(tokens, payload);
});
```

---

## 9) Règles de confiance et comptes administrateur

- Les actions sensibles (assigner `role`, générer notifications globales) doivent être exécutées côté serveur (Cloud Functions ou API admin) — ne laissez pas le client modifier `role`.
- Pour créer des comptes administratifs, utilisez la console Firebase → Authentication → Add user, puis définissez `custom claims` via Admin SDK.

Exemple pour vérifier role côté client (Flutter): l'app lit `request.auth.token.role` via `IdTokenResult` ou lit le champ `role` dans `users/{uid}`.

```dart
final idTokenResult = await FirebaseAuth.instance.currentUser!.getIdTokenResult();
final role = idTokenResult.claims?['role'] ?? 'employee';
```

---

## 10) Déploiement et test

1. Placer `google-services.json` → `android/app/` et `GoogleService-Info.plist` → `ios/Runner/`.
2. Exécuter :

```powershell
cd app/brave
flutter pub get
flutter run
```

3. Tester :
  - Auth email/password
  - Création d'un `post` et upload d'image (vérifier dossier Storage)
  - Envoi d'un message (vérifier message dans Firestore)
  - Vérifier réception de notifications (FCM)

---

## 11) Exemples utiles et snippets

- Node.js script pour ajouter un rôle (Admin SDK):

```js
const admin = require('firebase-admin');
admin.initializeApp({ credential: admin.credential.applicationDefault() });
async function setRole(uid, role){
  await admin.auth().setCustomUserClaims(uid, { role });
}
```

- Flutter: sauvegarder token FCM sous `users/{uid}/fcmTokens/{token}` :

```dart
final token = await FirebaseMessaging.instance.getToken();
await FirebaseFirestore.instance.collection('users').doc(uid).collection('fcmTokens').doc(token).set({
  'token': token,
  'createdAt': FieldValue.serverTimestamp(),
});
```

---

## 12) Conseils de sécurité & bonnes pratiques
- Ne mettez jamais de clés privées dans le client. Utilisez Cloud Functions / Admin SDK pour opérations sensibles.
- Validez les métadonnées côté serveur (par ex. owner of uploaded image correspond à authorId du post).
- Activez App Check si possible pour protéger l'accès direct à Firestore/Storage.
- Configurez la journalisation et alertes si vous avez la facturation activée.

---

## 13) Résumé rapide (checklist)

- [ ] Créer projet Firebase
- [ ] Ajouter Android et iOS apps, télécharger `google-services.json` et `GoogleService-Info.plist`
- [ ] Activer Email/Password Auth
- [ ] Créer comptes test / définir custom claims pour rôles
- [ ] Créer Firestore DB et importer les règles proposées
- [ ] Configurer Storage et règles
- [ ] Configurer FCM (APNs key pour iOS)
- [ ] Implémenter sauvegarde des tokens FCM côté client
- [ ] (Optionnel) Déployer Cloud Functions pour notifications et automatisations

---

Si vous voulez, je peux :
- Générer automatiquement les règles Firestore/Storage dans la console (à l'aide d'un script),
- Créer des Cloud Functions d'exemple pour notifications,
- Implémenter l'authentification email/password et la gestion des `custom claims` directement dans le projet Flutter/Cloud Functions.

Dites-moi quelle étape vous voulez que j'automatise en premier.
