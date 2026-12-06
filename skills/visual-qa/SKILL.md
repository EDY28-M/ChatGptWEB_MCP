---
name: visual-qa
description: Run visual and functional browser verification with the bridged Playwright MCP (open URLs, click flows, read console/network errors, capture and inspect screenshots).
---

# Visual QA with Playwright MCP

1. Use `mcp_search_tools` with `source="playwright"` to find browser navigation, click, snapshot, console, and screenshot tools.
2. Open the running app URL, exercise the target user flow, and check browser console messages and failed network requests via `mcp_call_tool`.
3. Capture screenshots of key states and inspect them with `view_image` if saved locally (or directly from the MCP image block).
4. Report exact visual defects, console errors, and failing requests with reproduction steps.
