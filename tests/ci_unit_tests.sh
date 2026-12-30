#!/usr/bin/env bash
# The unit tests that need neither a GPU nor a model file, for the Linux CI job
# (.github/workflows/linux.yml). Run it from the repo root after `blood pkg fetch`.
#
# The list is per test, not per file, because most test files mix pure cases with cases that open
# models/*.gguf or a GPU. `--exact` makes every -k an exact test name, so a rename shows up here as
# a picked count below 81 instead of silently running something else.
#
# Excluded whole: src/model_tests.blood, src/graph_tests.blood, src/scheduler_tests.blood,
# src/metal_tests.blood, src/kvblock_tests.blood. Excluded single tests: the 4 kvstore tests that
# build a graph, every test that reads a model header or tokenizer, and every server test that opens
# an Engine or a Host. To re-derive the list: `blood test src server --list`, then drop every test
# whose body has `models/`, `.from_file(`, `.from_json(`, `read_head_file`, `host_1b`, `Engine.open`,
# `InkModel.open`, `Gpu.open`, `GpuSys`, or `Graph.open`. A test that slips through fails with
# bcpp.GpuError, not with a wrong answer, which is how the one that did was found.
set -uo pipefail
if [ ! -e models ]; then echo "note: no models/ directory, as in CI"; fi
exec blood test src server --exact \
-k 'bcpp.BPE discards the pair starting at a removed byte'  \
-k 'bcpp.BPE handles run remainders and inert input around power-of-two lengths'  \
-k 'bcpp.BPE preserves leftmost ties and refreshes both neighbors in one long piece'  \
-k 'bcpp.BPE refreshes the predecessor after two consecutive merges'  \
-k 'bcpp.BPE replaces a stale priority even when the pair still merges'  \
-k 'bcpp.BPE returns the stored ID of a whole piece before considering pairs'  \
-k 'bcpp.BPE uses byte offsets for mixed-width letters next to digits'  \
-k 'bcpp.Q and K norms must be there with one F32 per head element'  \
-k 'bcpp.a Qwen3 header gives a split rotation and needs no BOS ID'  \
-k 'bcpp.a banned token is never drawn among 32000 equal winners'  \
-k 'bcpp.a model that adds BOS must name it'  \
-k 'bcpp.a prompt goes on from the tokens that the caches hold'  \
-k 'bcpp.a round checks sure guesses, and doubtful ones only when they are cheap'  \
-k 'bcpp.a safetensors header must cover the data once'  \
-k 'bcpp.a safetensors header with a bad tensor is refused'  \
-k 'bcpp.a scaled Llama without rope_freqs is refused, an unscaled one opens'  \
-k 'bcpp.a snapshot belongs to one model, one text, and one length'  \
-k 'bcpp.a snapshot has all FULL positions, 1,024 SWA positions, and 3 of each convolution'  \
-k 'bcpp.a soft guess stays when its head start covers what it is behind'  \
-k 'bcpp.attention bias, duplicate tensors, and uneven heads are refused'  \
-k 'bcpp.ban rejects an id outside the logits'  \
-k 'bcpp.chat style is detected from the template text'  \
-k 'bcpp.demo_frame stays inside the terminal'  \
-k 'bcpp.demo_layout fits narrow and wide terminals'  \
-k 'bcpp.demo_sanitize drops control codes and keeps text'  \
-k 'bcpp.demo_wrap word-wraps and keeps the last lines'  \
-k 'bcpp.draws with filters follow the probabilities, and depend on the seed and the position alone'  \
-k 'bcpp.effort names have the values of the chat template'  \
-k 'bcpp.few new tokens keep the older convolution history, and a snapshot has only what it needs'  \
-k 'bcpp.filters keep the tokens that the sampler of the other models keeps'  \
-k 'bcpp.guesses stay up to the first wrong one, and the model'"'"'s own token follows'  \
-k 'bcpp.merges may repeat a token ID but not go back'  \
-k 'bcpp.parse_suffixes_json handles escapes and unicode'  \
-k 'bcpp.parse_suffixes_json rejects bad input'  \
-k 'bcpp.qwen3 fim and repo markers are classified as end-of-generation tokens'  \
-k 'bcpp.sampler dist sums to one and respects top k'  \
-k 'bcpp.sampler greedy'  \
-k 'bcpp.sampler min p drops tokens under the floor'  \
-k 'bcpp.sampler penalty counts a repeated token once'  \
-k 'bcpp.sampler plain greedy needs no readback'  \
-k 'bcpp.sampler same seed same tokens'  \
-k 'bcpp.sampler top k breaks ties toward the lower id'  \
-k 'bcpp.sampler top k zero full vocab'  \
-k 'bcpp.sampler top p keeps the token that crosses p'  \
-k 'bcpp.sliding windows and mixtures of experts are refused'  \
-k 'bcpp.soft rounds move the distribution as far as they say'  \
-k 'bcpp.sorting every token ranks the way the heap does'  \
-k 'bcpp.tail_cap rounds the longest suffix plus n up to 64'  \
-k 'bcpp.tekken splits at a change to capitals, and leaves digits and contractions apart'  \
-k 'bcpp.the penalty skips unknown ids and keeps bans'  \
-k 'bcpp.the pre-tokenizer name picks the digit rule, and an unknown one is refused'  \
-k 'bcpp.the sampler rejects empty, NaN, +Inf, and all-banned logits'  \
-k 'bcpp.the speculation flags'  \
-k 'bcpp.the stream decoder holds back a split sequence'  \
-k 'bcpp.the stream decoder replaces bad bytes'  \
-k 'bcpp.the time of a step is learned, and lies between that of its neighbors'  \
-k 'bcpp.unicode tables match known codepoints'  \
-k 'bcpp.user-defined tokens match in text, unused ones do not, and BOS follows the file'  \
-k 'llama_blood_server.Anthropic replies have the documented shape'  \
-k 'llama_blood_server.JSON for templates is laid out like Python'"'"'s'  \
-k 'llama_blood_server.OpenAI replies have the documented shape'  \
-k 'llama_blood_server.a bare reply that is no known call stays text'  \
-k 'llama_blood_server.a bare tool call is parsed at the end of the reply'  \
-k 'llama_blood_server.a group takes only requests whose private part is short'  \
-k 'llama_blood_server.a header check refuses a wrong magic, version, shape, key, or padding'  \
-k 'llama_blood_server.a malformed tagged call comes back as plain text'  \
-k 'llama_blood_server.a prompt goes to the slot it matches, or else to the least recently used one'  \
-k 'llama_blood_server.a reply of Inkling 2 is split at its marker tokens'  \
-k 'llama_blood_server.a save must leave the reserve free'  \
-k 'llama_blood_server.a stop string is found across tokens and its text is not sent'  \
-k 'llama_blood_server.a stop string of several bytes per character is safe'  \
-k 'llama_blood_server.a tagged tool call is held back and parsed'  \
-k 'llama_blood_server.block keys chain over the model and every earlier token'  \
-k 'llama_blood_server.context_room caps replies at trained context and rejects full prompts'  \
-k 'llama_blood_server.identical prompts keep one private token each'  \
-k 'llama_blood_server.model ids differ by file digest, length, and cache version'  \
-k 'llama_blood_server.model ids omit the directory on Windows and Unix'  \
-k 'llama_blood_server.text that only looked like a stop string is sent'  \
-k 'llama_blood_server.the digest covers the key and the data'  \
-k 'llama_blood_server.the earliest of several stop strings wins'  \
-k 'llama_blood_server.thinking is a part of its own in both APIs'  \
  "$@"
