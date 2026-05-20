---
name: jason-WebUiChinab2c
description: Use when designing, rebuilding, or iterating ChinaB2C web app pages that should follow Jason's preferred two-column AI workbench UI: left input/control panel, right result/workflow panel, step tabs, independent hidden-scroll areas, history modal, export/download actions, and restrained card-based SaaS styling.
---

# Jason Web UI ChinaB2C

Use this skill for ChinaB2C frontend pages, especially AI tools such as Listing generation, selling-point image generation, A+ workbench, image workflows, and similar “input -> plan/process -> result/export” experiences.

## Core Layout

Default to a two-column workbench:

- Left column: input, model selection, product/context fields, upload area, primary action.
- Right column: generated result, workflow progress, previews, editable outputs, history/export controls.
- Both columns should be visually balanced and persistent on desktop.
- Each column should have its own vertical scroll region when content overflows.
- Hide scrollbars while preserving scroll behavior.
- Avoid long single-page stacks where controls and results fight for vertical space.

Use a quiet SaaS style:

- White or near-white panels.
- Soft borders and subtle shadows.
- Rounded cards, but not deeply nested cards.
- Dense enough for work, not marketing-page spacing.
- Clear hierarchy: page title, helper line, section label, field/control.

## Right-Side Step Tabs

When the right side has multiple workflow states or subviews, use horizontal step tabs instead of stacking every section at once.

Good pattern:

- `1 上传图片`
- `2 图方案`
- `3 生成预览`

Each tab owns its right-side content. Keep inactive tab content hidden, not squeezed below.

Use this for:

- Upload -> AI plan -> generated preview.
- Form confirmation -> prompt/content review -> final results.
- Task list -> image generation -> export preview.
- Any workflow where users need sequence but not all details at the same time.

Do not use tabs merely as decoration. Tabs should reduce cognitive load and keep the right panel readable.

## Scroll Behavior

For workbench pages:

- The viewport should stay stable.
- The left control panel scrolls independently.
- The right result panel scrolls independently.
- Hide scrollbars with CSS while keeping mouse wheel and trackpad scrolling.
- Keep primary actions visible near the relevant form area; do not require users to hunt through the whole page.

Typical CSS direction:

```css
.hidden-scrollbar {
  scrollbar-width: none;
}

.hidden-scrollbar::-webkit-scrollbar {
  display: none;
}
```

Prefer existing project utility classes or components if they already provide this behavior.

## Required Actions

Most ChinaB2C AI workbench pages should include:

- History: opens a centered modal/dialog, not an inline section.
- Export: downloads generated content, files, or a zip when multiple assets exist.
- Copy: only where text output exists and copy is directly useful.
- Recompute/regenerate: where the user can iterate from current inputs.

History modal rules:

- Button can live in the header/action bar.
- Modal is centered.
- Shows historical records in a scannable list.
- Does not replace the main workbench state until the user selects a record.

Export rules:

- Use a direct download action.
- If there are multiple files/assets, prefer a zip.
- Exported content should match visible result state.

## Input Panel Pattern

Left input column should usually contain:

- Page title and one short value-focused description.
- Model selector when model choice matters.
- Product information fields.
- Upload area for source images/files.
- Structured fields when needed, but do not force unnecessary inputs.
- Primary button at the end of the workflow section.

Keep form text practical. Do not explain the whole app in the UI.

## Result Panel Pattern

Right result column should usually contain:

- Result title and one helper line.
- Top-right action buttons: history, copy, export, recompute as relevant.
- A large empty/result area with a calm placeholder before generation.
- Step tabs when result has phases.
- Preview cards or tables sized for real work, not tiny thumbnails when inspection matters.

When multiple generated images/files exist:

- Provide filters or grouping only if they reduce scanning.
- Show previews in a grid.
- Keep download/export accessible from the top action area.

## Implementation Rules

Before editing:

1. Inspect the existing page/component and nearby UI patterns.
2. Preserve current business behavior unless the user explicitly asks to change it.
3. Map the page into the two-column workbench only where it fits the user goal.
4. Avoid full rewrites when a scoped layout adjustment can preserve current logic.

When editing:

- Prefer existing React components, hooks, icons, and styling conventions.
- Use lucide icons for action buttons when available.
- Keep changes scoped to the target page and shared utilities only when reuse is obvious.
- Do not add new design libraries.
- Do not create landing-page hero sections for internal tools.
- Do not add nested card-in-card layouts unless the inner cards are repeated items.

Validation:

- Run the project’s relevant build/lint command when feasible.
- For significant UI changes, verify desktop and narrower viewport layout.
- Check that text does not overflow buttons/cards.
- Check that each column scrolls independently and hidden scrollbars do not block interaction.

## Decision Heuristic

If the user says a page is crowded, hard to scan, or should be “like the Listing / selling-point tool,” default to:

1. Left: inputs and controls.
2. Right: results and step tabs.
3. Independent hidden scroll areas.
4. Header actions for history/export/copy/recompute.
5. Centered modal for history.
