# Notice

`openapi.yml` in this folder is Langfuse's description of its public API, copied from
https://github.com/langfuse/langfuse at commit `0e8f55aa941ed37eeb4a82f0b1ab8b4981fda6a5` (committed 23 December 2026),
where it is `web/public/generated/api/openapi.yml`. It was copied on 26 December 2026; it was then still the newest
version there. It is licensed under the MIT License; `LICENSE` is that repository's licence file, unchanged. The file
stands outside the `ee` directories that the licence excepts.

The file was not changed: it is byte-identical to the one at that commit.

## Corrections

The generator reads the description with the corrections of `profile.json`, which follow the server's own code in the
same repository at commit `c2cd4f9fa09437cfc9c0557622ea969b1822da67`.

| Correction | Source |
|---|---|
| `POST /api/public/otel/v1/traces` takes the header `x-langfuse-ingestion-version` | `web/src/pages/api/public/otel/v1/traces/index.ts` |
| `PATCH /api/public/v2/prompts/{name}/versions/{version}` names its first parameter `promptName`, as the calls beside it do | `web/src/pages/api/public/v2/prompts/[promptName]/versions/[promptVersion].ts` |

`x-lists` is no correction: it names the calls that give a page or a list `list`.
