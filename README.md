# langfuse-api

An unofficial interface for the Langfuse API. Not affiliated with Langfuse.

Use this package when a program traces, evaluates and manages its language model application through Langfuse.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/langfuse-api", branch: "main")`
- `.product(name: "Langfuse", package: "langfuse-api")`
- `.product(name: "Langfuse HTTP Client", package: "langfuse-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Langfuse Test Support", package: "langfuse-api")`

## Products

- `Langfuse` (library)
- `Langfuse HTTP Client` (library)
- `Langfuse Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `LangfuseContracts.API.AnnotationQueues`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(queueId:)`: `GET /`

### `LangfuseContracts.API.AnnotationQueues.Assignments`

- `create(queueId:_:)`: `POST /`
- `delete(queueId:_:)`: `DELETE /`

### `LangfuseContracts.API.AnnotationQueues.Items`

- `list(queueId:_:)`: `GET /`
- `create(queueId:_:)`: `POST /`
- `get(queueId:itemId:)`: `GET /`
- `update(queueId:itemId:_:)`: `PATCH /`
- `delete(queueId:itemId:)`: `DELETE /`

### `LangfuseContracts.API.Comments`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(commentId:)`: `GET /`

### `LangfuseContracts.API.DatasetItems`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:)`: `GET /`
- `delete(id:)`: `DELETE /`

### `LangfuseContracts.API.ExperimentItems`

- `list(_:)`: `GET /`

### `LangfuseContracts.API.Experiments`

- `list(_:)`: `GET /`

### `LangfuseContracts.API.Feedback`

- `create(_:)`: `POST /`

### `LangfuseContracts.API.Health`

- `get()`: `GET /`

### `LangfuseContracts.API.Integrations.BlobStorage`

- `list()`: `GET /`
- `upsert(_:)`: `PUT /`
- `get(id:)`: `GET /`
- `delete(id:)`: `DELETE /`

### `LangfuseContracts.API.LlmConnections`

- `list(_:)`: `GET /`
- `upsert(_:)`: `PUT /`
- `delete(id:)`: `DELETE /`

### `LangfuseContracts.API.Media`

- `get(mediaId:)`: `GET /`
- `update(mediaId:_:)`: `PATCH /`
- `create(_:)`: `POST /`

### `LangfuseContracts.API.Models`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(id:)`: `GET /`
- `upsert(id:_:)`: `PUT /`
- `delete(id:)`: `DELETE /`

### `LangfuseContracts.API.Organizations.ApiKeys`

- `list()`: `GET /`

### `LangfuseContracts.API.Organizations.AuditLogExport`

- `get()`: `GET /`
- `upsert(_:)`: `PUT /`
- `delete()`: `DELETE /`

### `LangfuseContracts.API.Organizations.LlmConnections`

- `list(_:)`: `GET /`
- `upsert(_:)`: `PUT /`
- `delete(id:)`: `DELETE /`

### `LangfuseContracts.API.Organizations.Memberships`

- `list(_:)`: `GET /`
- `upsert(_:)`: `PUT /`
- `delete(_:)`: `DELETE /`

### `LangfuseContracts.API.Organizations.Models`

- `list(_:)`: `GET /`
- `upsert(_:)`: `PUT /`
- `get(id:)`: `GET /`
- `delete(id:)`: `DELETE /`

### `LangfuseContracts.API.Organizations.Projects`

- `list()`: `GET /`

### `LangfuseContracts.API.Otel.V1.Traces`

- `create(_:_:)`: `POST /`

### `LangfuseContracts.API.Projects`

- `get()`: `GET /`
- `create(_:)`: `POST /`
- `update(projectId:_:)`: `PUT /`
- `delete(projectId:)`: `DELETE /`

### `LangfuseContracts.API.Projects.ApiKeys`

- `list(projectId:)`: `GET /`
- `create(projectId:_:)`: `POST /`
- `delete(projectId:apiKeyId:)`: `DELETE /`

### `LangfuseContracts.API.Projects.Memberships`

- `list(projectId:)`: `GET /`
- `upsert(projectId:_:)`: `PUT /`
- `delete(projectId:_:)`: `DELETE /`

### `LangfuseContracts.API.Scim.Groups`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(groupId:_:)`: `GET /`
- `replace(groupId:_:_:)`: `PUT /`
- `update(groupId:_:_:)`: `PATCH /`
- `delete(groupId:)`: `DELETE /`

### `LangfuseContracts.API.Scim.ResourceTypes`

- `list()`: `GET /`

### `LangfuseContracts.API.Scim.Schemas`

- `list()`: `GET /`

### `LangfuseContracts.API.Scim.ServiceProviderConfig`

- `get()`: `GET /`

### `LangfuseContracts.API.Scim.Users`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(userId:)`: `GET /`
- `replace(userId:_:)`: `PUT /`
- `update(userId:_:)`: `PATCH /`
- `delete(userId:)`: `DELETE /`

### `LangfuseContracts.API.ScoreConfigs`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(configId:)`: `GET /`
- `update(configId:_:)`: `PATCH /`

