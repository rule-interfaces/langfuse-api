#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Langfuse
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("LangfuseContracts.API.AnnotationQueues.Items.List.route", expected: 4) { Benchmark.consume(LangfuseContracts.API.AnnotationQueues.Items.List.route) }
            Self.record("LangfuseContracts.API.AnnotationQueues.Items.Create.route", expected: 4) { Benchmark.consume(LangfuseContracts.API.AnnotationQueues.Items.Create.route) }
            Self.record("LangfuseContracts.API.AnnotationQueues.Items.Get.route", expected: 4) { Benchmark.consume(LangfuseContracts.API.AnnotationQueues.Items.Get.route) }
            Self.record("LangfuseContracts.API.AnnotationQueues.Items.Update.route", expected: 4) { Benchmark.consume(LangfuseContracts.API.AnnotationQueues.Items.Update.route) }
            Self.record("LangfuseContracts.API.AnnotationQueues.Items.Delete.route", expected: 4) { Benchmark.consume(LangfuseContracts.API.AnnotationQueues.Items.Delete.route) }
            Self.record("LangfuseContracts.API.AnnotationQueues.Assignments.Create.route", expected: 4) { Benchmark.consume(LangfuseContracts.API.AnnotationQueues.Assignments.Create.route) }
            Self.record("LangfuseContracts.API.AnnotationQueues.Assignments.Delete.route", expected: 4) { Benchmark.consume(LangfuseContracts.API.AnnotationQueues.Assignments.Delete.route) }
            Self.record("LangfuseContracts.API.AnnotationQueues.List.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.AnnotationQueues.List.route) }
            Self.record("LangfuseContracts.API.AnnotationQueues.Create.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.AnnotationQueues.Create.route) }
            Self.record("LangfuseContracts.API.AnnotationQueues.Get.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.AnnotationQueues.Get.route) }
            Self.record("LangfuseContracts.API.Organizations.AuditLogExport.Get.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Organizations.AuditLogExport.Get.route) }
            Self.record("LangfuseContracts.API.Organizations.AuditLogExport.Upsert.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Organizations.AuditLogExport.Upsert.route) }
            Self.record("LangfuseContracts.API.Organizations.AuditLogExport.Delete.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Organizations.AuditLogExport.Delete.route) }
            Self.record("LangfuseContracts.API.Organizations.LlmConnections.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Organizations.LlmConnections.List.route) }
            Self.record("LangfuseContracts.API.Organizations.LlmConnections.Upsert.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Organizations.LlmConnections.Upsert.route) }
            Self.record("LangfuseContracts.API.Organizations.LlmConnections.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Organizations.LlmConnections.Delete.route) }
            Self.record("LangfuseContracts.API.Organizations.Models.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Organizations.Models.List.route) }
            Self.record("LangfuseContracts.API.Organizations.Models.Upsert.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Organizations.Models.Upsert.route) }
            Self.record("LangfuseContracts.API.Organizations.Models.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Organizations.Models.Get.route) }
            Self.record("LangfuseContracts.API.Organizations.Models.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Organizations.Models.Delete.route) }
            Self.record("LangfuseContracts.API.Organizations.Memberships.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Organizations.Memberships.List.route) }
            Self.record("LangfuseContracts.API.Organizations.Memberships.Upsert.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Organizations.Memberships.Upsert.route) }
            Self.record("LangfuseContracts.API.Organizations.Memberships.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Organizations.Memberships.Delete.route) }
            Self.record("LangfuseContracts.API.Organizations.Projects.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Organizations.Projects.List.route) }
            Self.record("LangfuseContracts.API.Organizations.ApiKeys.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Organizations.ApiKeys.List.route) }
            Self.record("LangfuseContracts.API.Integrations.BlobStorage.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Integrations.BlobStorage.List.route) }
            Self.record("LangfuseContracts.API.Integrations.BlobStorage.Upsert.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Integrations.BlobStorage.Upsert.route) }
            Self.record("LangfuseContracts.API.Integrations.BlobStorage.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Integrations.BlobStorage.Get.route) }
            Self.record("LangfuseContracts.API.Integrations.BlobStorage.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Integrations.BlobStorage.Delete.route) }
            Self.record("LangfuseContracts.API.Comments.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Comments.List.route) }
            Self.record("LangfuseContracts.API.Comments.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Comments.Create.route) }
            Self.record("LangfuseContracts.API.Comments.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Comments.Get.route) }
            Self.record("LangfuseContracts.API.DatasetItems.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.DatasetItems.List.route) }
            Self.record("LangfuseContracts.API.DatasetItems.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.DatasetItems.Create.route) }
            Self.record("LangfuseContracts.API.DatasetItems.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.DatasetItems.Get.route) }
            Self.record("LangfuseContracts.API.DatasetItems.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.DatasetItems.Delete.route) }
            Self.record("LangfuseContracts.API.V2.Datasets.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Datasets.List.route) }
            Self.record("LangfuseContracts.API.V2.Datasets.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Datasets.Create.route) }
            Self.record("LangfuseContracts.API.V2.Datasets.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Datasets.Get.route) }
            Self.record("LangfuseContracts.API.V2.EvaluationRules.List.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.V2.EvaluationRules.List.route) }
            Self.record("LangfuseContracts.API.V2.EvaluationRules.Create.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.V2.EvaluationRules.Create.route) }
            Self.record("LangfuseContracts.API.V2.EvaluationRules.Get.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.V2.EvaluationRules.Get.route) }
            Self.record("LangfuseContracts.API.V2.EvaluationRules.Update.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.V2.EvaluationRules.Update.route) }
            Self.record("LangfuseContracts.API.V2.EvaluationRules.Delete.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.V2.EvaluationRules.Delete.route) }
            Self.record("LangfuseContracts.API.V2.Evaluators.Versions.List.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.V2.Evaluators.Versions.List.route) }
            Self.record("LangfuseContracts.API.V2.Evaluators.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Evaluators.List.route) }
            Self.record("LangfuseContracts.API.V2.Evaluators.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Evaluators.Create.route) }
            Self.record("LangfuseContracts.API.V2.Evaluators.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Evaluators.Get.route) }
            Self.record("LangfuseContracts.API.V2.Evaluators.Update.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Evaluators.Update.route) }
            Self.record("LangfuseContracts.API.V2.Evaluators.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Evaluators.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("LangfuseContracts.API.V2.Metrics.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Metrics.Get.route) }
            Self.record("LangfuseContracts.API.V2.Observations.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Observations.List.route) }
            Self.record("LangfuseContracts.API.V2.Prompts.Versions.Update.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.V2.Prompts.Versions.Update.route) }
            Self.record("LangfuseContracts.API.V2.Prompts.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Prompts.Get.route) }
            Self.record("LangfuseContracts.API.V2.Prompts.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Prompts.Delete.route) }
            Self.record("LangfuseContracts.API.V2.Prompts.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Prompts.List.route) }
            Self.record("LangfuseContracts.API.V2.Prompts.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V2.Prompts.Create.route) }
            Self.record("LangfuseContracts.API.Experiments.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Experiments.List.route) }
            Self.record("LangfuseContracts.API.ExperimentItems.List.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.ExperimentItems.List.route) }
            Self.record("LangfuseContracts.API.Feedback.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Feedback.Create.route) }
            Self.record("LangfuseContracts.API.Health.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Health.Get.route) }
            Self.record("LangfuseContracts.API.LlmConnections.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.LlmConnections.List.route) }
            Self.record("LangfuseContracts.API.LlmConnections.Upsert.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.LlmConnections.Upsert.route) }
            Self.record("LangfuseContracts.API.LlmConnections.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.LlmConnections.Delete.route) }
            Self.record("LangfuseContracts.API.Media.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Media.Get.route) }
            Self.record("LangfuseContracts.API.Media.Update.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Media.Update.route) }
            Self.record("LangfuseContracts.API.Media.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Media.Create.route) }
            Self.record("LangfuseContracts.API.Models.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Models.List.route) }
            Self.record("LangfuseContracts.API.Models.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Models.Create.route) }
            Self.record("LangfuseContracts.API.Models.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Models.Get.route) }
            Self.record("LangfuseContracts.API.Models.Upsert.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Models.Upsert.route) }
            Self.record("LangfuseContracts.API.Models.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Models.Delete.route) }
            Self.record("LangfuseContracts.API.Otel.V1.Traces.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Otel.V1.Traces.Create.route) }
            Self.record("LangfuseContracts.API.Projects.Memberships.List.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Projects.Memberships.List.route) }
            Self.record("LangfuseContracts.API.Projects.Memberships.Upsert.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Projects.Memberships.Upsert.route) }
            Self.record("LangfuseContracts.API.Projects.Memberships.Delete.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Projects.Memberships.Delete.route) }
            Self.record("LangfuseContracts.API.Projects.ApiKeys.List.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Projects.ApiKeys.List.route) }
            Self.record("LangfuseContracts.API.Projects.ApiKeys.Create.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Projects.ApiKeys.Create.route) }
            Self.record("LangfuseContracts.API.Projects.ApiKeys.Delete.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Projects.ApiKeys.Delete.route) }
            Self.record("LangfuseContracts.API.Projects.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Projects.Get.route) }
            Self.record("LangfuseContracts.API.Projects.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Projects.Create.route) }
            Self.record("LangfuseContracts.API.Projects.Update.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Projects.Update.route) }
            Self.record("LangfuseContracts.API.Projects.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Projects.Delete.route) }
            Self.record("LangfuseContracts.API.V3.Prompts.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V3.Prompts.List.route) }
            Self.record("LangfuseContracts.API.V3.Scores.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.V3.Scores.List.route) }
            Self.record("LangfuseContracts.API.Scim.ServiceProviderConfig.Get.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Scim.ServiceProviderConfig.Get.route) }
            Self.record("LangfuseContracts.API.Scim.ResourceTypes.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.ResourceTypes.List.route) }
            Self.record("LangfuseContracts.API.Scim.Schemas.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Schemas.List.route) }
            Self.record("LangfuseContracts.API.Scim.Users.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Users.List.route) }
            Self.record("LangfuseContracts.API.Scim.Users.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Users.Create.route) }
            Self.record("LangfuseContracts.API.Scim.Users.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Users.Get.route) }
            Self.record("LangfuseContracts.API.Scim.Users.Replace.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Users.Replace.route) }
            Self.record("LangfuseContracts.API.Scim.Users.Update.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Users.Update.route) }
            Self.record("LangfuseContracts.API.Scim.Users.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Users.Delete.route) }
            Self.record("LangfuseContracts.API.Scim.Groups.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Groups.List.route) }
            Self.record("LangfuseContracts.API.Scim.Groups.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Groups.Create.route) }
            Self.record("LangfuseContracts.API.Scim.Groups.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Groups.Get.route) }
            Self.record("LangfuseContracts.API.Scim.Groups.Replace.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Groups.Replace.route) }
            Self.record("LangfuseContracts.API.Scim.Groups.Update.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Groups.Update.route) }
            Self.record("LangfuseContracts.API.Scim.Groups.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scim.Groups.Delete.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("LangfuseContracts.API.ScoreConfigs.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.ScoreConfigs.List.route) }
            Self.record("LangfuseContracts.API.ScoreConfigs.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.ScoreConfigs.Create.route) }
            Self.record("LangfuseContracts.API.ScoreConfigs.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.ScoreConfigs.Get.route) }
            Self.record("LangfuseContracts.API.ScoreConfigs.Update.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.ScoreConfigs.Update.route) }
            Self.record("LangfuseContracts.API.Scores.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scores.Create.route) }
            Self.record("LangfuseContracts.API.Scores.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Scores.Delete.route) }
            Self.record("LangfuseContracts.API.Skills.Files.Content.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Skills.Files.Content.Get.route) }
            Self.record("LangfuseContracts.API.Skills.Versions.Update.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Skills.Versions.Update.route) }
            Self.record("LangfuseContracts.API.Skills.Versions.Delete.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Skills.Versions.Delete.route) }
            Self.record("LangfuseContracts.API.Skills.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Skills.List.route) }
            Self.record("LangfuseContracts.API.Skills.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Skills.Create.route) }
            Self.record("LangfuseContracts.API.Skills.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Skills.Get.route) }
            Self.record("LangfuseContracts.API.Skills.Update.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Skills.Update.route) }
            Self.record("LangfuseContracts.API.Traces.DeleteTraceId.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Traces.DeleteTraceId.route) }
            Self.record("LangfuseContracts.API.Traces.DeleteRequest.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Traces.DeleteRequest.route) }
            Self.record("LangfuseContracts.API.Unstable.Organizations.BillableUnits.Get.route", expected: 2) {
                Benchmark.consume(LangfuseContracts.API.Unstable.Organizations.BillableUnits.Get.route)
            }
            Self.record("LangfuseContracts.API.Unstable.DashboardWidgets.List.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Unstable.DashboardWidgets.List.route) }
            Self.record("LangfuseContracts.API.Unstable.DashboardWidgets.Create.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Unstable.DashboardWidgets.Create.route) }
            Self.record("LangfuseContracts.API.Unstable.DashboardWidgets.Get.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Unstable.DashboardWidgets.Get.route) }
            Self.record("LangfuseContracts.API.Unstable.DashboardWidgets.Update.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Unstable.DashboardWidgets.Update.route) }
            Self.record("LangfuseContracts.API.Unstable.DashboardWidgets.Delete.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Unstable.DashboardWidgets.Delete.route) }
            Self.record("LangfuseContracts.API.Unstable.Dashboards.Placements.Create.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Unstable.Dashboards.Placements.Create.route) }
            Self.record("LangfuseContracts.API.Unstable.Dashboards.Placements.Update.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Unstable.Dashboards.Placements.Update.route) }
            Self.record("LangfuseContracts.API.Unstable.Dashboards.Placements.Delete.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Unstable.Dashboards.Placements.Delete.route) }
            Self.record("LangfuseContracts.API.Unstable.Dashboards.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.Dashboards.List.route) }
            Self.record("LangfuseContracts.API.Unstable.Dashboards.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.Dashboards.Create.route) }
            Self.record("LangfuseContracts.API.Unstable.Dashboards.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.Dashboards.Get.route) }
            Self.record("LangfuseContracts.API.Unstable.Dashboards.Update.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.Dashboards.Update.route) }
            Self.record("LangfuseContracts.API.Unstable.Dashboards.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.Dashboards.Delete.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicMaps.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicMaps.List.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicMaps.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicMaps.Create.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicMaps.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicMaps.Get.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicMaps.Update.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicMaps.Update.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicMaps.Delete.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicMaps.Delete.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicMaps.Refresh.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicMaps.Refresh.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicMapPreviews.Create.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicMapPreviews.Create.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicFacets.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicFacets.List.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicFacets.Create.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicFacets.Create.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicFacets.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicFacets.Get.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicFacets.Update.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicFacets.Update.route) }
            Self.record("LangfuseContracts.API.Unstable.Topics.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.Topics.List.route) }
            Self.record("LangfuseContracts.API.Unstable.Topics.Get.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.Topics.Get.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicSummaries.List.route", expected: 2) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicSummaries.List.route) }
            Self.record("LangfuseContracts.API.Unstable.TopicAssignments.List.route", expected: 3) { Benchmark.consume(LangfuseContracts.API.Unstable.TopicAssignments.List.route) }
        }
    }
#endif
