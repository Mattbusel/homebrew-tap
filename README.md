# Mattbusel Homebrew tap

Prebuilt command-line tools by [Matt Busel](https://github.com/Mattbusel), installed with Homebrew on macOS and Linux.

```sh
brew install mattbusel/tap/<tool>
```

Each formula downloads a checksum-verified release binary from the tool's GitHub Releases page. Formulas live in `Formula/`.

## Linux x86-64 tools

These commands run locally without a Rust installation or API key. These six formulas use Linux release binaries built on Ubuntu 22.04.

| Command and examples | Use case | Install |
| --- | --- | --- |
| [receiver-qa](https://github.com/Mattbusel/remoteid#readme) | Check Remote ID receiver alerts against labeled PCAP files | `brew install mattbusel/tap/receiver-qa` |
| [klv-regression](https://github.com/Mattbusel/misb#readme) | Detect packet loss and metadata regressions in MISB ST 0601 streams | `brew install mattbusel/tap/klv-regression` |
| [chargeback](https://github.com/Mattbusel/llm-prices#readme) | Allocate token costs by customer, model and negotiated discount | `brew install mattbusel/tap/chargeback` |
| [retry-trace](https://github.com/Mattbusel/tokio-prompt-orchestrator#readme) | Replay provider outages against a shared LLM retry budget | `brew install mattbusel/tap/retry-trace` |
| [vj-loop](https://github.com/Mattbusel/proof-engine#readme) | Render a seamless Lorenz orbit as a sequence of PPM frames | `brew install mattbusel/tap/vj-loop` |
| [confidence-diff](https://github.com/Mattbusel/Every-Other-Token#readme) | Compare OpenAI logprobs across two sets of prompt responses | `brew install mattbusel/tap/confidence-diff` |
