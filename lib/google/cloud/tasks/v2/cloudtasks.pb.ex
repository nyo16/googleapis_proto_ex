defmodule Google.Cloud.Tasks.V2.BatchDeleteTasksMetadata.State do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "google.cloud.tasks.v2.BatchDeleteTasksMetadata.State",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :STATE_UNSPECIFIED, 0
  field :RUNNING, 1
  field :SUCCEEDED, 2
  field :PARTIALLY_SUCCEEDED, 3
  field :FAILED, 4
end

defmodule Google.Cloud.Tasks.V2.BatchCreateTasksMetadata.State do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "google.cloud.tasks.v2.BatchCreateTasksMetadata.State",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :STATE_UNSPECIFIED, 0
  field :RUNNING, 1
  field :SUCCEEDED, 2
  field :PARTIALLY_SUCCEEDED, 5
  field :FAILED, 3
  field :CANCELLED, 4
end

defmodule Google.Cloud.Tasks.V2.ListQueuesRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.ListQueuesRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :parent, 1, type: :string, deprecated: false
  field :filter, 2, type: :string
  field :page_size, 3, type: :int32, json_name: "pageSize"
  field :page_token, 4, type: :string, json_name: "pageToken"
end

defmodule Google.Cloud.Tasks.V2.ListQueuesResponse do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.ListQueuesResponse",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :queues, 1, repeated: true, type: Google.Cloud.Tasks.V2.Queue
  field :next_page_token, 2, type: :string, json_name: "nextPageToken"
end

defmodule Google.Cloud.Tasks.V2.GetQueueRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.GetQueueRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
end

defmodule Google.Cloud.Tasks.V2.CreateQueueRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.CreateQueueRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :parent, 1, type: :string, deprecated: false
  field :queue, 2, type: Google.Cloud.Tasks.V2.Queue, deprecated: false
end

defmodule Google.Cloud.Tasks.V2.UpdateQueueRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.UpdateQueueRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :queue, 1, type: Google.Cloud.Tasks.V2.Queue, deprecated: false
  field :update_mask, 2, type: Google.Protobuf.FieldMask, json_name: "updateMask"
end

defmodule Google.Cloud.Tasks.V2.DeleteQueueRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.DeleteQueueRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
end

defmodule Google.Cloud.Tasks.V2.PurgeQueueRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.PurgeQueueRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
end

defmodule Google.Cloud.Tasks.V2.PauseQueueRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.PauseQueueRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
end

defmodule Google.Cloud.Tasks.V2.ResumeQueueRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.ResumeQueueRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
end

defmodule Google.Cloud.Tasks.V2.ListTasksRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.ListTasksRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :parent, 1, type: :string, deprecated: false

  field :response_view, 2,
    type: Google.Cloud.Tasks.V2.Task.View,
    json_name: "responseView",
    enum: true

  field :page_size, 3, type: :int32, json_name: "pageSize"
  field :page_token, 4, type: :string, json_name: "pageToken"
end

defmodule Google.Cloud.Tasks.V2.ListTasksResponse do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.ListTasksResponse",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :tasks, 1, repeated: true, type: Google.Cloud.Tasks.V2.Task
  field :next_page_token, 2, type: :string, json_name: "nextPageToken"
end

defmodule Google.Cloud.Tasks.V2.GetTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.GetTaskRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false

  field :response_view, 2,
    type: Google.Cloud.Tasks.V2.Task.View,
    json_name: "responseView",
    enum: true
end

defmodule Google.Cloud.Tasks.V2.CreateTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.CreateTaskRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :parent, 1, type: :string, deprecated: false
  field :task, 2, type: Google.Cloud.Tasks.V2.Task, deprecated: false

  field :response_view, 3,
    type: Google.Cloud.Tasks.V2.Task.View,
    json_name: "responseView",
    enum: true
end

defmodule Google.Cloud.Tasks.V2.BatchCreateTasksRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.BatchCreateTasksRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :parent, 1, type: :string, deprecated: false

  field :requests, 2,
    repeated: true,
    type: Google.Cloud.Tasks.V2.CreateTaskRequest,
    deprecated: false

  field :request_id, 3, type: :string, json_name: "requestId", deprecated: false
end

defmodule Google.Cloud.Tasks.V2.DeleteTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.DeleteTaskRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
end

defmodule Google.Cloud.Tasks.V2.BatchDeleteTasksRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.BatchDeleteTasksRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :parent, 1, type: :string, deprecated: false
  field :names, 2, repeated: true, type: :string, deprecated: false
  field :request_id, 3, type: :string, json_name: "requestId", deprecated: false
end

defmodule Google.Cloud.Tasks.V2.BatchDeleteTasksMetadata.FailedRequestsEntry do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.BatchDeleteTasksMetadata.FailedRequestsEntry",
    map: true,
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :key, 1, type: :int32
  field :value, 2, type: Google.Rpc.Status
end

defmodule Google.Cloud.Tasks.V2.BatchDeleteTasksMetadata do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.BatchDeleteTasksMetadata",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :start_time, 1, type: Google.Protobuf.Timestamp, json_name: "startTime", deprecated: false
  field :end_time, 2, type: Google.Protobuf.Timestamp, json_name: "endTime", deprecated: false

  field :state, 3,
    type: Google.Cloud.Tasks.V2.BatchDeleteTasksMetadata.State,
    enum: true,
    deprecated: false

  field :failed_requests, 4,
    repeated: true,
    type: Google.Cloud.Tasks.V2.BatchDeleteTasksMetadata.FailedRequestsEntry,
    json_name: "failedRequests",
    map: true,
    deprecated: false
