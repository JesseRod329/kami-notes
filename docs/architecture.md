# Architecture Overview

KAMI NOTES is a menubar-only macOS app with two windows:

- Notch hit window (`NotchHitWindowController`): transparent interaction region.
- Panel window (`PanelWindowController`): expanded note UI.

## Data flow

- `NoteStore` is the source of truth for note text, visual mode, accent, and editor mode.
- `NotePersistence` stores and loads `NoteDocument` from app support.
- `PanelState` tracks expansion, focus, pointer state, and smart auto-close behavior.

## Rendering

- Sticky mode: accent-tinted classic note surface.
- Glass mode:
  - macOS 26+: `glassEffect` and AppKit glass views.
  - macOS 14-25: material fallback.

## Input triggers

- Notch hover (250ms intent delay)
- Notch click
- Global hotkey via KeyboardShortcuts
