# Roadmap / Roteiro

## Phase 0 — Community project
- [x] Document goals, restrictions, licensing and contribution workflow
- [x] Publish standalone HLSL proof-of-concept source and DXC compilation helper
- [ ] Independent maintainer validation on AMD Polaris hardware

## Phase 1 — Reference renderer
- [ ] Minimal D3D12 host that creates UAV/SRV resources and runs compute generation
- [ ] Explicit UAV-to-SRV and copy/readback synchronization
- [ ] Draw VSDirect and VSGenerated into independent RT/depth resources
- [ ] Compare pixels and depth with exact format/bounds documented
- [ ] Repeat validation on RX 550, RX 580 and newer RDNA GPUs

## Phase 2 — Robust graphics infrastructure
- [ ] Typed resource lifetime and descriptor allocation
- [ ] GPU memory budget reporting and telemetry without private data
- [ ] Controlled upload queues and texture residency stress tests
- [ ] Independent geometry tests with multiple primitives, materials, depth and cameras

## Phase 3 — Translation research (not yet implemented)
- [ ] Document the required Mesh Shader execution semantics
- [ ] Verify output vertex/index handling, payloads, barriers and workgroup behavior
- [ ] Develop feature-gated translation experiments under independent workloads
- [ ] Reject unsupported semantic cases explicitly rather than silently dropping draws
- [ ] Validate output equivalence and measure costs

## Evidence requirements
All contributions should distinguish compilable code, synthetic pass/fail, real device tests and claims about commercial applications. A working triangle is **not** evidence of a general Mesh Shader translator. No universal FPS or application compatibility promises.

Follow-up tasks: label Issues, track releases/changelogs, publish independent benchmark methodology.
