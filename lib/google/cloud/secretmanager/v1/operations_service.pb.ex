defmodule Google.Cloud.Secretmanager.V1.Backup.State do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "google.cloud.secretmanager.v1.Backup.State",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :STATE_UNSPECIFIED, 0
  field :CREATING, 1
  field :ACTIVE, 2
  field :UPDATING, 3
  field :FAILED, 4
end

defmodule Google.Cloud.Secretmanager.V1.ListBackupsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.secretmanager.v1.ListBackupsRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :parent, 1, type: :string, deprecated: false
  field :page_size, 2, type: :int32, json_name: "pageSize", deprecated: false
  field :page_token, 3, type: :string, json_name: "pageToken", deprecated: false
  field :filter, 4, type: :string, deprecated: false
  field :order_by, 5, type: :string, json_name: "orderBy", deprecated: false
end

defmodule Google.Cloud.Secretmanager.V1.ListBackupsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.secretmanager.v1.ListBackupsResponse",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :backups, 1, repeated: true, type: Google.Cloud.Secretmanager.V1.Backup
  field :next_page_token, 2, type: :string, json_name: "nextPageToken"
  field :unreachable, 3, repeated: true, type: :string, deprecated: false
end

defmodule Google.Cloud.Secretmanager.V1.GetBackupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.secretmanager.v1.GetBackupRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
end

defmodule Google.Cloud.Secretmanager.V1.CreateBackupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.secretmanager.v1.CreateBackupRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :parent, 1, type: :string, deprecated: false
  field :backup_id, 2, type: :string, json_name: "backupId", deprecated: false
  field :backup, 3, type: Google.Cloud.Secretmanager.V1.Backup, deprecated: false
end

defmodule Google.Cloud.Secretmanager.V1.UpdateBackupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.secretmanager.v1.UpdateBackupRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :update_mask, 1,
    type: Google.Protobuf.FieldMask,
    json_name: "updateMask",
    deprecated: false

  field :backup, 2, type: Google.Cloud.Secretmanager.V1.Backup, deprecated: false
end

defmodule Google.Cloud.Secretmanager.V1.DeleteBackupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.secretmanager.v1.DeleteBackupRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
  field :etag, 2, type: :string, deprecated: false
end

defmodule Google.Cloud.Secretmanager.V1.RestoreBackupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.secretmanager.v1.RestoreBackupRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false

  field :destination_secret_parent, 2,
    type: :string,
    json_name: "destinationSecretParent",
    deprecated: false

  field :destination_secret_id, 3,
    type: :string,
    json_name: "destinationSecretId",
    deprecated: false

  field :kms_key_name, 4, type: :string, json_name: "kmsKeyName", deprecated: false
end

defmodule Google.Cloud.Secretmanager.V1.OperationMetadata.Progress do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.secretmanager.v1.OperationMetadata.Progress",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :total_version_count, 1, type: :int32, json_name: "totalVersionCount", deprecated: false

  field :completed_version_count, 2,
    type: :int32,
    json_name: "completedVersionCount",
    deprecated: false

  field :failed_version_count, 3, type: :int32, json_name: "failedVersionCount", deprecated: false
end

defmodule Google.Cloud.Secretmanager.V1.OperationMetadata do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.secretmanager.v1.OperationMetadata",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :create_time, 1,
    type: Google.Protobuf.Timestamp,
    json_name: "createTime",
    deprecated: false

  field :end_time, 2, type: Google.Protobuf.Timestamp, json_name: "endTime", deprecated: false
  field :target, 3, type: :string, deprecated: false
  field :verb, 4, type: :string, deprecated: false
  field :status_message, 5, type: :string, json_name: "statusMessage", deprecated: false

  field :requested_cancellation, 6,
    type: :bool,
    json_name: "requestedCancellation",
    deprecated: false

  field :api_version, 7, type: :string, json_name: "apiVersion", deprecated: false

  field :progress, 8,
    type: Google.Cloud.Secretmanager.V1.OperationMetadata.Progress,
    deprecated: false
end

defmodule Google.Cloud.Secretmanager.V1.Backup.LabelsEntry do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.secretmanager.v1.Backup.LabelsEntry",
    map: true,
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :key, 1, type: :string
  field :value, 2, type: :string
end

defmodule Google.Cloud.Secretmanager.V1.Backup do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.secretmanager.v1.Backup",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
  field :source_secret, 2, type: :string, json_name: "sourceSecret", deprecated: false

  field :create_time, 3,
    type: Google.Protobuf.Timestamp,
    json_name: "createTime",
    deprecated: false

  field :update_time, 4,
    type: Google.Protobuf.Timestamp,
    json_name: "updateTime",
    deprecated: false

  field :source_secret_create_time, 5,
    type: Google.Protobuf.Timestamp,
    json_name: "sourceSecretCreateTime",
    deprecated: false

  field :version_count, 6, type: :int32, json_name: "versionCount", deprecated: false

  field :labels, 7,
    repeated: true,
    type: Google.Cloud.Secretmanager.V1.Backup.LabelsEntry,
    map: true,
    deprecated: false

  field :state, 8, type: Google.Cloud.Secretmanager.V1.Backup.State, enum: true, deprecated: false
  field :etag, 11, type: :string, deprecated: false
end

defmodule Google.Cloud.Secretmanager.V1.SecretOperationsService.Service do
  @moduledoc false

  use GRPC.Service,
    name: "google.cloud.secretmanager.v1.SecretOperationsService",
    protoc_gen_elixir_version: "0.17.1"

  rpc :ListBackups,
      Google.Cloud.Secretmanager.V1.ListBackupsRequest,
      Google.Cloud.Secretmanager.V1.ListBackupsResponse

  rpc :GetBackup,
      Google.Cloud.Secretmanager.V1.GetBackupRequest,
      Google.Cloud.Secretmanager.V1.Backup

  rpc :CreateBackup,
      Google.Cloud.Secretmanager.V1.CreateBackupRequest,
      Google.Longrunning.Operation

  rpc :UpdateBackup,
      Google.Cloud.Secretmanager.V1.UpdateBackupRequest,
      Google.Longrunning.Operation

  rpc :DeleteBackup,
      Google.Cloud.Secretmanager.V1.DeleteBackupRequest,
      Google.Longrunning.Operation

  rpc :RestoreBackup,
      Google.Cloud.Secretmanager.V1.RestoreBackupRequest,
      Google.Longrunning.Operation
end

defmodule Google.Cloud.Secretmanager.V1.SecretOperationsService.Stub do
  @moduledoc false

  use GRPC.Stub, service: Google.Cloud.Secretmanager.V1.SecretOperationsService.Service
end
