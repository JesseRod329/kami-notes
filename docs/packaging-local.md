# Local Packaging (Source-First)

KAMI NOTES v1 is source-first. Use local packaging for personal testing.

## Build and package

```bash
xcodegen generate
scripts/package-local.sh
```

Output artifacts are created in `dist/`.

## Notes

- Artifacts are unsigned or ad-hoc signed for local use.
- These artifacts are not notarized or stapled.
- Expect Gatekeeper prompts for distributed binaries.
