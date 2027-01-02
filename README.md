# langfuse-api

An unofficial interface for the Langfuse API. Not affiliated with or endorsed by Langfuse.

Use this package when a program traces, evaluates and manages its language model application through Langfuse.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/langfuse-api", branch: "main")`
- `.product(name: "Langfuse", package: "langfuse-api")`
- `.product(name: "Langfuse HTTP Client", package: "langfuse-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Langfuse Test Support", package: "langfuse-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

The description names the project id as the user name. For a key of a project the server takes the public key, so `Langfuse.client(at:public:secret:over:)` sends that. The server takes one score or a list at `POST /api/public/scores`, where the description states only the list, so the body is a choice of the two. The other corrections are in `Tests/Fixtures/profile.json`. `swift run --traits Generator "Langfuse Generator" generate --description Tests/Fixtures/openapi.yml` writes the code again, and `coverage` in the place of `generate` lists what is missing.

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

## Interface

### Langfuse

- `Langfuse.API` (typealias)
- `Langfuse.Key` (enum)
- `Langfuse.Key.Public` (struct)
- `Langfuse.Key.Secret` (struct)
- `Langfuse.Path` (struct)
- `Langfuse.Path.AnnotationQueue` (struct)
- `Langfuse.Path.AnnotationQueue.Assignments` (struct)
- `Langfuse.Path.AnnotationQueue.Item` (struct)
- `Langfuse.Path.AnnotationQueue.Items` (struct)
- `Langfuse.Path.AnnotationQueues` (struct)
- `Langfuse.Path.Comment` (struct)
- `Langfuse.Path.Comments` (struct)
- `Langfuse.Path.DatasetItems` (struct)
- `Langfuse.Path.DatasetItems.Item` (struct)
- `Langfuse.Path.ExperimentItems` (struct)
- `Langfuse.Path.Experiments` (struct)
- `Langfuse.Path.Feedback` (struct)
- `Langfuse.Path.Health` (struct)
- `Langfuse.Path.Integrations` (struct)
- `Langfuse.Path.Integrations.BlobStorage` (struct)
- `Langfuse.Path.Integrations.BlobStorage.Item` (struct)
- `Langfuse.Path.LlmConnections` (struct)
- `Langfuse.Path.LlmConnections.Item` (struct)
- `Langfuse.Path.Media` (struct)
- `Langfuse.Path.MediaStep` (struct)
- `Langfuse.Path.Models` (struct)
- `Langfuse.Path.Models.Item` (struct)
- `Langfuse.Path.Organizations` (struct)
- `Langfuse.Path.Organizations.ApiKeys` (struct)
- `Langfuse.Path.Organizations.AuditLogExport` (struct)
- `Langfuse.Path.Organizations.LlmConnections` (struct)
- `Langfuse.Path.Organizations.LlmConnections.Item` (struct)
- `Langfuse.Path.Organizations.Memberships` (struct)
- `Langfuse.Path.Organizations.Models` (struct)
- `Langfuse.Path.Organizations.Models.Item` (struct)
- `Langfuse.Path.Organizations.Projects` (struct)
- `Langfuse.Path.Otel` (struct)
- `Langfuse.Path.Otel.V1` (struct)
- `Langfuse.Path.Otel.V1.Traces` (struct)
- `Langfuse.Path.Project` (struct)
- `Langfuse.Path.Project.ApiKey` (struct)
- `Langfuse.Path.Project.ApiKeys` (struct)
- `Langfuse.Path.Project.Memberships` (struct)
- `Langfuse.Path.Projects` (struct)
- `Langfuse.Path.Scim` (struct)
- `Langfuse.Path.Scim.Group` (struct)
- `Langfuse.Path.Scim.Groups` (struct)
- `Langfuse.Path.Scim.ResourceTypes` (struct)
- `Langfuse.Path.Scim.Schemas` (struct)
- `Langfuse.Path.Scim.ServiceProviderConfig` (struct)
- `Langfuse.Path.Scim.User` (struct)
- `Langfuse.Path.Scim.Users` (struct)
- `Langfuse.Path.Score` (struct)
- `Langfuse.Path.ScoreConfig` (struct)
- `Langfuse.Path.ScoreConfigs` (struct)
- `Langfuse.Path.Scores` (struct)
- `Langfuse.Path.Skill` (struct)
- `Langfuse.Path.Skill.Version` (struct)
- `Langfuse.Path.Skill.Versions` (struct)
- `Langfuse.Path.Skills` (struct)
- `Langfuse.Path.Skills.Files` (struct)
- `Langfuse.Path.Skills.Files.Content` (struct)
- `Langfuse.Path.Trace` (struct)
- `Langfuse.Path.Traces` (struct)
- `Langfuse.Path.Unstable` (struct)
- `Langfuse.Path.Unstable.Dashboard` (struct)
- `Langfuse.Path.Unstable.Dashboard.Placement` (struct)
- `Langfuse.Path.Unstable.Dashboard.Placements` (struct)
- `Langfuse.Path.Unstable.DashboardWidget` (struct)
- `Langfuse.Path.Unstable.DashboardWidgets` (struct)
- `Langfuse.Path.Unstable.Dashboards` (struct)
- `Langfuse.Path.Unstable.Organizations` (struct)
- `Langfuse.Path.Unstable.Organizations.BillableUnits` (struct)
- `Langfuse.Path.Unstable.Topic` (struct)
- `Langfuse.Path.Unstable.TopicAssignments` (struct)
- `Langfuse.Path.Unstable.TopicFacet` (struct)
- `Langfuse.Path.Unstable.TopicFacets` (struct)
- `Langfuse.Path.Unstable.TopicMap` (struct)
- `Langfuse.Path.Unstable.TopicMapPreviews` (struct)
- `Langfuse.Path.Unstable.TopicMaps` (struct)
- `Langfuse.Path.Unstable.TopicSummaries` (struct)
- `Langfuse.Path.Unstable.Topics` (struct)
- `Langfuse.Path.V2` (struct)
- `Langfuse.Path.V2.Dataset` (struct)
- `Langfuse.Path.V2.Datasets` (struct)
- `Langfuse.Path.V2.EvaluationRule` (struct)
- `Langfuse.Path.V2.EvaluationRules` (struct)
- `Langfuse.Path.V2.Evaluator` (struct)
- `Langfuse.Path.V2.Evaluator.Versions` (struct)
- `Langfuse.Path.V2.Evaluators` (struct)
- `Langfuse.Path.V2.Metrics` (struct)
- `Langfuse.Path.V2.Observations` (struct)
- `Langfuse.Path.V2.Prompt` (struct)
- `Langfuse.Path.V2.Prompt.Version` (struct)
- `Langfuse.Path.V2.Prompt.Versions` (struct)
- `Langfuse.Path.V2.Prompts` (struct)
- `Langfuse.Path.V3` (struct)
- `Langfuse.Path.V3.Prompts` (struct)
- `Langfuse.Path.V3.Scores` (struct)
- `Langfuse.Region` (enum)
- `LangfuseContracts` (enum)
- `LangfuseContracts.API` (struct)
- `LangfuseContracts.API.AnnotationQueues` (struct)
- `LangfuseContracts.API.AnnotationQueues.Assignments` (struct)
- `LangfuseContracts.API.AnnotationQueues.Assignments.Interface` (protocol)
- `LangfuseContracts.API.AnnotationQueues.Assignments.Request` (enum)
- `LangfuseContracts.API.AnnotationQueues.Assignments.Request.Create` (struct)
- `LangfuseContracts.API.AnnotationQueues.Assignments.Request.Delete` (struct)
- `LangfuseContracts.API.AnnotationQueues.Interface` (protocol)
- `LangfuseContracts.API.AnnotationQueues.Items` (struct)
- `LangfuseContracts.API.AnnotationQueues.Items.Interface` (protocol)
- `LangfuseContracts.API.AnnotationQueues.Items.Request` (enum)
- `LangfuseContracts.API.AnnotationQueues.Items.Request.Create` (struct)
- `LangfuseContracts.API.AnnotationQueues.Items.Request.Create.ObjectType` (enum)
- `LangfuseContracts.API.AnnotationQueues.Items.Request.Create.Status` (enum)
- `LangfuseContracts.API.AnnotationQueues.Items.Request.ListQuery` (struct)
- `LangfuseContracts.API.AnnotationQueues.Items.Request.ListQuery.Status` (enum)
- `LangfuseContracts.API.AnnotationQueues.Items.Request.Update` (struct)
- `LangfuseContracts.API.AnnotationQueues.Items.Request.Update.Status` (enum)
- `LangfuseContracts.API.AnnotationQueues.Request` (enum)
- `LangfuseContracts.API.AnnotationQueues.Request.Create` (struct)
- `LangfuseContracts.API.AnnotationQueues.Request.ListQuery` (struct)
- `LangfuseContracts.API.Comments` (struct)
- `LangfuseContracts.API.Comments.Interface` (protocol)
- `LangfuseContracts.API.Comments.Request` (enum)
- `LangfuseContracts.API.Comments.Request.Create` (struct)
- `LangfuseContracts.API.Comments.Request.ListQuery` (struct)
- `LangfuseContracts.API.DatasetItems` (struct)
- `LangfuseContracts.API.DatasetItems.Interface` (protocol)
- `LangfuseContracts.API.DatasetItems.Request` (enum)
- `LangfuseContracts.API.DatasetItems.Request.Create` (struct)
- `LangfuseContracts.API.DatasetItems.Request.Create.Status` (enum)
- `LangfuseContracts.API.DatasetItems.Request.ListQuery` (struct)
- `LangfuseContracts.API.ExperimentItems` (struct)
- `LangfuseContracts.API.ExperimentItems.Interface` (protocol)
- `LangfuseContracts.API.ExperimentItems.Request` (enum)
- `LangfuseContracts.API.ExperimentItems.Request.ListQuery` (struct)
- `LangfuseContracts.API.Experiments` (struct)
- `LangfuseContracts.API.Experiments.Interface` (protocol)
- `LangfuseContracts.API.Experiments.Request` (enum)
- `LangfuseContracts.API.Experiments.Request.ListQuery` (struct)
- `LangfuseContracts.API.Feedback` (struct)
- `LangfuseContracts.API.Feedback.Interface` (protocol)
- `LangfuseContracts.API.Feedback.Request` (enum)
- `LangfuseContracts.API.Feedback.Request.Create` (struct)
- `LangfuseContracts.API.Feedback.Request.Create.TargetType` (enum)
- `LangfuseContracts.API.Health` (struct)
- `LangfuseContracts.API.Health.Interface` (protocol)
- `LangfuseContracts.API.Integrations` (struct)
- `LangfuseContracts.API.Integrations.BlobStorage` (struct)
- `LangfuseContracts.API.Integrations.BlobStorage.Interface` (protocol)
- `LangfuseContracts.API.Integrations.BlobStorage.Request` (enum)
- `LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert` (struct)
- `LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.AuthType` (enum)
- `LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportFieldGroups` (enum)
- `LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportFrequency` (enum)
- `LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportMode` (enum)
- `LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.ExportSource` (enum)
- `LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.FileType` (enum)
- `LangfuseContracts.API.Integrations.BlobStorage.Request.Upsert.TypeValue` (enum)
- `LangfuseContracts.API.Integrations.Interface` (protocol)
- `LangfuseContracts.API.Interface` (protocol)
- `LangfuseContracts.API.LlmConnections` (struct)
- `LangfuseContracts.API.LlmConnections.Interface` (protocol)
- `LangfuseContracts.API.LlmConnections.Request` (enum)
- `LangfuseContracts.API.LlmConnections.Request.ListQuery` (struct)
- `LangfuseContracts.API.LlmConnections.Request.Upsert` (struct)
- `LangfuseContracts.API.LlmConnections.Request.Upsert.Adapter` (enum)
- `LangfuseContracts.API.Media` (struct)
- `LangfuseContracts.API.Media.Interface` (protocol)
- `LangfuseContracts.API.Media.Request` (enum)
- `LangfuseContracts.API.Media.Request.Create` (struct)
- `LangfuseContracts.API.Media.Request.Create.ContentType` (enum)
- `LangfuseContracts.API.Media.Request.Update` (struct)
- `LangfuseContracts.API.Models` (struct)
- `LangfuseContracts.API.Models.Interface` (protocol)
- `LangfuseContracts.API.Models.Request` (enum)
- `LangfuseContracts.API.Models.Request.Create` (struct)
- `LangfuseContracts.API.Models.Request.Create.TokenizerId` (enum)
- `LangfuseContracts.API.Models.Request.Create.Unit` (enum)
- `LangfuseContracts.API.Models.Request.ListQuery` (struct)
- `LangfuseContracts.API.Models.Request.ListQuery.Scope` (enum)
- `LangfuseContracts.API.Models.Request.Upsert` (struct)
- `LangfuseContracts.API.Models.Request.Upsert.TokenizerId` (enum)
- `LangfuseContracts.API.Models.Request.Upsert.Unit` (enum)
- `LangfuseContracts.API.Organizations` (struct)
- `LangfuseContracts.API.Organizations.ApiKeys` (struct)
- `LangfuseContracts.API.Organizations.ApiKeys.Interface` (protocol)
- `LangfuseContracts.API.Organizations.AuditLogExport` (struct)
- `LangfuseContracts.API.Organizations.AuditLogExport.Interface` (protocol)
- `LangfuseContracts.API.Organizations.AuditLogExport.Request` (enum)
- `LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert` (struct)
- `LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.AuthType` (enum)
- `LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.ExportFieldGroups` (enum)
- `LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.ExportFrequency` (enum)
- `LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.ExportMode` (enum)
- `LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.FileType` (enum)
- `LangfuseContracts.API.Organizations.AuditLogExport.Request.Upsert.TypeValue` (enum)
- `LangfuseContracts.API.Organizations.Interface` (protocol)
- `LangfuseContracts.API.Organizations.LlmConnections` (struct)
- `LangfuseContracts.API.Organizations.LlmConnections.Interface` (protocol)
- `LangfuseContracts.API.Organizations.LlmConnections.Request` (enum)
- `LangfuseContracts.API.Organizations.LlmConnections.Request.ListQuery` (struct)
- `LangfuseContracts.API.Organizations.LlmConnections.Request.Upsert` (struct)
- `LangfuseContracts.API.Organizations.LlmConnections.Request.Upsert.Adapter` (enum)
- `LangfuseContracts.API.Organizations.Memberships` (struct)
- `LangfuseContracts.API.Organizations.Memberships.Interface` (protocol)
- `LangfuseContracts.API.Organizations.Memberships.Request` (enum)
- `LangfuseContracts.API.Organizations.Memberships.Request.Delete` (struct)
- `LangfuseContracts.API.Organizations.Memberships.Request.ListQuery` (struct)
- `LangfuseContracts.API.Organizations.Memberships.Request.Upsert` (struct)
- `LangfuseContracts.API.Organizations.Memberships.Request.Upsert.Role` (enum)
- `LangfuseContracts.API.Organizations.Models` (struct)
- `LangfuseContracts.API.Organizations.Models.Interface` (protocol)
- `LangfuseContracts.API.Organizations.Models.Request` (enum)
- `LangfuseContracts.API.Organizations.Models.Request.ListQuery` (struct)
- `LangfuseContracts.API.Organizations.Models.Request.ListQuery.Scope` (enum)
- `LangfuseContracts.API.Organizations.Models.Request.Upsert` (struct)
- `LangfuseContracts.API.Organizations.Projects` (struct)
- `LangfuseContracts.API.Organizations.Projects.Interface` (protocol)
- `LangfuseContracts.API.Otel` (struct)
- `LangfuseContracts.API.Otel.Interface` (protocol)
- `LangfuseContracts.API.Otel.V1` (struct)
- `LangfuseContracts.API.Otel.V1.Interface` (protocol)
- `LangfuseContracts.API.Otel.V1.Traces` (struct)
- `LangfuseContracts.API.Otel.V1.Traces.Interface` (protocol)
- `LangfuseContracts.API.Otel.V1.Traces.Request` (enum)
- `LangfuseContracts.API.Otel.V1.Traces.Request.Create` (struct)
- `LangfuseContracts.API.Otel.V1.Traces.Request.CreateHeaders` (struct)
- `LangfuseContracts.API.Otel.V1.Traces.Request.CreateHeaders.Values` (struct)
- `LangfuseContracts.API.Projects` (struct)
- `LangfuseContracts.API.Projects.ApiKeys` (struct)
- `LangfuseContracts.API.Projects.ApiKeys.Interface` (protocol)
- `LangfuseContracts.API.Projects.ApiKeys.Request` (enum)
- `LangfuseContracts.API.Projects.ApiKeys.Request.Create` (struct)
- `LangfuseContracts.API.Projects.Interface` (protocol)
- `LangfuseContracts.API.Projects.Memberships` (struct)
- `LangfuseContracts.API.Projects.Memberships.Interface` (protocol)
- `LangfuseContracts.API.Projects.Memberships.Request` (enum)
- `LangfuseContracts.API.Projects.Memberships.Request.Delete` (struct)
- `LangfuseContracts.API.Projects.Memberships.Request.Upsert` (struct)
- `LangfuseContracts.API.Projects.Memberships.Request.Upsert.Role` (enum)
- `LangfuseContracts.API.Projects.Request` (enum)
- `LangfuseContracts.API.Projects.Request.Create` (struct)
- `LangfuseContracts.API.Projects.Request.Update` (struct)
- `LangfuseContracts.API.Scim` (struct)
- `LangfuseContracts.API.Scim.Groups` (struct)
- `LangfuseContracts.API.Scim.Groups.Interface` (protocol)
- `LangfuseContracts.API.Scim.Groups.Request` (enum)
- `LangfuseContracts.API.Scim.Groups.Request.Create` (struct)
- `LangfuseContracts.API.Scim.Groups.Request.GetQuery` (struct)
- `LangfuseContracts.API.Scim.Groups.Request.ListQuery` (struct)
- `LangfuseContracts.API.Scim.Groups.Request.Replace` (struct)
- `LangfuseContracts.API.Scim.Groups.Request.ReplaceQuery` (struct)
- `LangfuseContracts.API.Scim.Groups.Request.Update` (struct)
- `LangfuseContracts.API.Scim.Groups.Request.UpdateQuery` (struct)
- `LangfuseContracts.API.Scim.Interface` (protocol)
- `LangfuseContracts.API.Scim.ResourceTypes` (struct)
- `LangfuseContracts.API.Scim.ResourceTypes.Interface` (protocol)
- `LangfuseContracts.API.Scim.Schemas` (struct)
- `LangfuseContracts.API.Scim.Schemas.Interface` (protocol)
- `LangfuseContracts.API.Scim.ServiceProviderConfig` (struct)
- `LangfuseContracts.API.Scim.ServiceProviderConfig.Interface` (protocol)
- `LangfuseContracts.API.Scim.Users` (struct)
- `LangfuseContracts.API.Scim.Users.Interface` (protocol)
- `LangfuseContracts.API.Scim.Users.Request` (enum)
- `LangfuseContracts.API.Scim.Users.Request.Create` (struct)
- `LangfuseContracts.API.Scim.Users.Request.ListQuery` (struct)
- `LangfuseContracts.API.Scim.Users.Request.Replace` (struct)
- `LangfuseContracts.API.Scim.Users.Request.Update` (struct)
- `LangfuseContracts.API.ScoreConfigs` (struct)
- `LangfuseContracts.API.ScoreConfigs.Interface` (protocol)
- `LangfuseContracts.API.ScoreConfigs.Request` (enum)
- `LangfuseContracts.API.ScoreConfigs.Request.Create` (struct)
- `LangfuseContracts.API.ScoreConfigs.Request.Create.DataType` (enum)
- `LangfuseContracts.API.ScoreConfigs.Request.ListQuery` (struct)
- `LangfuseContracts.API.ScoreConfigs.Request.Update` (struct)
- `LangfuseContracts.API.Scores` (struct)
- `LangfuseContracts.API.Scores.Interface` (protocol)
- `LangfuseContracts.API.Skills` (struct)
- `LangfuseContracts.API.Skills.Files` (struct)
- `LangfuseContracts.API.Skills.Files.Content` (struct)
- `LangfuseContracts.API.Skills.Files.Content.Interface` (protocol)
- `LangfuseContracts.API.Skills.Files.Content.Request` (enum)
- `LangfuseContracts.API.Skills.Files.Content.Request.GetQuery` (struct)
- `LangfuseContracts.API.Skills.Files.Interface` (protocol)
- `LangfuseContracts.API.Skills.Interface` (protocol)
- `LangfuseContracts.API.Skills.Request` (enum)
- `LangfuseContracts.API.Skills.Request.Create` (struct)
- `LangfuseContracts.API.Skills.Request.GetQuery` (struct)
- `LangfuseContracts.API.Skills.Request.ListQuery` (struct)
- `LangfuseContracts.API.Skills.Request.Update` (struct)
- `LangfuseContracts.API.Skills.Versions` (struct)
- `LangfuseContracts.API.Skills.Versions.Interface` (protocol)
- `LangfuseContracts.API.Skills.Versions.Request` (enum)
- `LangfuseContracts.API.Skills.Versions.Request.Update` (struct)
- `LangfuseContracts.API.Traces` (struct)
- `LangfuseContracts.API.Traces.Interface` (protocol)
- `LangfuseContracts.API.Traces.Request` (enum)
- `LangfuseContracts.API.Traces.Request.DeleteRequest` (struct)
- `LangfuseContracts.API.Unstable` (struct)
- `LangfuseContracts.API.Unstable.DashboardWidgets` (struct)
- `LangfuseContracts.API.Unstable.DashboardWidgets.Interface` (protocol)
- `LangfuseContracts.API.Unstable.DashboardWidgets.Request` (enum)
- `LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create` (struct)
- `LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create.ChartType` (enum)
- `LangfuseContracts.API.Unstable.DashboardWidgets.Request.Create.View` (enum)
- `LangfuseContracts.API.Unstable.DashboardWidgets.Request.ListQuery` (struct)
- `LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update` (struct)
- `LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update.ChartType` (enum)
- `LangfuseContracts.API.Unstable.DashboardWidgets.Request.Update.View` (enum)
- `LangfuseContracts.API.Unstable.Dashboards` (struct)
- `LangfuseContracts.API.Unstable.Dashboards.Interface` (protocol)
- `LangfuseContracts.API.Unstable.Dashboards.Placements` (struct)
- `LangfuseContracts.API.Unstable.Dashboards.Placements.Interface` (protocol)
- `LangfuseContracts.API.Unstable.Dashboards.Placements.Request` (enum)
- `LangfuseContracts.API.Unstable.Dashboards.Placements.Request.Update` (struct)
- `LangfuseContracts.API.Unstable.Dashboards.Request` (enum)
- `LangfuseContracts.API.Unstable.Dashboards.Request.Create` (struct)
- `LangfuseContracts.API.Unstable.Dashboards.Request.ListQuery` (struct)
- `LangfuseContracts.API.Unstable.Dashboards.Request.Update` (struct)
- `LangfuseContracts.API.Unstable.Interface` (protocol)
- `LangfuseContracts.API.Unstable.Organizations` (struct)
- `LangfuseContracts.API.Unstable.Organizations.BillableUnits` (struct)
- `LangfuseContracts.API.Unstable.Organizations.BillableUnits.Interface` (protocol)
- `LangfuseContracts.API.Unstable.Organizations.BillableUnits.Request` (enum)
- `LangfuseContracts.API.Unstable.Organizations.BillableUnits.Request.GetQuery` (struct)
- `LangfuseContracts.API.Unstable.Organizations.BillableUnits.Request.GetQuery.Granularity` (enum)
- `LangfuseContracts.API.Unstable.Organizations.Interface` (protocol)
- `LangfuseContracts.API.Unstable.TopicAssignments` (struct)
- `LangfuseContracts.API.Unstable.TopicAssignments.Interface` (protocol)
- `LangfuseContracts.API.Unstable.TopicAssignments.Request` (enum)
- `LangfuseContracts.API.Unstable.TopicAssignments.Request.ListQuery` (struct)
- `LangfuseContracts.API.Unstable.TopicAssignments.Request.ListQuery.MapKind` (enum)
- `LangfuseContracts.API.Unstable.TopicAssignments.Request.ListQuery.OrderBy` (enum)
- `LangfuseContracts.API.Unstable.TopicFacets` (struct)
- `LangfuseContracts.API.Unstable.TopicFacets.Interface` (protocol)
- `LangfuseContracts.API.Unstable.TopicFacets.Request` (enum)
- `LangfuseContracts.API.Unstable.TopicFacets.Request.Create` (struct)
- `LangfuseContracts.API.Unstable.TopicFacets.Request.ListQuery` (struct)
- `LangfuseContracts.API.Unstable.TopicFacets.Request.Update` (struct)
- `LangfuseContracts.API.Unstable.TopicMapPreviews` (struct)
- `LangfuseContracts.API.Unstable.TopicMapPreviews.Interface` (protocol)
- `LangfuseContracts.API.Unstable.TopicMapPreviews.Request` (enum)
- `LangfuseContracts.API.Unstable.TopicMapPreviews.Request.Create` (struct)
- `LangfuseContracts.API.Unstable.TopicMaps` (struct)
- `LangfuseContracts.API.Unstable.TopicMaps.Interface` (protocol)
- `LangfuseContracts.API.Unstable.TopicMaps.Request` (enum)
- `LangfuseContracts.API.Unstable.TopicMaps.Request.Delete` (struct)
- `LangfuseContracts.API.Unstable.TopicMaps.Request.GetQuery` (struct)
- `LangfuseContracts.API.Unstable.TopicMaps.Request.ListQuery` (struct)
- `LangfuseContracts.API.Unstable.TopicMaps.Request.ListQuery.Kind` (enum)
- `LangfuseContracts.API.Unstable.TopicMaps.Request.Refresh` (struct)
- `LangfuseContracts.API.Unstable.TopicMaps.Request.Update` (struct)
- `LangfuseContracts.API.Unstable.TopicSummaries` (struct)
- `LangfuseContracts.API.Unstable.TopicSummaries.Interface` (protocol)
- `LangfuseContracts.API.Unstable.TopicSummaries.Request` (enum)
- `LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery` (struct)
- `LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery.MapKind` (enum)
- `LangfuseContracts.API.Unstable.TopicSummaries.Request.ListQuery.OrderBy` (enum)
- `LangfuseContracts.API.Unstable.Topics` (struct)
- `LangfuseContracts.API.Unstable.Topics.Interface` (protocol)
- `LangfuseContracts.API.Unstable.Topics.Request` (enum)
- `LangfuseContracts.API.Unstable.Topics.Request.GetQuery` (struct)
- `LangfuseContracts.API.Unstable.Topics.Request.GetQuery.MapKind` (enum)
- `LangfuseContracts.API.Unstable.Topics.Request.ListQuery` (struct)
- `LangfuseContracts.API.Unstable.Topics.Request.ListQuery.MapKind` (enum)
- `LangfuseContracts.API.Unstable.Topics.Request.ListQuery.OrderBy` (enum)
- `LangfuseContracts.API.V2` (struct)
- `LangfuseContracts.API.V2.Datasets` (struct)
- `LangfuseContracts.API.V2.Datasets.Interface` (protocol)
- `LangfuseContracts.API.V2.Datasets.Request` (enum)
- `LangfuseContracts.API.V2.Datasets.Request.Create` (struct)
- `LangfuseContracts.API.V2.Datasets.Request.ListQuery` (struct)
- `LangfuseContracts.API.V2.EvaluationRules` (struct)
- `LangfuseContracts.API.V2.EvaluationRules.Interface` (protocol)
- `LangfuseContracts.API.V2.EvaluationRules.Request` (enum)
- `LangfuseContracts.API.V2.EvaluationRules.Request.Create` (struct)
- `LangfuseContracts.API.V2.EvaluationRules.Request.Create.Target` (enum)
- `LangfuseContracts.API.V2.EvaluationRules.Request.ListQuery` (struct)
- `LangfuseContracts.API.V2.EvaluationRules.Request.Update` (struct)
- `LangfuseContracts.API.V2.Evaluators` (struct)
- `LangfuseContracts.API.V2.Evaluators.Interface` (protocol)
- `LangfuseContracts.API.V2.Evaluators.Request` (enum)
- `LangfuseContracts.API.V2.Evaluators.Request.ListQuery` (struct)
- `LangfuseContracts.API.V2.Evaluators.Versions` (struct)
- `LangfuseContracts.API.V2.Evaluators.Versions.Interface` (protocol)
- `LangfuseContracts.API.V2.Evaluators.Versions.Request` (enum)
- `LangfuseContracts.API.V2.Evaluators.Versions.Request.ListQuery` (struct)
- `LangfuseContracts.API.V2.Interface` (protocol)
- `LangfuseContracts.API.V2.Metrics` (struct)
- `LangfuseContracts.API.V2.Metrics.Interface` (protocol)
- `LangfuseContracts.API.V2.Metrics.Request` (enum)
- `LangfuseContracts.API.V2.Metrics.Request.GetQuery` (struct)
- `LangfuseContracts.API.V2.Observations` (struct)
- `LangfuseContracts.API.V2.Observations.Interface` (protocol)
- `LangfuseContracts.API.V2.Observations.Request` (enum)
- `LangfuseContracts.API.V2.Observations.Request.ListQuery` (struct)
- `LangfuseContracts.API.V2.Observations.Request.ListQuery.Level` (enum)
- `LangfuseContracts.API.V2.Prompts` (struct)
- `LangfuseContracts.API.V2.Prompts.Interface` (protocol)
- `LangfuseContracts.API.V2.Prompts.Request` (enum)
- `LangfuseContracts.API.V2.Prompts.Request.DeleteQuery` (struct)
- `LangfuseContracts.API.V2.Prompts.Request.GetQuery` (struct)
- `LangfuseContracts.API.V2.Prompts.Request.ListQuery` (struct)
- `LangfuseContracts.API.V2.Prompts.Versions` (struct)
- `LangfuseContracts.API.V2.Prompts.Versions.Interface` (protocol)
- `LangfuseContracts.API.V2.Prompts.Versions.Request` (enum)
- `LangfuseContracts.API.V2.Prompts.Versions.Request.Update` (struct)
- `LangfuseContracts.API.V3` (struct)
- `LangfuseContracts.API.V3.Interface` (protocol)
- `LangfuseContracts.API.V3.Prompts` (struct)
- `LangfuseContracts.API.V3.Prompts.Interface` (protocol)
- `LangfuseContracts.API.V3.Prompts.Request` (enum)
- `LangfuseContracts.API.V3.Prompts.Request.ListQuery` (struct)
- `LangfuseContracts.API.V3.Scores` (struct)
- `LangfuseContracts.API.V3.Scores.Interface` (protocol)
- `LangfuseContracts.API.V3.Scores.Request` (enum)
- `LangfuseContracts.API.V3.Scores.Request.ListQuery` (struct)

### Langfuse_Test_Support

- `LangfuseContracts.API.Laws` (enum)

### Langfuse_Types

- `442` (generated declarations)

## Operations

### `LangfuseContracts.API.AnnotationQueues`

- `list(_:)`: `GET /api/public/annotation-queues`
- `create(_:)`: `POST /api/public/annotation-queues`
- `get(queueId:)`: `GET /api/public/annotation-queues/{queueId}`

### `LangfuseContracts.API.AnnotationQueues.Assignments`

- `create(queueId:_:)`: `POST /api/public/annotation-queues/{queueId}/assignments`
- `delete(queueId:_:)`: `DELETE /api/public/annotation-queues/{queueId}/assignments`

### `LangfuseContracts.API.AnnotationQueues.Items`

- `list(queueId:_:)`: `GET /api/public/annotation-queues/{queueId}/items`
- `create(queueId:_:)`: `POST /api/public/annotation-queues/{queueId}/items`
- `get(queueId:itemId:)`: `GET /api/public/annotation-queues/{queueId}/items/{itemId}`
- `update(queueId:itemId:_:)`: `PATCH /api/public/annotation-queues/{queueId}/items/{itemId}`
- `delete(queueId:itemId:)`: `DELETE /api/public/annotation-queues/{queueId}/items/{itemId}`

### `LangfuseContracts.API.Comments`

- `list(_:)`: `GET /api/public/comments`
- `create(_:)`: `POST /api/public/comments`
- `get(commentId:)`: `GET /api/public/comments/{commentId}`

### `LangfuseContracts.API.DatasetItems`

- `list(_:)`: `GET /api/public/dataset-items`
- `create(_:)`: `POST /api/public/dataset-items`
- `get(id:)`: `GET /api/public/dataset-items/{id}`
- `delete(id:)`: `DELETE /api/public/dataset-items/{id}`

### `LangfuseContracts.API.ExperimentItems`

- `list(_:)`: `GET /api/public/experiment-items`

### `LangfuseContracts.API.Experiments`

- `list(_:)`: `GET /api/public/experiments`

### `LangfuseContracts.API.Feedback`

- `create(_:)`: `POST /api/public/feedback`

### `LangfuseContracts.API.Health`

- `get()`: `GET /api/public/health`

### `LangfuseContracts.API.Integrations.BlobStorage`

- `list()`: `GET /api/public/integrations/blob-storage`
- `upsert(_:)`: `PUT /api/public/integrations/blob-storage`
- `get(id:)`: `GET /api/public/integrations/blob-storage/{id}`
- `delete(id:)`: `DELETE /api/public/integrations/blob-storage/{id}`

### `LangfuseContracts.API.LlmConnections`

- `list(_:)`: `GET /api/public/llm-connections`
- `upsert(_:)`: `PUT /api/public/llm-connections`
- `delete(id:)`: `DELETE /api/public/llm-connections/{id}`

### `LangfuseContracts.API.Media`

- `get(mediaId:)`: `GET /api/public/media/{mediaId}`
- `update(mediaId:_:)`: `PATCH /api/public/media/{mediaId}`
- `create(_:)`: `POST /api/public/media`

### `LangfuseContracts.API.Models`

- `list(_:)`: `GET /api/public/models`
- `create(_:)`: `POST /api/public/models`
- `get(id:)`: `GET /api/public/models/{id}`
- `upsert(id:_:)`: `PUT /api/public/models/{id}`
- `delete(id:)`: `DELETE /api/public/models/{id}`

### `LangfuseContracts.API.Organizations.ApiKeys`

- `list()`: `GET /api/public/organizations/apiKeys`

### `LangfuseContracts.API.Organizations.AuditLogExport`

- `get()`: `GET /api/public/organizations/audit-log-export`
- `upsert(_:)`: `PUT /api/public/organizations/audit-log-export`
- `delete()`: `DELETE /api/public/organizations/audit-log-export`

### `LangfuseContracts.API.Organizations.LlmConnections`

- `list(_:)`: `GET /api/public/organizations/llm-connections`
- `upsert(_:)`: `PUT /api/public/organizations/llm-connections`
- `delete(id:)`: `DELETE /api/public/organizations/llm-connections/{id}`

### `LangfuseContracts.API.Organizations.Memberships`

- `list(_:)`: `GET /api/public/organizations/memberships`
- `upsert(_:)`: `PUT /api/public/organizations/memberships`
- `delete(_:)`: `DELETE /api/public/organizations/memberships`

### `LangfuseContracts.API.Organizations.Models`

- `list(_:)`: `GET /api/public/organizations/models`
- `upsert(_:)`: `PUT /api/public/organizations/models`
- `get(id:)`: `GET /api/public/organizations/models/{id}`
- `delete(id:)`: `DELETE /api/public/organizations/models/{id}`

### `LangfuseContracts.API.Organizations.Projects`

- `list()`: `GET /api/public/organizations/projects`

### `LangfuseContracts.API.Otel.V1.Traces`

- `create(_:_:)`: `POST /api/public/otel/v1/traces`

### `LangfuseContracts.API.Projects`

- `get()`: `GET /api/public/projects`
- `create(_:)`: `POST /api/public/projects`
- `update(projectId:_:)`: `PUT /api/public/projects/{projectId}`
- `delete(projectId:)`: `DELETE /api/public/projects/{projectId}`

### `LangfuseContracts.API.Projects.ApiKeys`

- `list(projectId:)`: `GET /api/public/projects/{projectId}/apiKeys`
- `create(projectId:_:)`: `POST /api/public/projects/{projectId}/apiKeys`
- `delete(projectId:apiKeyId:)`: `DELETE /api/public/projects/{projectId}/apiKeys/{apiKeyId}`

### `LangfuseContracts.API.Projects.Memberships`

- `list(projectId:)`: `GET /api/public/projects/{projectId}/memberships`
- `upsert(projectId:_:)`: `PUT /api/public/projects/{projectId}/memberships`
- `delete(projectId:_:)`: `DELETE /api/public/projects/{projectId}/memberships`

### `LangfuseContracts.API.Scim.Groups`

- `list(_:)`: `GET /api/public/scim/Groups`
- `create(_:)`: `POST /api/public/scim/Groups`
- `get(groupId:_:)`: `GET /api/public/scim/Groups/{groupId}`
- `replace(groupId:_:_:)`: `PUT /api/public/scim/Groups/{groupId}`
- `update(groupId:_:_:)`: `PATCH /api/public/scim/Groups/{groupId}`
- `delete(groupId:)`: `DELETE /api/public/scim/Groups/{groupId}`

### `LangfuseContracts.API.Scim.ResourceTypes`

- `list()`: `GET /api/public/scim/ResourceTypes`

### `LangfuseContracts.API.Scim.Schemas`

- `list()`: `GET /api/public/scim/Schemas`

### `LangfuseContracts.API.Scim.ServiceProviderConfig`

- `get()`: `GET /api/public/scim/ServiceProviderConfig`

### `LangfuseContracts.API.Scim.Users`

- `list(_:)`: `GET /api/public/scim/Users`
- `create(_:)`: `POST /api/public/scim/Users`
- `get(userId:)`: `GET /api/public/scim/Users/{userId}`
- `replace(userId:_:)`: `PUT /api/public/scim/Users/{userId}`
- `update(userId:_:)`: `PATCH /api/public/scim/Users/{userId}`
- `delete(userId:)`: `DELETE /api/public/scim/Users/{userId}`

### `LangfuseContracts.API.ScoreConfigs`

- `list(_:)`: `GET /api/public/score-configs`
- `create(_:)`: `POST /api/public/score-configs`
- `get(configId:)`: `GET /api/public/score-configs/{configId}`
- `update(configId:_:)`: `PATCH /api/public/score-configs/{configId}`

### `LangfuseContracts.API.Scores`

- `create(_:)`: `POST /api/public/scores`
- `delete(scoreId:)`: `DELETE /api/public/scores/{scoreId}`

### `LangfuseContracts.API.Skills`

- `list(_:)`: `GET /api/public/skills`
- `create(_:)`: `POST /api/public/skills`
- `get(skillName:_:)`: `GET /api/public/skills/{skillName}`
- `update(skillName:_:)`: `PATCH /api/public/skills/{skillName}`

### `LangfuseContracts.API.Skills.Files.Content`

- `get(_:)`: `GET /api/public/skills/files/content`

### `LangfuseContracts.API.Skills.Versions`

- `update(skillName:skillVersion:_:)`: `PATCH /api/public/skills/{skillName}/versions/{skillVersion}`
- `delete(skillName:skillVersion:)`: `DELETE /api/public/skills/{skillName}/versions/{skillVersion}`

### `LangfuseContracts.API.Traces`

- `delete(traceId:)`: `DELETE /api/public/traces/{traceId}`
- `delete(_:)`: `DELETE /api/public/traces`

### `LangfuseContracts.API.Unstable.DashboardWidgets`

- `list(_:)`: `GET /api/public/unstable/dashboard-widgets`
- `create(_:)`: `POST /api/public/unstable/dashboard-widgets`
- `get(widgetId:)`: `GET /api/public/unstable/dashboard-widgets/{widgetId}`
- `update(widgetId:_:)`: `PATCH /api/public/unstable/dashboard-widgets/{widgetId}`
- `delete(widgetId:)`: `DELETE /api/public/unstable/dashboard-widgets/{widgetId}`

### `LangfuseContracts.API.Unstable.Dashboards`

- `list(_:)`: `GET /api/public/unstable/dashboards`
- `create(_:)`: `POST /api/public/unstable/dashboards`
- `get(dashboardId:)`: `GET /api/public/unstable/dashboards/{dashboardId}`
- `update(dashboardId:_:)`: `PATCH /api/public/unstable/dashboards/{dashboardId}`
- `delete(dashboardId:)`: `DELETE /api/public/unstable/dashboards/{dashboardId}`

### `LangfuseContracts.API.Unstable.Dashboards.Placements`

- `create(dashboardId:_:)`: `POST /api/public/unstable/dashboards/{dashboardId}/placements`
- `update(dashboardId:placementId:_:)`: `PATCH /api/public/unstable/dashboards/{dashboardId}/placements/{placementId}`
- `delete(dashboardId:placementId:)`: `DELETE /api/public/unstable/dashboards/{dashboardId}/placements/{placementId}`

### `LangfuseContracts.API.Unstable.Organizations.BillableUnits`

- `get(_:)`: `GET /api/public/unstable/organizations/billable-units`

### `LangfuseContracts.API.Unstable.TopicAssignments`

- `list(_:)`: `GET /api/public/unstable/topic-assignments`

### `LangfuseContracts.API.Unstable.TopicFacets`

- `list(_:)`: `GET /api/public/unstable/topic-facets`
- `create(_:)`: `POST /api/public/unstable/topic-facets`
- `get(facetId:)`: `GET /api/public/unstable/topic-facets/{facetId}`
- `update(facetId:_:)`: `PATCH /api/public/unstable/topic-facets/{facetId}`

### `LangfuseContracts.API.Unstable.TopicMapPreviews`

- `create(_:)`: `POST /api/public/unstable/topic-map-previews`

### `LangfuseContracts.API.Unstable.TopicMaps`

- `list(_:)`: `GET /api/public/unstable/topic-maps`
- `create(_:)`: `POST /api/public/unstable/topic-maps`
- `get(mapId:_:)`: `GET /api/public/unstable/topic-maps/{mapId}`
- `update(mapId:_:)`: `PATCH /api/public/unstable/topic-maps/{mapId}`
- `delete(mapId:_:)`: `DELETE /api/public/unstable/topic-maps/{mapId}`
- `refresh(mapId:_:)`: `POST /api/public/unstable/topic-maps/{mapId}/refresh`

### `LangfuseContracts.API.Unstable.TopicSummaries`

- `list(_:)`: `GET /api/public/unstable/topic-summaries`

### `LangfuseContracts.API.Unstable.Topics`

- `list(_:)`: `GET /api/public/unstable/topics`
- `get(topicStableId:_:)`: `GET /api/public/unstable/topics/{topicStableId}`

### `LangfuseContracts.API.V2.Datasets`

- `list(_:)`: `GET /api/public/v2/datasets`
- `create(_:)`: `POST /api/public/v2/datasets`
- `get(datasetName:)`: `GET /api/public/v2/datasets/{datasetName}`

### `LangfuseContracts.API.V2.EvaluationRules`

- `list(_:)`: `GET /api/public/v2/evaluation-rules`
- `create(_:)`: `POST /api/public/v2/evaluation-rules`
- `get(evaluationRuleId:)`: `GET /api/public/v2/evaluation-rules/{evaluationRuleId}`
- `update(evaluationRuleId:_:)`: `PATCH /api/public/v2/evaluation-rules/{evaluationRuleId}`
- `delete(evaluationRuleId:)`: `DELETE /api/public/v2/evaluation-rules/{evaluationRuleId}`

### `LangfuseContracts.API.V2.Evaluators`

- `list(_:)`: `GET /api/public/v2/evaluators`
- `create(_:)`: `POST /api/public/v2/evaluators`
- `get(evaluatorId:)`: `GET /api/public/v2/evaluators/{evaluatorId}`
- `update(evaluatorId:_:)`: `PATCH /api/public/v2/evaluators/{evaluatorId}`
- `delete(evaluatorId:)`: `DELETE /api/public/v2/evaluators/{evaluatorId}`

### `LangfuseContracts.API.V2.Evaluators.Versions`

- `list(evaluatorId:_:)`: `GET /api/public/v2/evaluators/{evaluatorId}/versions`

### `LangfuseContracts.API.V2.Metrics`

- `get(_:)`: `GET /api/public/v2/metrics`

### `LangfuseContracts.API.V2.Observations`

- `list(_:)`: `GET /api/public/v2/observations`

### `LangfuseContracts.API.V2.Prompts`

- `get(promptName:_:)`: `GET /api/public/v2/prompts/{promptName}`
- `delete(promptName:_:)`: `DELETE /api/public/v2/prompts/{promptName}`
- `list(_:)`: `GET /api/public/v2/prompts`
- `create(_:)`: `POST /api/public/v2/prompts`

### `LangfuseContracts.API.V2.Prompts.Versions`

- `update(promptName:version:_:)`: `PATCH /api/public/v2/prompts/{promptName}/versions/{version}`

### `LangfuseContracts.API.V3.Prompts`

- `list(_:)`: `GET /api/public/v3/prompts`

### `LangfuseContracts.API.V3.Scores`

- `list(_:)`: `GET /api/public/v3/scores`

## Laws

- `Langfuse.API.Laws.reads(_:)`

## Left out

- The older calls the server still answers and Langfuse's description does not state: among them `POST /api/public/ingestion`, the calls under `/api/public/observations`, `/api/public/sessions`, `/api/public/datasets` and `/api/public/metrics`, and `GET /api/public/traces`. Their successors under `v2` and `v3` are here where the description states one.
- Traces as Protocol Buffers on `POST /api/public/otel/v1/traces`: this package sends JSON.

## Notice

`Tests/Fixtures/openapi.yml` is Langfuse's own description, 144 operations, copied unchanged from [langfuse/langfuse](https://github.com/langfuse/langfuse/blob/main/web/public/generated/api/openapi.yml) by the [weekly update](.github/workflows/update.yml). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Langfuse, which neither makes nor endorses it.

The description names the project id as the user name. For a key of a project the server takes the public key, so `Langfuse.client(at:public:secret:over:)` sends that. The server takes one score or a list at `POST /api/public/scores`, where the description states only the list, so the body is a choice of the two. The other corrections are in `Tests/Fixtures/profile.json`. `swift run --traits Generator "Langfuse Generator" generate --description Tests/Fixtures/openapi.yml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