end

defmodule Google.Cloud.Tasks.V2.RunTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.RunTaskRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false

  field :response_view, 2,
    type: Google.Cloud.Tasks.V2.Task.View,
    json_name: "responseView",
    enum: true
end

defmodule Google.Cloud.Tasks.V2.UpdateCmekConfigRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.UpdateCmekConfigRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :cmek_config, 1,
    type: Google.Cloud.Tasks.V2.CmekConfig,
    json_name: "cmekConfig",
    deprecated: false

  field :update_mask, 2, type: Google.Protobuf.FieldMask, json_name: "updateMask"
end

defmodule Google.Cloud.Tasks.V2.GetCmekConfigRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.GetCmekConfigRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
end

defmodule Google.Cloud.Tasks.V2.BatchCreateTasksResponse do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.BatchCreateTasksResponse",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :tasks, 1, repeated: true, type: Google.Cloud.Tasks.V2.Task
end

defmodule Google.Cloud.Tasks.V2.BatchCreateTasksMetadata.FailedRequestsEntry do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.BatchCreateTasksMetadata.FailedRequestsEntry",
    map: true,
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :key, 1, type: :int32
  field :value, 2, type: Google.Rpc.Status
end

defmodule Google.Cloud.Tasks.V2.BatchCreateTasksMetadata do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.BatchCreateTasksMetadata",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :start_time, 1, type: Google.Protobuf.Timestamp, json_name: "startTime"
  field :end_time, 2, type: Google.Protobuf.Timestamp, json_name: "endTime"

  field :state, 3,
    type: Google.Cloud.Tasks.V2.BatchCreateTasksMetadata.State,
    enum: true,
    deprecated: false

  field :failed_requests, 4,
    repeated: true,
    type: Google.Cloud.Tasks.V2.BatchCreateTasksMetadata.FailedRequestsEntry,
    json_name: "failedRequests",
    map: true
end

defmodule Google.Cloud.Tasks.V2.CloudTasks.Service do
  @moduledoc false

  use GRPC.Service, name: "google.cloud.tasks.v2.CloudTasks", protoc_gen_elixir_version: "0.17.1"

  rpc :ListQueues,
      Google.Cloud.Tasks.V2.ListQueuesRequest,
      Google.Cloud.Tasks.V2.ListQueuesResponse

  rpc :GetQueue, Google.Cloud.Tasks.V2.GetQueueRequest, Google.Cloud.Tasks.V2.Queue

  rpc :CreateQueue, Google.Cloud.Tasks.V2.CreateQueueRequest, Google.Cloud.Tasks.V2.Queue

  rpc :UpdateQueue, Google.Cloud.Tasks.V2.UpdateQueueRequest, Google.Cloud.Tasks.V2.Queue

  rpc :DeleteQueue, Google.Cloud.Tasks.V2.DeleteQueueRequest, Google.Protobuf.Empty

  rpc :PurgeQueue, Google.Cloud.Tasks.V2.PurgeQueueRequest, Google.Cloud.Tasks.V2.Queue

  rpc :PauseQueue, Google.Cloud.Tasks.V2.PauseQueueRequest, Google.Cloud.Tasks.V2.Queue

  rpc :ResumeQueue, Google.Cloud.Tasks.V2.ResumeQueueRequest, Google.Cloud.Tasks.V2.Queue

  rpc :GetIamPolicy, Google.Iam.V1.GetIamPolicyRequest, Google.Iam.V1.Policy

  rpc :SetIamPolicy, Google.Iam.V1.SetIamPolicyRequest, Google.Iam.V1.Policy

  rpc :TestIamPermissions,
      Google.Iam.V1.TestIamPermissionsRequest,
      Google.Iam.V1.TestIamPermissionsResponse

  rpc :ListTasks, Google.Cloud.Tasks.V2.ListTasksRequest, Google.Cloud.Tasks.V2.ListTasksResponse

  rpc :GetTask, Google.Cloud.Tasks.V2.GetTaskRequest, Google.Cloud.Tasks.V2.Task

  rpc :CreateTask, Google.Cloud.Tasks.V2.CreateTaskRequest, Google.Cloud.Tasks.V2.Task

  rpc :BatchCreateTasks,
      Google.Cloud.Tasks.V2.BatchCreateTasksRequest,
      Google.Longrunning.Operation

  rpc :DeleteTask, Google.Cloud.Tasks.V2.DeleteTaskRequest, Google.Protobuf.Empty

  rpc :BatchDeleteTasks,
      Google.Cloud.Tasks.V2.BatchDeleteTasksRequest,
      Google.Longrunning.Operation

  rpc :RunTask, Google.Cloud.Tasks.V2.RunTaskRequest, Google.Cloud.Tasks.V2.Task

  rpc :UpdateCmekConfig,
      Google.Cloud.Tasks.V2.UpdateCmekConfigRequest,
      Google.Cloud.Tasks.V2.CmekConfig

  rpc :GetCmekConfig, Google.Cloud.Tasks.V2.GetCmekConfigRequest, Google.Cloud.Tasks.V2.CmekConfig
end

defmodule Google.Cloud.Tasks.V2.CloudTasks.Stub do
  @moduledoc false

  use GRPC.Stub, service: Google.Cloud.Tasks.V2.CloudTasks.Service
end
