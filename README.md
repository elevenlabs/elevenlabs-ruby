# ElevenLabs Ruby Library

![LOGO](https://github.com/elevenlabs/elevenlabs-python/assets/12028621/21267d89-5e82-4e7e-9c81-caf30b237683)

[![fern shield](https://img.shields.io/badge/%F0%9F%8C%BF-SDK%20generated%20by%20Fern-brightgreen)](https://buildwithfern.com/?utm_source=fern-elevenlabs/elevenlabs-ruby/readme)
[![Discord](https://badgen.net/badge/black/ElevenLabs/icon?icon=discord&label)](https://discord.gg/elevenlabs)
[![Twitter](https://badgen.net/badge/black/elevenlabsio/icon?icon=twitter&label)](https://twitter.com/elevenlabsio)
[![gem version](https://img.shields.io/gem/v/elevenlabs-ruby-sdk)](https://rubygems.org/gems/elevenlabs-ruby-sdk)

The official Ruby SDK for [ElevenLabs](https://elevenlabs.io/). ElevenLabs brings the most compelling, rich and lifelike voices to creators and developers in just a few lines of code.

## 📖 API & Docs

Check out the [HTTP API documentation](https://elevenlabs.io/docs/api-reference). A full reference for this library is available [here](./reference.md).

## Requirements

This SDK requires Ruby `>= 3.3`.

## Install

```sh
gem install elevenlabs-ruby-sdk
```

Or add it to your `Gemfile`:

```ruby
gem "elevenlabs-ruby-sdk"
```

## Usage

### Main Models

1. **Eleven v4** (`eleven_v4`)
    - Highest quality and most expressive speech, with reliable voice cloning across long generations
    - 90+ languages with consistent voice quality across language switches
    - Up to 10,000 characters (~10 minutes of audio) per request
    - Used via the [Text to Dialogue API](https://elevenlabs.io/docs/api-reference/text-to-dialogue/convert)

2. **Eleven v4 Turbo** (`eleven_v4_turbo`)
    - State-of-the-art real-time speech, with a median latency of ~100ms
    - 90+ languages
    - Ideal for voice agents and other latency-sensitive use cases

3. **Eleven Multilingual v2** (`eleven_multilingual_v2`)
    - Excels in stability, language diversity, and accent accuracy
    - The most stable choice for long-form Text to Speech
    - Supports 29 languages

4. **Eleven Flash v2.5** (`eleven_flash_v2_5`)
    - Ultra-low latency and lowest cost
    - Supports 32 languages

For more detailed information about these models and others, visit the [ElevenLabs Models documentation](https://elevenlabs.io/docs/models).

Instantiate and use the client with the following:

```ruby
require "elevenlabs"

# Reads the API key from the ELEVENLABS_API_KEY environment variable.
# Pass it explicitly with Elevenlabs::Client.new(api_key: "YOUR_API_KEY") if you prefer.
client = Elevenlabs::Client.new

audio = client.text_to_speech.convert(
  voice_id: "JBFqnCBsd6RMkjVDRZzb",
  text: "The first move is what sets everything in motion.",
  model_id: "eleven_multilingual_v2",
  output_format: "mp3_44100_128"
)

# The response is a lazy stream. `read` returns the whole body in one call.
File.binwrite("output.mp3", audio.read)
```

### Text to Dialogue (Eleven v4)

Eleven v4 and Eleven v4 Turbo are served through the Text to Dialogue API, which turns a list of speaker turns into a single expressive audio stream.

```ruby
audio = client.text_to_dialogue.convert(
  model_id: "eleven_v4",
  output_format: "mp3_44100_128",
  inputs: [
    Elevenlabs::Types::DialogueInput.new(text: "[giggling] Knock knock", voice_id: "JBFqnCBsd6RMkjVDRZzb"),
    Elevenlabs::Types::DialogueInput.new(text: "[curious] Who is there?", voice_id: "Aw4FAjKCGjjNkVhN1Xmq")
  ]
)

# Write each chunk as it arrives.
File.open("dialogue.mp3", "wb") do |file|
  audio.each { |chunk| file.write(chunk) }
end
```

## Voices

List all your available voices with `search`.

```ruby
response = client.voices.search
response.voices.each do |voice|
  puts voice.name
end
```

For information about the structure of the voices output, please refer to the [official ElevenLabs API documentation for Get Voices](https://elevenlabs.io/docs/api-reference/get-voices).

## Streaming

Stream audio in real-time, as it's being generated. `convert` and `stream` both return a lazy,
single-use `Enumerator` of binary chunks: the request is sent on the first iteration and each chunk
is yielded as it arrives, so playback or a file write can start before the server has finished.

```ruby
audio = client.text_to_speech.stream(
  voice_id: "JBFqnCBsd6RMkjVDRZzb",
  text: "This is a... streaming voice.",
  model_id: "eleven_multilingual_v2",
  output_format: "mp3_44100_128"
)

audio.each do |chunk|
  # Process each chunk as it arrives.
  $stdout.write(chunk)
end
```

Iterating the stream a second time raises rather than re-sending the request. Call `read` to get the
whole body as one binary `String` instead, or `to_a` on the first pass to keep the chunks.

## Flows: waiting for a generation

Image, video and text-to-speech generations, and template runs, finish asynchronously: `create`
returns at once and you poll `get` until the `status` is `completed` or `failed`. `create_and_wait`
does both. It takes the same parameters as `create` and returns the finished generation or run.

```ruby
require "elevenlabs"
require "elevenlabs/flows/create_and_wait"

client = Elevenlabs::Client.new

image = client.flows.image.create_and_wait(
  model_id: "gpt-image-2",
  prompt: "A lighthouse at dusk",
  wait_timeout_in_seconds: 300
)
puts image.content_url if image.status.to_s == "completed"

run = client.flows.templates.runs.create_and_wait(template_id: "TEMPLATE_ID", inputs: { "prompt" => "A lighthouse" })
```

`client.flows.video` and `client.flows.text_to_speech` have the same method.

- Between status checks it waits as long as the server's `Retry-After` header asks, never less than
  `min_poll_interval_in_seconds` (default 3, at least 0.5), plus up to 20% jitter.
- `wait_timeout_in_seconds` bounds the whole wait. It defaults to `nil`, which waits indefinitely; `0`
  gives up straight after the create. When it runs out, `Elevenlabs::Flows::FlowsWaitTimeoutError` is
  raised with the `id` (and `template_id` for a run) and the `last_response`. The work keeps running:
  call `get` to keep waiting.
- A `failed` generation or run is returned, not raised. Check `status`.
- `request_options` apply to every request, except `additional_body_parameters`, which only the create
  sends.

This is meant for scripts and quickstarts. In production, pass `webhook` to `create` and handle the
webhook event instead of holding a process open.

## Composing music with metadata

`POST /v1/music/detailed` returns the song's metadata and its audio file in one `multipart/mixed`
response. Require `elevenlabs/music/compose_detailed` and `client.music.compose_detailed` splits it for
you (without it, the method returns the raw multipart body):

```ruby
require "elevenlabs"
require "elevenlabs/music/compose_detailed"

song = client.music.compose_detailed(
  prompt: "Epic orchestral music with dramatic strings and powerful brass",
  music_length_ms: 60_000,
)

puts song.json["song_metadata"]["title"]
File.binwrite(song.filename, song.audio)
```

- `json` is the metadata part as the API sends it: `composition_plan`, `song_metadata` and
  `words_timestamps`.
- `audio` is the audio file's bytes and `filename` the name the API suggests for it.
- `song_id` is set when the request passes `store_for_inpainting: true`.

## Agent tools as code

Require `elevenlabs/agent_tools` to define agent tools as chained Ruby instead of hand-written JSON.
`build` validates the tool and returns the `Elevenlabs::Types::ToolRequestModel` that
`client.agents.tools.create` and `update` accept; `to_json_string` writes the API format the
ElevenLabs CLI keeps in `tool_configs/*.json`.

```ruby
require "elevenlabs"
require "elevenlabs/agent_tools"
include Elevenlabs::AgentTools

get_order = Tool.webhook("get_order", "Look up an order by the number the caller gives")
  .get("https://api.example.com/orders/{order_id}")
  .path_param("order_id", Schema.string.describe("The order number, e.g. A-1042"))
  .query_param("include", Schema.string.constant("items"))
  .header("Authorization", Header.secret("sec_orders_api"))
  .assign("order_status", "order.status")
  .options(response_timeout_secs: 10, pre_tool_speech: "force")

refund = Tool.webhook("issue_refund", "Refund an order the caller asked to return")
  .post("https://api.example.com/refunds")
  .body(
    Schema.object
      .property("order_id", Schema.string.from_variable("order_id"))
      .property("reason", Schema.string.describe("Why the caller wants a refund").choices(%w[damaged late other]))
      .property("note", Schema.string.describe("Anything else the caller said").optional)
  )

transfer = SystemTool.transfer_to_number
  .transfer("Caller asks for billing", Destination.phone("+15551234567"))
  .transfer("Caller asks for a manager", Destination.sip_variable("manager_sip"), transfer_type: "sip_refer")

tool = client.agents.tools.create(**get_order.build.to_h)
File.write("tool_configs/issue_refund.json", refund.to_json_string)
```

- `Tool.client(name, description)` builds a client tool, with `param(name, schema)` for its parameters.
  `SystemTool.end_call`, `skip_turn`, `language_detection`, `play_keypad_touch_tone`,
  `voicemail_detection`, `knowledge_base`, `transfer_to_number` and `transfer_to_agent` build system
  tools. `Destination` is the workflow builder's, so both builders take the same destinations.
- Every literal needs exactly one value source: `describe` (the LLM provides it), `from_variable`,
  `constant`, `system_provided` or `omit`. Properties are required unless marked `optional`. Schemas are
  values, so one can be reused across tools.
- Webhook and client tools are created with `tools.create` and attached to an agent by id in
  `prompt.tool_ids`. A system tool's `build_config` is its entry in the agent's `prompt.built_in_tools`.
- `build` raises `Elevenlabs::AgentTools::ToolValidationError` listing every problem at once; each issue
  has a `code`, a `message` and a `path`. Pass `on_warning:` to see warnings.
- `Tool.from_json` loads a tool config (a JSON string or a hash, or a request with a `tool_config` key)
  and `Tool.from_response` the result of `tools.get`, so a tool can be edited and written back. Fields the
  builder doesn't model, and tool types it has no constructor for, round-trip unchanged.

## Agents as code

Require `elevenlabs/agent_builder` to define a whole agent (its settings, its tools and its workflow) in
one place, and push it with `client.agents.push`, which creates or updates the tools and the agent in one
call. `AgentProject` reads and writes the ElevenLabs CLI's project layout, so a repo works with both the
SDK and the CLI.

```ruby
require "elevenlabs"
require "elevenlabs/agent_builder"
include Elevenlabs::AgentBuilder
include Elevenlabs::AgentTools
include Elevenlabs::AgentWorkflows

show_order = Tool.client("show_order", "Show the order card")
  .param("order_id", Schema.string.from_variable("order_id"))

wf = Workflow.new
wf.converse("triage", "Find out what the caller needs")
  .when("Caller gave an order number")
  .tool("lookup", [get_order]) # a Tool object: push fills in its id
  .on_success
  .converse("resolve", "Explain the order status")

agent = Agent.new(
  "Support line",
  prompt: "You are a support agent for Acme.",
  first_message: "Hi, how can I help?",
  tools: [SystemTool.end_call, show_order],
  workflow: wf,
)

result = client.agents.push(agent)          # creates get_order, show_order and the agent
client.agents.push(agent, agent_id: result.agent_id) # later: updates only what changed

project = AgentProject.open(".")            # agents.json, tools.json, agent_configs/, tool_configs/
client.agents.push(agent, project: project) # the project records and reuses the ids
pulled = client.agents.pull("agent_123", project: project)
```

- `push` validates first, so an invalid agent writes nothing. A tool counts as already on the server when
  the project records its id or, without a project, when the agent (`agent_id`) already uses a tool of
  that name. Tools other agents use are never touched. Unchanged tools aren't sent; tools the agent no
  longer uses are reported as `"detached"`, not deleted. `branch_id:` and `version_description:` update a
  branch or describe the new version.
- `push` returns an `AgentPushResult` with `agent_id`, `action` (`"created"` or `"updated"`) and `tools`,
  each tool's `id` and `action` by name. If a request fails partway, it raises `AgentPushError` whose
  `result` lists what was already written; a project opened from a directory is saved even then.
- `tool_ids:` attaches existing tools by id, as they are. `conversation_config:` and `platform_settings:`
  take any other setting, as the generated models or wire-format hashes, merged under the typed options.
- `agent.validate` checks everything that needs no API key, raising `AgentValidationError` (each issue
  has a `code`, a `message` and a `path`). `to_json(tool_ids:)` gives the API-format config and
  `build(tool_ids:)` the generated create request.
- `Agent.from_json(config, tools_by_id:)` loads a CLI `agent_configs/*.json` file. Settings the SDK
  doesn't model are kept and pushed. `pull` loads a live agent the same way, with its webhook and client
  tools as `Tool` objects, and writes it into the project if one is given.
- Project files use the CLI's format (4-space JSON, sorted keys in config files, owner-only permissions).
  Files nothing changed keep their exact text. YAML and TOML configs aren't supported yet and raise
  `AgentProjectError`.

## Environments

This SDK allows you to configure different environments for API requests. It defaults to the production environment.

```ruby
client = Elevenlabs::Client.new(
  base_url: Elevenlabs::Environment::PRODUCTION_US
)
```

Available environments:
- `Elevenlabs::Environment::PRODUCTION`
- `Elevenlabs::Environment::PRODUCTION_US`
- `Elevenlabs::Environment::PRODUCTION_EU`
- `Elevenlabs::Environment::PRODUCTION_INDIA`
- `Elevenlabs::Environment::PRODUCTION_SINGAPORE`

## Workload identity federation

Instead of storing an API key, a workload running on GitHub Actions, AWS, Google Cloud, Azure or Kubernetes can
exchange its own identity token for a short-lived ElevenLabs access token. Set up a workload identity pool for the
API key first, then pass the pool, the API key's resource name and a token source:

```ruby
require 'elevenlabs'
require 'elevenlabs/workload_identity'

client = Elevenlabs::Client.new(
  workload_identity: Elevenlabs::WorkloadIdentity::Credentials.new(
    pool: 'urn:elevenlabs-xi:workload_identity_federation:<pool id>',
    resource: 'urn:elevenlabs-xi:api_key:<api key id>',
    token_source: Elevenlabs::WorkloadIdentity::TokenSources.github_actions,
  ),
)
```

Workload identity isn't loaded by `require 'elevenlabs'`; require `elevenlabs/workload_identity` once, before
creating clients. The client exchanges the source token on first use, caches the access token in memory (shared by
all threads using the client) and refreshes it before it expires. It sends `Authorization: Bearer <token>`, never
`xi-api-key`, and only to the client's `base_url`; any other host, such as a per-call `base_url`, gets no
credential.

Token sources (in `Elevenlabs::WorkloadIdentity::TokenSources`):

- `file(path)` and `file(path, format: 'json', json_field: 'token')`: a token file, read on every exchange, such as a
  Kubernetes projected service account token.
- `env(name)`: an environment variable.
- `github_actions`: the job's OIDC token (needs `permissions: id-token: write`).
- `aws`: STS `GetWebIdentityToken`, signed with the workload's AWS credentials (env keys, ECS or EKS Pod Identity, or
  EC2 instance metadata).
- `gcp`: the attached service account's ID token from the GCE metadata server.
- `azure(client_id: ...)`: a managed identity token from Azure VM IMDS.
- Any object with `#call` that returns the token, such as a lambda: anything else. It gets 10 seconds per call.

Built-in sources request a token for the pool unless you pass `audience:`. Multiple scopes go in one space-separated
`scope:` string and narrow the token to some of the API key's permissions.

The same settings can live in a config file:

```json
{
  "type": "elevenlabs_workload_identity_federation",
  "version": 1,
  "pool": "urn:elevenlabs-xi:workload_identity_federation:<pool id>",
  "resource": "urn:elevenlabs-xi:api_key:<api key id>",
  "token_source": { "type": "file", "path": "/var/run/secrets/tokens/elevenlabs" }
}
```

Load it with `Elevenlabs::WorkloadIdentity::Credentials.from_file(path)`, or set `ELEVENLABS_WIF_CONFIG` to its path
and create the client without credentials. An `api_key:` or `ELEVENLABS_API_KEY` takes precedence over
`ELEVENLABS_WIF_CONFIG`; passing both `api_key:` and `workload_identity:` is an error. A relative `path` is resolved
against the config file's directory. The other `token_source` types are `env` (`name`), `github_actions`, `aws`,
`gcp` and `azure` (each with an optional `audience`; `azure` also takes `client_id`).

Failures raise `Elevenlabs::WorkloadIdentity::Error` (an `Elevenlabs::Errors::ApiError`); branch on `category`, never
on the message: `config_invalid`, `source_token_unavailable`, `exchange_rejected`, `exchange_unavailable` or
`token_rejected`. Pass a `logger:` (such as a `Logger`) to the client to see which credentials it uses and when it
exchanges. The SDK's own requests for workload identity never follow redirects; the metadata servers are always
reached without a proxy.

## Exception Handling

When the API returns a non-success status code (4xx or 5xx), the SDK raises a subclass of
`Elevenlabs::Errors::ResponseError`. The HTTP status code is available via `#code` and the raw
response body via `#body`. Specific status codes raise named subclasses (for example
`Elevenlabs::Errors::NotFoundError` for a 404), so you can rescue the one you care about.

```ruby
begin
  client.text_to_speech.convert(...)
rescue Elevenlabs::Errors::NotFoundError => e
  # Handle a 404 specifically.
rescue Elevenlabs::Errors::ResponseError => e
  puts "API error occurred: #{e.message}"
  puts "Status code: #{e.code}"
  puts "Response body: #{e.body}"
  # Optionally, re-raise the exception or handle accordingly.
end
```

## Advanced

### Retries

The SDK is instrumented with automatic retries with exponential backoff. A request will be retried as
long as the request is deemed retryable and the number of retry attempts has not grown larger than the
configured retry limit (default: 2).

A request is deemed retryable when any of the following HTTP status codes is returned:

- [408](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/408) (Timeout)
- [429](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/429) (Too Many Requests)
- [5XX](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status#server_error_responses) (Internal Server Error)

Configure the limit on the client:

```ruby
client = Elevenlabs::Client.new(max_retries: 3)
```

### Timeouts

The open, read and write timeout defaults to 60 seconds. Set it on the client, or per call:

```ruby
client = Elevenlabs::Client.new(timeout: 10)
client.text_to_speech.convert(..., request_options: { timeout: 2.5 })
```

A request that exhausts its retries after timing out raises `Elevenlabs::Errors::TimeoutError`, and
one that never reached the server at all — refused connection, unresolvable host, failed TLS
handshake — raises `Elevenlabs::Errors::ConnectionError`. Both are subclasses of
`Elevenlabs::Errors::ApiError`, carry no status code (there was no response), and keep the underlying
transport exception on `#cause`.

### Plain HTTP

Requests to a plain `http://` URL are refused unless the host is `localhost`, so credentials are
never sent unencrypted by mistake. To reach a trusted http-only host, such as an internal proxy, opt
in on the client:

```ruby
client = Elevenlabs::Client.new(
  base_url: "http://proxy.internal:8080",
  allow_insecure_http: true
)
```

### Per-request Options

Every method accepts a `request_options:` hash to override behavior for a single call — a different
base URL, additional headers, or additional query parameters:

```ruby
client.text_to_speech.convert(
  ...,
  request_options: {
    base_url: "https://staging.example.com",
    timeout: 5,
    additional_headers: { "X-Custom-Header" => "value" },
    additional_query_parameters: { "trace" => "true" }
  }
)
```

### WebSockets

`client.dubbing.live(...)` opens a connection and returns a `DubbingSocket`. Send with its typed
methods (or `send`), iterate the socket to read messages until the server closes it, and call `close`
when done. Passing a block connects the socket, yields it, and closes it automatically when the block
returns:

```ruby
client.dubbing.live(target_language: "es", source_language: "en") do |socket|
  socket.send_publish(...)
  socket.each do |message|
    # Handle each message.
  end
end
```

The SDK has one socket per channel:

- `client.dubbing.live` returns a `DubbingSocket`
- `client.text_to_speech.realtime` returns a `TextToSpeechSocket`
- `client.text_to_dialogue.realtime` returns a `TextToDialogueSocket`
- `client.speech_to_text.realtime` returns a `SpeechToTextSocket`
- `client.speech_engine.upstream` returns a `SpeechEngineSocket`
- `client.text_to_dialogue_multi_context.realtime` returns a `TextToDialogueMultiContextSocket`
- `client.text_to_speech_multi_context.realtime` returns a `TextToSpeechMultiContextSocket`
- `client.translation.realtime` returns a `TranslationSocket`

Reading blocks the thread, so run sockets in a CLI worker or a background thread, not inside a web
request.

#### Bounding a blocking read

With no `timeout`, `each` and `recv` wait for the next message until the connection closes, so they
can hang on a server that goes quiet. Pass `timeout:` (seconds) to `recv` to give a read a deadline;
it returns `nil` when the timeout passes or the connection closes, and the connection stays usable:

```ruby
socket = client.dubbing.live(target_language: "es", source_language: "en")
begin
  while (message = socket.recv(timeout: 5))
    # Handle each message.
  end
ensure
  socket.close
end
```

## Languages Supported

Explore [all models & languages](https://elevenlabs.io/docs/models).

## Contributing

While we value open-source contributions to this SDK, this library is generated programmatically.
Additions made directly to this library would have to be moved over to our generation code,
otherwise they would be overwritten upon the next generated release. Feel free to open a PR as
a proof of concept, but know that we will not be able to merge it as-is. We suggest opening
an issue first to discuss with us!

On the other hand, contributions to the README are always very welcome!
