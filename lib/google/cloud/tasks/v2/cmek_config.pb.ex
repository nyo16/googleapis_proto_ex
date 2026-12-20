defmodule Google.Cloud.Tasks.V2.CmekConfig do
  @moduledoc false

  use Protobuf,
    full_name: "google.cloud.tasks.v2.CmekConfig",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
  field :kms_key, 2, type: :string, json_name: "kmsKey", deprecated: false
end
