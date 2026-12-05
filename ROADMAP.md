# Z33 Space — Roadmap

Z33 Space is an offline drawing and design app for an 11-inch Android tablet.
It grows from flat drawing into 3D and VR-style space drawing, on the same engine,
in stages. Every stage ends with an installable APK.

## The laws (carried over from the owner's locked decisions)

These are settled. They do not get re-debated.

- 100% offline. No accounts, no cloud, no tracking.
- Pinch = zoom ONLY. No two-finger rotate, no tap-undo, no zoom buttons.
- Undo/redo = the arrows at the TOP of the screen. Nothing else.
- Every tool gets its own small popup with only that tool's options.
- Pen and eraser float near the canvas as draggable buttons, one per hand,
  tap to switch. Positions remembered. Mirrored for left-handed users.
- Tools menu = accordion rows (many open at once), title left, arrow right.
- No shape/text/in-app galleries. Saved works are listed on Home.
- Clear is dangerous, so it asks first: YES/NO.
- Menus are calm moments. The drawing path must be instant.
- Nothing may be applied blind: every effect shows a real sample first.
- Built for a 4GB RAM tablet. Speed on this device is a hard requirement.

## Stage 0 — First drawing app (in progress now)

- Pen draws with finger and stylus, pressure-sensitive.
- Undo/redo arrows at the top.
- Colour picker, brush size slider.
- Clear with YES/NO guard.
- Autosave: leave the app, come back, work is still there.
- GitHub builds the APK automatically on every change.

## Stage 1 — The pen family

- Pen Manager: list of pens, add/delete, per-pen tip (blunt/round),
  even vs tapered, pressure response, smoothing per pen.
- Floating PEN + RUB draggable buttons (one per hand, palm-rejection guard).
- Eraser: partial scrape-erase that cuts strokes into pieces, fine tip,
  works with undo.

## Stage 2 — Colour done properly

- The spinning colour wheel that lives on the left, on a changeable ground
  (defaults to the canvas colour).
- Wheel of blacks first; the wheel fills with the user's own colours over time.
- Palette Box: save/name/export/import palettes. Eyedropper. Bucket tool.
- Preview-before-use: every colour proven on a trial patch before use.

## Stage 3 — Structure

- Real layers: show/hide eye, lock, reorder.
- Shape recognition (line / circle / polygon) and shape border controls:
  delete, flip, copy, move, resize, the 360° axis slider, border pop-up.
- Page setup: portrait / landscape / square artboards.
- Save popup: import / export / save / save as / discard.
- SVG + PNG export.

## Stage 4 — Into 3D space (the VR core, part 1)

- Draw on a plane inside a 3D space; touch camera: orbit, zoom, pan.
- Strokes gain depth. Turn the page and see the drawing from all angles.
- Spin-view: turn a flat design into a solid, turntable it with a finger
  (the Spin Studio idea, inside the app, firewalled from drawing).
- Save a PNG of any view.

## Stage 5 — VR-style interaction (the VR core, part 2)

- Walk-through camera: move through the drawing like a room.
- Spatial gallery: saved works hang in the space.
- Mood-angle viewing: light and viewing angle change what the viewer sees
  (the owner's interactive-art principle).
- 3D export: STL of solids, so others can print or view them.

## Stage 6 — Headset-ready (when the world is ready)

- The same project exports to OpenXR headsets (Quest/Pico class).
- No rewrite: the drawing engine from Stages 0–3 IS the VR engine.
