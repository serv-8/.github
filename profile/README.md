# Serv8 - IT Service Management, Executed by Accountable Agents

**Open-source IT service management where AI agents do the routine work and a named human stays accountable.**

[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](https://github.com/serv-8/serv8/blob/main/LICENSE)
[![Website](https://img.shields.io/badge/website-serv.sentin8.dev-1a73e8.svg)](https://serv.sentin8.dev)

**Built on [Sentin8](https://sentin8.dev), which is [OpenID Certified](https://sentin8.dev/certification)** - the platform underneath this vertical is certified by the OpenID Foundation.

Serv8 is the IT service management vertical of the Sentin8 platform. It implements the fourteen FitSM processes - service portfolio, service level, reporting, availability and continuity, capacity, customer relationship, supplier, incident and service request, problem, configuration, change, release, information security, and continual improvement - as independent services.

The vertical's distinguishing property is not that agents do the work. It is that every agent is bound to a **named human process owner**. An agent proposes, correlates, drafts, and executes within a declared autonomy level; a human owns the process, approves the risky step, and remains accountable for the outcome.

## Infrastructure independence

**Sentin8** and its verticals redefine infrastructure independence by delivering massive scale directly onto bare-metal, private cloud, and all major public cloud environments - including **AWS, GCP, and Azure**. Engineered to bypass the complexity and overhead of Kubernetes or heavy service meshes, Sentin8 features native auto-scaling and self-healing capabilities built directly into its core with **minimal to no external dependencies**. It is purpose-built for ultra-low latency and maximum efficiency, proven in testing to power real-time services with a blistering throughput of 5,000,000 transactions per second (TPS). With Sentin8, you get cloud-native resilience and elite performance, stripped of the operational tax.

Architected for ultimate versatility, Sentin8 is being designed and tested to power infrastructure across the entire business spectrum, from **Tier 1 global enterprises to fast-growing startups**. Whether you are managing massive legacy workloads at the highest enterprise scale or launching a lean, high-velocity application from a garage, Sentin8 provides the exact same battle-tested reliability and performance to match your operational needs.

> **A note on our history.** If you found your way here looking for **PRIME** - `authPrime`, `exchangePRIME`, and family - you're in the right place. Those projects are this one: our open-source work is now rebranded to **Sentin8** (this vertical is **Serv8**) to avoid confusion with other brand names and products. At the same time we left our self-hosted **Apache SVN** behind and moved everything to GitHub. The lineage goes back further than you might expect - here's a fun LinkedIn read from 2017, when the platform was still called PRIME and still lived on SVN: [Advanced Hybrid Securities Exchange](https://www.linkedin.com/pulse/advanced-hybrid-securities-exchange-hamid-jahanzad/).

## Why this vertical exists

**Process tooling is not machine-readable.** Conventional ITSM suites store tickets, assets, and SLAs in a schema optimised for forms. An agent cannot reason over "which service does this ticket belong to, what SLA covers it, which CIs does it depend on, who approved the last change to those CIs" without a purpose-built join for each question. Serv8 puts the catalogue, the contracts, the CMDB graph, and the change history in one queryable domain with a stable public API and an MCP surface.

**Automation without accountability cannot ship.** An agent that closes tickets, rotates credentials, or approves a production change without a named human in the chain cannot pass an audit. Serv8 therefore models the owner, the executor, the autonomy level, and the approval record as first-class data - not as a checkbox on a workflow definition.

**The platform already provides the hard parts.** Identity, least-privilege machine credentials, tamper-evident audit, durable event delivery, workflow orchestration, scheduling, and human-approval state all exist in the Sentin8 plane. Serv8 does not reimplement any of them; it contributes the ITSM domain model and the process bindings.

## Services

| Service | Plane | What it does |
|---|---|---|
| **[Serv8:Agent](https://github.com/serv-8/serv8-agent)** | Governance | Process ownership and the owner chain, agent bindings, the four-rung autonomy ladder, and the gate ledger every domain service consults before an agent writes |
| **[Serv8:Catalog](https://github.com/serv-8/serv8-catalog)** | Definition | The service register and its forward-only lifecycle, commitments (SLA/OLA/UC) and the targets that carry time values, escalation rule sets, shared calendars with an additive iCal import, and the one business-hours calculator every deadline resolves through |
| **[Serv8:Ticket](https://github.com/serv-8/serv8-ticket)** | System of record | Incidents and service requests from any channel: intake, triage, the closed lifecycle, the three clocks (own/update/resolve) computed once and denormalised, and major incidents |
| **[Serv8:Problem](https://github.com/serv-8/serv8-problem)** | System of record | Recurrence clustering over incident embeddings, a promotion guard so only a recorded human decision creates a problem, and the known error database an agent reads at triage |
| **[Serv8:CMDB](https://github.com/serv-8/serv8-cmdb)** | System of record | Configuration items and typed dependency edges, graph traversal producing a blast radius, drift reconciliation, and a quarantine action for the security plane |
| **[Serv8:Change](https://github.com/serv-8/serv8-change)** | Acting on the record | Change assessment against a real blast radius, the approval chain, release units, and deployment verification as declared health checks |
| **[Serv8:SecOps](https://github.com/serv-8/serv8-secops)** | Acting on the record | Security incident intake and correlation, containment actions serialised per case, and revocations that withdraw access afterwards |
| **[Serv8:Supplier](https://github.com/serv-8/serv8-supplier)** | Acting on the record | The supplier register and the underpinning contracts attached to a catalogue item, vendor tickets, customer groups, and post-resolution feedback |
| **[Serv8:Ops](https://github.com/serv-8/serv8-ops)** | Report and improve | Availability targets with recovery objectives, DR tests that cannot pass without evidence, capacity trend fitting, breach-risk scoring per metric, and standard reports |
| **[Serv8:CSI](https://github.com/serv-8/serv8-csi)** | Report and improve | Improvement entries that need a named owner and an expected benefit, optimisation findings, and realised return on completion |
| **[Serv8:MCP](https://github.com/serv-8/serv8-mcp)** | Surface | The fleet's operations exposed as Model Context Protocol tools, each call forwarded to the owning service with the caller's own credential |

## The autonomy ladder

An agent's authority is a position on a four-rung ladder, and the position is earned.

| Level | What it may do |
|---|---|
| `shadow` | Read and recommend. No write scope is granted. |
| `advise` | Read, and make its advice visible to the owner. Still no write. |
| `execute_gated` | Write, but every write waits for a recorded human decision. |
| `execute_auto` | Write without a per-action approval, within its declared bounds. |

A new binding is created at `shadow`. Every promotion moves exactly one rung, requires an evidence reference, and is the process owner's decision. Demotion may move any number of rungs downward and needs no evidence - reducing authority is never the risky direction.

## Key Invariants

- **A process cannot have a binding without an owner** - enforced by a database trigger and by the write path, so no code path can create an unowned delegation
- **An owner is never a machine workload** - a subject that authenticates only as a machine is refused, because a synthetic identity cannot be accountable or escalated to
- **Autonomy is earned one rung at a time** - a multi-level jump and an evidence-free promotion are both refused; no path skips a step
- **Fail closed** - a missing binding, a missing owner, and an absent confidence all resolve to deny or park, never to allow
- **The gate ledger is append-only** - the claim fields are the only mutable columns and they move forward only; a decided gate cannot be decided twice
- **One clock, one calculator** - every deadline in the vertical resolves through the catalogue's business-hours calculator, so two answers to one question cannot diverge

## Platform Dependencies

Serv8 depends on these Sentin8 platform services for cross-cutting concerns:

| Platform Service | What Serv8 gets from it | Dependency direction |
|---|---|---|
| **[Sentin8:Acme](https://github.com/Sentin8/sentin8-acme)** | Root CA and workload certificates for every service identity | serv8 → acme (cert issuance) |
| **[Sentin8:Auth](https://github.com/Sentin8/sentin8-auth)** | Identity, sign-in, OAuth/OIDC tokens, JWKS, M2M credentials | serv8 → Auth (verification + M2M identity) |
| **[Sentin8:Proxy](https://github.com/Sentin8/sentin8-proxy)** | TLS termination, hostname→instance resolution, request-context injection | serv8 ← Proxy (single ingress) |
| **[Sentin8:BFF](https://github.com/Sentin8/sentin8-bff)** | Client token custody, proxy, delegation gateway, tenant resolution | serv8 ← BFF (user tokens proxied to services) |
| **[Sentin8:Bus](https://github.com/Sentin8/sentin8-bus)** | Durable event transport, outbox relay, consumer groups, DLQ | serv8 → Bus (produce + consume domain events) |
| **[Sentin8:DB](https://github.com/Sentin8/sentin8-db)** | PostgreSQL connection pooling with certificate identity, RLS enforcement | serv8 → DB (service-specific schemas) |
| **[Sentin8:Flow](https://github.com/Sentin8/sentin8-flow)** | Multi-step workflow orchestration (retries, wait states, idempotency) | serv8 → Flow (approval chains) |
| **[Sentin8:Cron](https://github.com/Sentin8/sentin8-cron)** | Recurring job scheduling | serv8 → Cron (deadline scans, capacity forecast, reconciliation) |
| **[Sentin8:Func](https://github.com/Sentin8/sentin8-func)** | Tenant-authored hook execution | serv8 ← Func (proxy-back handlers) |
| **[Sentin8:Storage](https://github.com/Sentin8/sentin8-storage)** | Object and file storage | serv8 → Storage (attachments, evidence) |
| **[Sentin8:Stat](https://github.com/Sentin8/sentin8-stat)** | Business metrics aggregation and telemetry | serv8 → Stat (event ingestion) |
| **[Sentin8:Secrets](https://github.com/Sentin8/sentin8-secrets)** | Credential storage by reference | serv8 → Secrets (provider references, never credential material) |
| **[Sentin8:Sys](https://github.com/Sentin8/sentin8-sys)** | Organization/environment lifecycle, service enablement events | serv8 ← Sys (env-init triggers) |
| **[Sentin8:AI](https://github.com/Sentin8/sentin8-ai)** | Inference for embedding and correlation | serv8 → AI (incident embedding, clustering) |

## Flutter Apps

| App | What it does |
|---|---|
| [`serv8-portal`](https://github.com/serv-8/serv8-portal) | Self-service portal: the caller-facing intake for incidents, requests and approvals |
| [`serv8-desk`](https://github.com/serv-8/serv8-desk) | Service-desk console: queue working, triage, and the operator's day-to-day record |
| [`serv8-board`](https://github.com/serv-8/serv8-board) | Board view: process ownership, the autonomy ladder, and the tasks awaiting a named human decision |
| [`serv8-approvals`](https://github.com/serv-8/serv8-approvals) | Approvals surface: the recorded human decision every gated write waits on |
| [`serv8-admin`](https://github.com/serv-8/serv8-admin) | Vertical admin console (SDUI) |

## Repositories

| Repository | Contents |
|---|---|
| [`serv8`](https://github.com/serv-8/serv8) | Group documentation, the registration contract, the fleet checks |
| [`serv8-sdk`](https://github.com/serv-8/serv8-sdk) | The `serv8` facade, the contract crates, and the form-time validation plane |
| [`serv8-site`](https://github.com/serv-8/serv8-site) | The public website at [serv.sentin8.dev](https://serv.sentin8.dev) |
| [`serv8-e2e`](https://github.com/serv-8/serv8-e2e) | End-to-end suite over the UI and the BFF proxy - every service and every app |
| `serv8-agent` … `serv8-mcp` | One repository per service, each self-contained and independently deployable |

---

**Architecture & Design:** serv8 and its underlying concepts were designed by [Hamid Jahanzad](https://www.linkedin.com/in/hamidjahanzad/).