### `LangfuseContracts.API.Scores`

- `create(_:)`: `POST /`
- `delete(scoreId:)`: `DELETE /`

### `LangfuseContracts.API.Skills`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(skillName:_:)`: `GET /`
- `update(skillName:_:)`: `PATCH /`

### `LangfuseContracts.API.Skills.Files.Content`

- `get(_:)`: `GET /`

### `LangfuseContracts.API.Skills.Versions`

- `update(skillName:skillVersion:_:)`: `PATCH /`
- `delete(skillName:skillVersion:)`: `DELETE /`

### `LangfuseContracts.API.Traces`

- `delete(traceId:)`
- `delete(_:)`

### `LangfuseContracts.API.Unstable.DashboardWidgets`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(widgetId:)`: `GET /`
- `update(widgetId:_:)`: `PATCH /`
- `delete(widgetId:)`: `DELETE /`

### `LangfuseContracts.API.Unstable.Dashboards`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(dashboardId:)`: `GET /`
- `update(dashboardId:_:)`: `PATCH /`
- `delete(dashboardId:)`: `DELETE /`

### `LangfuseContracts.API.Unstable.Dashboards.Placements`

- `create(dashboardId:_:)`: `POST /`
- `update(dashboardId:placementId:_:)`: `PATCH /`
- `delete(dashboardId:placementId:)`: `DELETE /`

### `LangfuseContracts.API.Unstable.Organizations.BillableUnits`

- `get(_:)`: `GET /`

### `LangfuseContracts.API.Unstable.TopicAssignments`

- `list(_:)`: `GET /`

### `LangfuseContracts.API.Unstable.TopicFacets`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(facetId:)`: `GET /`
- `update(facetId:_:)`: `PATCH /`

### `LangfuseContracts.API.Unstable.TopicMapPreviews`

- `create(_:)`: `POST /`

### `LangfuseContracts.API.Unstable.TopicMaps`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(mapId:_:)`: `GET /`
- `update(mapId:_:)`: `PATCH /`
- `delete(mapId:_:)`: `DELETE /`
- `refresh(mapId:_:)`: `POST /`

### `LangfuseContracts.API.Unstable.TopicSummaries`

- `list(_:)`: `GET /`

### `LangfuseContracts.API.Unstable.Topics`

- `list(_:)`: `GET /`
- `get(topicStableId:_:)`: `GET /`

### `LangfuseContracts.API.V2.Datasets`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(datasetName:)`: `GET /`

### `LangfuseContracts.API.V2.EvaluationRules`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(evaluationRuleId:)`: `GET /`
- `update(evaluationRuleId:_:)`: `PATCH /`
- `delete(evaluationRuleId:)`: `DELETE /`

### `LangfuseContracts.API.V2.Evaluators`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(evaluatorId:)`: `GET /`
- `update(evaluatorId:_:)`: `PATCH /`
- `delete(evaluatorId:)`: `DELETE /`

### `LangfuseContracts.API.V2.Evaluators.Versions`

- `list(evaluatorId:_:)`: `GET /`

### `LangfuseContracts.API.V2.Metrics`

- `get(_:)`: `GET /`

### `LangfuseContracts.API.V2.Observations`

- `list(_:)`: `GET /`

### `LangfuseContracts.API.V2.Prompts`

- `get(promptName:_:)`: `GET /`
- `delete(promptName:_:)`: `DELETE /`
- `list(_:)`: `GET /`
- `create(_:)`: `POST /`

### `LangfuseContracts.API.V2.Prompts.Versions`

- `update(promptName:version:_:)`: `PATCH /`

### `LangfuseContracts.API.V3.Prompts`

- `list(_:)`: `GET /`

### `LangfuseContracts.API.V3.Scores`

- `list(_:)`: `GET /`

## Laws

- `Langfuse.API.Laws.reads(_:)`

## Left out

- The older calls the server still answers and Langfuse's description does not state: among them `POST /api/public/ingestion`, the calls under `/api/public/observations`, `/api/public/sessions`, `/api/public/datasets` and `/api/public/metrics`, and `GET /api/public/traces`. Their successors under `v2` and `v3` are here where the description states one.
- Traces as Protocol Buffers on `POST /api/public/otel/v1/traces`: this package sends JSON.

## Notice

`Tests/Fixtures/openapi.yml` is Langfuse's own description, 144 operations, copied unchanged from [langfuse/langfuse](https://github.com/langfuse/langfuse/blob/0e8f55aa941ed37eeb4a82f0b1ab8b4981fda6a5/web/public/generated/api/openapi.yml). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Langfuse, which neither makes nor endorses it.

The description names the project id as the user name. For a key of a project the server takes the public key, so `Langfuse.client(at:public:secret:over:)` sends that. The server takes one score or a list at `POST /api/public/scores`, where the description states only the list, so the body is a choice of the two. The other corrections are in `Tests/Fixtures/profile.json`. `swift run --traits Generator "Langfuse Generator" generate --description Tests/Fixtures/openapi.yml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
