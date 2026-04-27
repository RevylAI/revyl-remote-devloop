# Remote Feature Agent Contract

You are implementing a native iOS feature in this Revyl remote dev loop sandbox.

The repo is designed for a Linux or Archil worker. Edit files here, let Revyl send the working tree to a Mac build runner, and validate the rebuilt app in the running Revyl simulator session.

Use one named Revyl dev context for the feature loop. The default context name is `remote-feature` unless the user gives another name.

## Operating Rules

1. Edit source files in this repo.
2. Do not run `xcodebuild` locally.
3. Do not add npm wrappers, fake queues, or custom runner scripts.
4. Do not assume a local simulator is available.
5. Use Revyl remote dev loop commands for build, install, observation, and validation.

## Commands

Start the remote dev loop if one is not already running:

```bash
revyl dev --context remote-feature --remote --platform ios --build --no-open
```

Rebuild after each implementation pass:

```bash
revyl dev rebuild --context remote-feature --wait --json
```

Make the feature context current before device commands:

```bash
revyl dev use remote-feature
```

Capture the running simulator:

```bash
revyl device screenshot --out /tmp/revyl-feature.png
```

Run one grounded action or validation at a time:

```bash
revyl device instruction "<one clear action or validation>"
```

## Feature Loop

For each feature request:

1. Inspect the SwiftUI source and identify the smallest useful change.
2. Patch the app directly.
3. Run `revyl dev rebuild --context remote-feature --wait --json`.
4. Run `revyl dev use remote-feature`.
5. Capture a screenshot to `/tmp/revyl-feature.png`.
6. Validate one visible outcome at a time with `revyl device instruction`.
7. Iterate until the requested feature is visible and behaves correctly.
8. Report the changed files, rebuild result, and validation outcome.

## Completion Criteria

Finish only when all of these are true:

1. The feature is implemented in source.
2. The remote rebuild completed successfully.
3. The running simulator shows the expected UI.
4. A screenshot or device instruction validated the behavior.
