# English verification form draft — not submitted

## App identity

Application: OpenPlayX. Project: openplayx.
Home: https://openplayx.com/
Privacy: https://openplayx.com/privacy/ (Google data supplement must be published before submission).
Scope requested for the Drive connection: https://www.googleapis.com/auth/drive.readonly
Basic account sign-in separately requests openid, email and profile.

## Scope justification (under 1,000 characters)

OpenPlayX is a native media player. Users explicitly connect their own Google Drive, browse folders, choose a media-library root, and index and play their existing media files. We use drive.readonly to list folders and file metadata and read original media bytes, including range requests for playback and seeking. The integration does not create, edit or delete Drive files. A selected folder is enforced by the app; the Google grant remains Drive-wide read-only. drive.metadata.readonly cannot read media bytes. drive.file would limit access to individually authorized files and require changing the existing folder-browsing and library-indexing workflow. We request no Drive permission for basic OpenPlayX account sign-in. Optional platform synchronization processes file identifiers, names and playback-related metadata; Drive access and refresh tokens remain on the device. We disclose server processing and will follow Google's assessment requirements.

## Reviewer explanation

The Drive feature extends access to a user's existing personal media library through folder browsing, indexing and playback in a native player. Please assess whether this functionality qualifies for the permitted Drive application categories. We do not represent this as a backup/sync application solely to qualify for a category.

Google Drive requests originate from the native client. The client uses authorization code flow with PKCE and refreshes tokens directly with Google. Drive metadata and media are fetched directly by the native client; playback is exposed to its player through a loopback-only gateway. Token storage is local SQLite, not Keychain or whole-database encryption.

When Space synchronization is used, account/root identifiers, catalog file identifiers and names, metadata associations and watch records are processed by the OpenPlayX platform. OAuth cloud tokens are excluded from synchronization; each device authorizes separately. We do not claim that all Google user data remains exclusively on the end-user device or that server-side derived data is outside the restricted-scope review.

Optional AI tools can expose library context to a configured model, and online subtitle generation can send extracted audio to a configured backend. The final submission must identify the enabled routes, named recipients, affirmative consent and retention controls. This paragraph must be updated after the outstanding audit and the product owner's decision; it must not be silently removed to hide these paths.

## Do not submit these unsupported claims

- “No Google data ever leaves the device.”
- “All synchronized data is end-to-end encrypted.”
- “Disconnecting deletes all data and revokes Google immediately.”
- “We qualify for a security assessment exemption.”
- “No AI provider receives Google-derived information.”
- “Google authorizes only the selected folder.”
- “Every advertised platform is supported by the currently configured iOS client.”

## Submission sequence

1. Reconcile public policy, actual consent, recipients and retention. Confirm the permitted app category honestly.
2. Complete domain ownership and brand verification, then publish branding.
3. Provide a working release/build and the demonstration video, covering relevant project clients and authorization routes.
4. Finalize this text against that exact release and submit from Verification Center.
5. Reply to Google review email. Start a security assessment only when Google requests it.
