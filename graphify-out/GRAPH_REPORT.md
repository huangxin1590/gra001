# Graph Report - test001  (2026-05-19)

## Corpus Check
- 11 files · ~6,863 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 69 nodes · 58 edges · 14 communities (12 shown, 2 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- [[_COMMUNITY_Community 0|Community 0]]
- [[_COMMUNITY_Community 1|Community 1]]
- [[_COMMUNITY_Community 2|Community 2]]
- [[_COMMUNITY_Community 3|Community 3]]
- [[_COMMUNITY_Community 4|Community 4]]
- [[_COMMUNITY_Community 5|Community 5]]
- [[_COMMUNITY_Community 6|Community 6]]
- [[_COMMUNITY_Community 7|Community 7]]
- [[_COMMUNITY_Community 8|Community 8]]
- [[_COMMUNITY_Community 9|Community 9]]
- [[_COMMUNITY_Community 10|Community 10]]
- [[_COMMUNITY_Community 11|Community 11]]
- [[_COMMUNITY_Community 12|Community 12]]

## God Nodes (most connected - your core abstractions)
1. `Handling Different Entry Points` - 5 edges
2. `OpenSpec Awareness` - 4 edges
3. `OpenSpec Awareness` - 4 edges
4. `hooks` - 2 edges
5. `What You Might Do` - 2 edges
6. `Check for context` - 2 edges
7. `What You Might Do` - 2 edges
8. `Check for context` - 2 edges
9. `Ending Discovery` - 2 edges
10. `PreToolUse` - 1 edges

## Surprising Connections (you probably didn't know these)
- None detected - all connections are within the same source files.

## Communities (14 total, 2 thin omitted)

### Community 0 - "Community 0"
Cohesion: 0.25
Nodes (7): code:block1 (┌─────────────────────────────────────────┐), code:block7 (## What We Figured Out), Ending Discovery, Guardrails, The Stance, What You Don't Have To Do, What You Might Do

### Community 1 - "Community 1"
Cohesion: 0.29
Nodes (6): code:bash (mkdir -p openspec/changes/archive), code:bash (mv openspec/changes/<name> openspec/changes/archive/YYYY-MM-), code:block3 (## Archive Complete), code:block4 (## Archive Complete), code:block5 (## Archive Complete (with warnings)), code:block6 (## Archive Failed)

### Community 2 - "Community 2"
Cohesion: 0.29
Nodes (6): code:block1 (┌─────────────────────────────────────────┐), Ending Discovery, Guardrails, The Stance, What You Don't Have To Do, What You Might Do

### Community 3 - "Community 3"
Cohesion: 0.33
Nodes (5): code:bash (openspec status --change "<name>" --json), code:bash (openspec instructions apply --change "<name>" --json), code:block3 (## Implementing: <change-name> (schema: <schema-name>)), code:block4 (## Implementation Complete), code:block5 (## Implementation Paused)

### Community 4 - "Community 4"
Cohesion: 0.33
Nodes (5): code:bash (openspec status --change "<name>" --json), code:bash (openspec instructions apply --change "<name>" --json), code:block3 (## Implementing: <change-name> (schema: <schema-name>)), code:block4 (## Implementation Complete), code:block5 (## Implementation Paused)

### Community 5 - "Community 5"
Cohesion: 0.40
Nodes (4): code:bash (openspec new change "<name>"), code:bash (openspec status --change "<name>" --json), code:bash (openspec instructions <artifact-id> --change "<name>" --json), code:bash (openspec status --change "<name>")

### Community 6 - "Community 6"
Cohesion: 0.40
Nodes (4): code:bash (openspec new change "<name>"), code:bash (openspec status --change "<name>" --json), code:bash (openspec instructions <artifact-id> --change "<name>" --json), code:bash (openspec status --change "<name>")

### Community 7 - "Community 7"
Cohesion: 0.40
Nodes (5): code:block3 (User: I'm thinking about adding real-time collaboration), code:block4 (User: The auth system is a mess), code:block5 (User: /opsx:explore add-auth-system), code:block6 (User: Should we use Postgres or SQLite?), Handling Different Entry Points

### Community 8 - "Community 8"
Cohesion: 0.40
Nodes (5): Check for context, code:bash (openspec list --json), OpenSpec Awareness, When a change exists, When no change exists

### Community 9 - "Community 9"
Cohesion: 0.40
Nodes (5): Check for context, code:bash (openspec list --json), OpenSpec Awareness, When a change exists, When no change exists

### Community 10 - "Community 10"
Cohesion: 0.50
Nodes (3): code:bash (mkdir -p openspec/changes/archive), code:bash (mv openspec/changes/<name> openspec/changes/archive/YYYY-MM-), code:block3 (## Archive Complete)

## Knowledge Gaps
- **49 isolated node(s):** `PreToolUse`, `graphify`, `code:bash (openspec status --change "<name>" --json)`, `code:bash (openspec instructions apply --change "<name>" --json)`, `code:block3 (## Implementing: <change-name> (schema: <schema-name>))` (+44 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Handling Different Entry Points` connect `Community 7` to `Community 0`?**
  _High betweenness centrality (0.025) - this node is a cross-community bridge._
- **Why does `OpenSpec Awareness` connect `Community 8` to `Community 0`?**
  _High betweenness centrality (0.025) - this node is a cross-community bridge._
- **Why does `OpenSpec Awareness` connect `Community 9` to `Community 2`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **What connects `PreToolUse`, `graphify`, `code:bash (openspec status --change "<name>" --json)` to the rest of the system?**
  _49 weakly-connected nodes found - possible documentation gaps or missing edges._