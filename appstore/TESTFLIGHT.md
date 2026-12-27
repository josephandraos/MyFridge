# TestFlight without a Mac

GitHub builds, signs and uploads the app (`.github/workflows/testflight.yml`). You do the steps below once, all in a web browser on your PC.

## 1. Check your Team ID
<https://developer.apple.com/account> > **Membership details** > **Team ID**.
The project is set to `RV997F4M6J`. If yours is different, stop and say so: the project and the workflow must be changed first.

## 2. Register the identifiers
Developer account > **Certificates, Identifiers & Profiles** > **Identifiers**.
1. **App Groups** > add `group.johnmorchaw.MyFridge`.
2. **App IDs** > add `johnmorchaw.MyFridge` with **App Groups** (select the group) and **Sign in with Apple**.
3. **App IDs** > add `johnmorchaw.MyFridge.MyFridgeWidget` with **App Groups** (same group).

If Apple says an identifier is "not available" and it is not already in your list, another account owns it. Say so: we would pick a new bundle ID.

## 3. Register your iPhone
Needed so the build machine can sign the app.
1. Install **Apple Devices** from the Microsoft Store, plug in your iPhone and trust the PC.
2. On the device page, click the **Serial Number** until it shows **UDID**, then right-click to copy it.
3. Developer account > **Devices** > **+** > iOS, paste the UDID.

## 4. Create the app record
<https://appstoreconnect.apple.com> > **Apps** > **+** > **New App**: iOS, name `MyFridge Food Tracker`, bundle ID `johnmorchaw.MyFridge`, SKU `myfridge-001`.

## 5. Create the API key
App Store Connect > **Users and Access** > **Integrations** > **App Store Connect API** > **Team Keys** > **+**.
Name `GitHub`, access **Admin** (needed so it can sign). Download the `.p8` file: Apple lets you download it only once.

**This key controls your Apple account. Never paste it in a chat, an email or a file in the repo.**

## 6. Save three secrets in GitHub
<https://github.com/josephandraos/MyFridge/settings/secrets/actions> > **New repository secret**, three times:

| Name | Value |
|---|---|
| `ASC_KEY_ID` | the **Key ID** shown next to the key |
| `ASC_ISSUER_ID` | the **Issuer ID** shown above the list of keys |
| `ASC_KEY_P8` | open the `.p8` file in Notepad and paste everything, including the BEGIN and END lines |

## 7. Upload a build
GitHub repo > **Actions** > **Upload to TestFlight** > **Run workflow** (branch `main`).
When it turns green, wait for Apple to finish processing (App Store Connect > your app > **TestFlight**).

## 8. Install on your iPhone
In **TestFlight** > **Internal Testing**, create a group, add yourself, then install the **TestFlight** app on the iPhone and accept the invite.

## If it fails
Send me the link to the failed run. Note: each run may create a new "Apple Development" certificate in your account. If Apple reports too many certificates, revoke the ones named "Created via API".
