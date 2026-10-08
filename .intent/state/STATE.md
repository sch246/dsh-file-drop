# File drop installation and maintenance map

## Workspace operation convention

Use the [root operation table](../../README.md#workspace-operations) for `build`, `typecheck`, `setup`, `inspect` and `remove`. The repository root owns development tools, scripts and this intent package; installable artifacts live under `packages/`. Select `DSH_CHECKOUT`, and explicit `DSH_HOME`/`DSH_PROFILE` for profile operations. Setup and removal inspect unless passed `--install` or `--remove`; inspect never mutates. Preserve existing plugin transactions, Host ownership and separate service activation. Build/typecheck/test invoke prepared local Node tools without installing dependencies.

Keep independent repository and package versions. Require compatible API ranges, not equal versions; optional cooperation is not a required dependency. Distribute MIT license text with each package and retain copyright attribution. Record selected installations, verification evidence and historical implementation gaps in [LOG](../logs/2026-09-07-standardized-workspace-operations.md); this map owns intended effects and reusable operations.

## Intended behavior

One optional browser plugin routes native `Files` drags to the deepest registered live DOM region. A rejecting nested target blocks its ancestors. Only that target shows hover feedback and receives a dropped batch; files outside registered regions never enter Chat or a file manager. The provider may prevent browser file navigation outside targets while leaving text and internal-tab drags untouched. Registration removal, aborted drags and plugin disposal clear hover and owned listeners. Consumer callback failures reach its error handler, or the browser console when none is supplied.

The routing service owns no upload protocol, filesystem, directory, image policy or overlay. Chat's optional adapter occupies `conversation.input.fileDrop`, uses its localized labels, and forwards accepted batches through InputBar's image validation. The attachment renderer owns the draft rail and original-image preview. A manager may consume `ctx.fileDrop` without requiring it; the manager owns each target-group overlay, SVG, destination selection and upload operation. The native Host supplies a default drop occupant. Disabling or removing this replacement restores native document drops and preserves the independent attachment rail and ordinary paste/button input.

## Locate and adapt

- [Public types](../../packages/dsh-file-drop/src/types.ts) define region callbacks and disposal. [Router](../../packages/dsh-file-drop/src/client/router.ts) owns browser events. [Chat adapter](../../packages/dsh-file-drop/src/client/ChatFileDrop.tsx) owns Chat hover presentation.
- [Package reference](../../packages/dsh-file-drop/README.md) owns package exports and exact runtime behavior. [Build](../../scripts/build.sh) writes only candidate artifacts; use direct existing compiler tools without package-manager auto-install.
- Native `conversation.input.fileDrop` supplies the region id, localized invitation, intake policy, and directory-aware callback. This plugin replaces that single occupant; it never edits Host source or adopts historical patch receipts.

Read the selected Host revision, profile Bundle list and dependency resolution before maintenance. Build the selected Host declarations before this plugin. Preserve unrelated Host modifications and profile fields; the native seat requires no plugin-owned Host patch or receipt. Historical deployment receipts remain execution records.

## Install, verify and remove

Set `DSH_CHECKOUT` to the selected Harness checkout, `DSH_HOME` to the selected home and `DSH_PROFILE` to the profile name. `bash scripts/setup.sh` inspects by default. `bash scripts/setup.sh --install` builds this plugin and uses the native Harness plugin transaction to add its package. Build the selected Host declarations and browser artifacts before building this plugin or activating the composition. For first install or Bundle changes, perform these steps in a private Home with the intended package set before touching a managed profile. Setup does not restart services.

After a profile transaction, `bash scripts/inspect.sh` checks the Bundle, dependency, lock entry and actual resolved target, and inspects native Host prerequisites. On an independently started candidate composition, manually drag files over Chat, a manager target if present, and empty page space. Confirm one target overlay, target-specific intake, blocked-region refusal, text/tab drag preservation and clean removal. Simple gestures need no browser automation or performance comparison.

`bash scripts/remove.sh` inspects by default. `bash scripts/remove.sh --remove` removes the Bundle through the Harness plugin transaction and refuses removal when a declared required consumer remains. It never reverses Host source or manually deletes package-manager links. Keep the selected Host artifacts intact. Optional consumers retain their ordinary UI while the service is absent; Chat returns to its native drop occupant. Preserve source and profile state on any transaction conflict, resolve the reported conflict, and retry the explicit operation. Installation on disk and accepted activation are separate facts recorded in [LOG](../LOG.md).

## Maintenance verification

Confirmed product behavior is maintained in this map. Do not regenerate a parallel UI, routing or service-workflow test suite from it. Use direct observation for the affected interaction; retain only useful external-contract, artifact-compatibility and mechanical-integrity checks, selecting them when that surface changes. The root manifest lists any retained check entry; it is not a mandatory maintenance gate. [The cleanup record](../logs/2026-09-08-test-authority-cleanup.md) explains the selection and what was actually checked.
