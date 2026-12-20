defmodule GoogleapisProtoExTest do
  use ExUnit.Case, async: true

  # These tests are intentionally lightweight smoke checks. The library is
  # entirely generated code, so the real risks are structural regressions in
  # the generation step:
  #
  #   1. Re-introducing modules that collide with our dependencies
  #      (google.protobuf.* from :protobuf, google.api/rpc/type/longrunning.*
  #      from :googleapis). A collision shows up as a duplicate-module compile
  #      warning, not a runtime failure, so we assert the modules resolve to the
  #      dependency rather than to a file under lib/.
  #   2. Dropping a module that a service references but that no dependency
  #      provides (a coverage gap). Those references are plain atoms, so they
  #      only blow up at encode/decode time — hence the round-trip checks below.

  describe "generated service messages round-trip" do
    test "Pub/Sub message" do
      msg = %Google.Pubsub.V1.PubsubMessage{data: "hello", attributes: %{"k" => "v"}}

      assert ^msg =
               msg
               |> Google.Pubsub.V1.PubsubMessage.encode()
               |> Google.Pubsub.V1.PubsubMessage.decode()
    end

    test "Datastore entity" do
      assert %Google.Datastore.V1.Entity{} =
               %Google.Datastore.V1.Entity{}
               |> Google.Datastore.V1.Entity.encode()
               |> Google.Datastore.V1.Entity.decode()
    end
  end

  describe "shared modules are inherited from dependencies, not redefined here" do
    test "google.protobuf.* comes from :protobuf" do
      assert from_dep?(Google.Protobuf.Timestamp)
      assert from_dep?(Google.Protobuf.Struct)
    end

    test "google.{api,rpc,type,longrunning}.* come from :googleapis" do
      assert from_dep?(Google.Rpc.Status)
      assert from_dep?(Google.Type.Expr)
      assert from_dep?(Google.Longrunning.Operation)
      assert from_dep?(Google.Api.Http)
    end
  end

  describe "gap-fill: google.api monitoring types absent from :googleapis" do
    test "are generated locally and encode with their dependency-provided fields" do
      # MetricDescriptor references Google.Api.LabelDescriptor (local gap-fill)
      # and Google.Api.LaunchStage (provided by :googleapis).
      md = %Google.Api.MetricDescriptor{
        name: "m",
        launch_stage: :GA,
        labels: [%Google.Api.LabelDescriptor{key: "k"}]
      }

      assert is_binary(Google.Api.MetricDescriptor.encode(md))
      assert from_lib?(Google.Api.MetricDescriptor)
      assert from_lib?(Google.Api.MonitoredResource)
    end

    test "Cloud Logging LogEntry resolves its google.api.MonitoredResource reference" do
      entry = %Google.Logging.V2.LogEntry{
        log_name: "projects/p/logs/l",
        resource: %Google.Api.MonitoredResource{type: "global"}
      }

      assert %Google.Logging.V2.LogEntry{} =
               entry |> Google.Logging.V2.LogEntry.encode() |> Google.Logging.V2.LogEntry.decode()
    end
  end

  describe "every generated module" do
    # The spot checks above cover the types known to matter today; these sweep
    # all of them, so a regeneration cannot introduce either regression in a
    # corner no example happens to exercise.
    test "references only message and RPC types that exist" do
      missing =
        for beam <- beams(ebin()),
            mod = beam |> Path.rootname() |> String.to_atom(),
            ref <- referenced_types(mod),
            not Code.ensure_loaded?(ref),
            uniq: true,
            do: {mod, ref}

      assert missing == []
    end

    # A module is a collision when its .beam sits in this package's ebin and
    # in any other directory on the code path.
    test "is not also defined by a dependency" do
      generated = MapSet.new(beams(ebin()))

      collisions =
        for path <- :code.get_path(),
            dir = List.to_string(path),
            dir != ebin(),
            beam <- beams(dir),
            beam in generated,
            do: {dir, beam}

      assert collisions == []
    end
  end

  defp ebin, do: Application.app_dir(:googleapis_proto_ex, "ebin")

  # The .beam files, not `Application.spec(app, :modules)`: an incremental
  # build can leave the .app module list stale, and a module missing from it
  # would silently escape both sweeps.
  defp beams(dir) do
    case File.ls(dir) do
      {:ok, files} -> Enum.filter(files, &(Path.extname(&1) == ".beam"))
      # The code path may list directories that were never created.
      {:error, :enoent} -> []
    end
  end

  # The modules a generated message or gRPC service points at. Explicit
  # clauses rather than a comprehension filter: an unexpected shape must crash
  # the test, not be skipped and leave the sweep checking nothing. Enum fields
  # need no sweep: a missing enum module already fails compilation.
  defp referenced_types(mod) do
    Code.ensure_loaded!(mod)

    cond do
      function_exported?(mod, :__message_props__, 0) ->
        Enum.flat_map(mod.__message_props__().field_props, fn
          {_number, %Protobuf.FieldProps{type: message, embedded?: true}} -> [message]
          {_number, %Protobuf.FieldProps{}} -> []
        end)

      function_exported?(mod, :__rpc_calls__, 0) ->
        Enum.flat_map(mod.__rpc_calls__(), fn {_name, {request, _}, {reply, _}, _opts} ->
          [request, reply]
        end)

      true ->
        []
    end
  end

  # A module is "from a dependency" when its source file lives under deps/,
  # and "from this lib" when it lives under this project's lib/.
  defp from_dep?(mod), do: source_dir(mod) =~ ~r{/deps/}
  defp from_lib?(mod), do: not from_dep?(mod)

  defp source_dir(mod) do
    mod.module_info(:compile)[:source] |> to_string()
  end
end
