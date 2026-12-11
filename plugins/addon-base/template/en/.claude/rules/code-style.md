---
paths:
  - "**/*.{py,js,ts,jsx,tsx,gs}"
---

# Code style

- Match the existing code (naming, indentation, file layout). Don't introduce a new style
- Don't keep versioned copies like `app_v2.js`. Git keeps the history
- Don't hard-code settings, URLs, or IDs; use config files or environment variables
- Keep each function to one job. Consider splitting past ~100 lines
- Never swallow errors. User-facing messages state the cause and the next step
