# Learn Zenox 1.5.1 in 137 programs

Start in the folder containing `learning/`. Read the opening comment, predict the result, run the file and compare the lines marked `# Output:`. Change one input and run it again. For the visitor lesson, enter **Ada**.

~~~sh
zenox run learning/01_basics/01_ticket.znx
~~~

~~~text
Tickets 3 cost 36
~~~

Try changing the fare from 12 to 15. Which part of the formula changes? When you are ready to combine several ideas, open the [eight working applications](../examples/flagships/).

### What you need

- Put Zenox 1.5.1 on PATH. Keep each chapter together, including its signed `leakage.fing` and hidden `.zenox/approvals` files. Start with an unmodified copy. Review the granted capabilities before you run a signed project. No private signing key is included.
- The three lessons in `04_math_science_and_data/files/` create a receipt, recording and Parquet file if absent. Use a fresh exercise folder to repeat them from scratch. The other chapters do not need those files.
- The MCP client starts the neighbouring packing tool over stdio. The Python examples use a local Python 3 installation. Chapter 7 uses the nine official packages shipped with Zenox. Use `zenox pkg install zenox:geo` if your installation lacks the geo package.
- The simulator uses no industrial equipment. The services and boundaries lessons check denial through `znx.audit.denied`. They do not start a VM, load foreign code or connect to the internet. The human review lesson leaves an unsigned request pending.
- To run inline checks and a benchmark, try `zenox test learning/03_safety_and_contracts/15_testing.znx` and `zenox bench learning/03_safety_and_contracts/15_testing.znx`.

### Optional two-process mesh

The normal mesh lesson doubles 21 locally. To test authenticated loopback, copy **only** `06_ai_agents_and_mcp/mesh/06_mesh.znx` into an empty folder outside other projects. Create a fresh `leakage.fing` there with these settings.

~~~toml
[vault]
allow_net = true
allow_fs = "none"
~~~

Run `zenox vault keygen` and `zenox vault sign` there. Keep the generated keys private. In one terminal run `zenox run 06_mesh.znx -- serve 8765`. Within ten seconds run `zenox run 06_mesh.znx -- call 8765` from another terminal in that same folder. The caller prints `42`. The server binds to loopback and authenticates the request. Use synthetic data because this transport does not encrypt it.

## 1. Basics

- [01 ticket](01_basics/01_ticket.znx) — Calculate the total for a family train ticket.
- [02 conversions](01_basics/02_conversions.znx) — Turn a line of text into a reading and a validity flag.
- [03 fallback](01_basics/03_fallback.znx) — Use a missing setting's default while keeping zero.
- [04 validation](01_basics/04_validation.znx) — Reject an empty booking before calculating the total.
- [05 routes](01_basics/05_routes.znx) — Choose a shipping lane in order of urgency.
- [06 reverse](01_basics/06_reverse.znx) — Read the latest three measurements, newest first.
- [07 address](01_basics/07_address.znx) — Unpack a configuration and normalize its host.
- [08 stock](01_basics/08_stock.znx) — Count saleable items without counting a broken box.
- [09 queue](01_basics/09_queue.znx) — Move an urgent ticket to the front and close the last ticket.
- [10 baskets](01_basics/10_baskets.znx) — Compare two shoppers' baskets without duplicate product IDs.
- [11 contact](01_basics/11_contact.znx) — Edit a dictionary and overlay a delivery address.
- [12 countdown](01_basics/12_countdown.znx) — Combine a while loop, repeat and each to build a countdown.
- [13 charges](01_basics/13_charges.znx) — Select billable minutes, double them and total the charge.
- [14 generator](01_basics/14_generator.znx) — Generate one reading per request and keep only high values.
- [15 roster](01_basics/15_roster.znx) — Pair volunteers with shifts and select the second shift.
- [16 labels](01_basics/16_labels.znx) — Normalize a shipping label, then locate its separator.
- [17 inspection](01_basics/17_inspection.znx) — Check an ordered list of unique test scores.
- [18 alphabet](01_basics/18_alphabet.znx) — Create a two-character shelf marker from character codes.
- [19 shipping](01_basics/19_shipping.znx) — Round a diagonal distance and clamp a signed adjustment.
- [20 quantifiers](01_basics/20_quantifiers.znx) — Accept a delivery if every parcel fits and one is urgent.
- [21 recursion](01_basics/21_recursion.znx) — Count possible visit orders for four stops.
- [22 receipt](01_basics/22_receipt.znx) — Number item names and pad a shelf label.
- [23 visitor](01_basics/23_visitor.znx) — Enter Ada at the prompt to reproduce the greeting.
- [24 handoff](01_basics/24_handoff.znx) — Send a single item and check the gate without polling.

## 2. Types and schemas

- [01 device](02_types_and_schemas/01_device.znx) — Require a numeric identifier through two type aliases.
- [02 deduplicate](02_types_and_schemas/02_deduplicate.znx) — Recognize a duplicate delivery by structural equality and hash.
- [03 batch](02_types_and_schemas/03_batch.znx) — Extract the row count from a finished batch.
- [04 payload](02_types_and_schemas/04_payload.znx) — Bind only the matching progress variant.
- [05 migration](02_types_and_schemas/05_migration.znx) — Migrate historical shipment records with a new tracking field.
- [06 observer](02_types_and_schemas/06_observer.znx) — Recompute carton capacity after the number of boxes changes.
- [07 speed](02_types_and_schemas/07_speed.znx) — Derive km/h from kilometres and hours. Keep m/s on a separate axis.
- [08 cash](02_types_and_schemas/08_cash.znx) — Add two shipments in USD without mixing in EUR.
- [09 nullable](02_types_and_schemas/09_nullable.znx) — Default the name on an anonymous request.
- [10 money](02_types_and_schemas/10_money.znx) — Implement pure value operators for integer cents.
- [11 errors](02_types_and_schemas/11_errors.znx) — Propagate a declared error to the package boundary.
- [12 stock codes](02_types_and_schemas/12_stock_codes.znx) — Read a header and store the remaining values in a typed dictionary.

## 3. Safety and contracts

- [01 deny](03_safety_and_contracts/01_deny.znx) — Check that the vault and the local block both forbid outside effects.
- [02 redact](03_safety_and_contracts/02_redact.znx) — Publish a fixed status for a secret instead of its contents.
- [03 privacy](03_safety_and_contracts/03_privacy.znx) — Omit identifying data from the public record.
- [04 bounds](03_safety_and_contracts/04_bounds.znx) — Constrain both the input and output of a discount.
- [05 invariant](03_safety_and_contracts/05_invariant.znx) — Prove a withdrawal cannot create a negative balance.
- [06 delivery](03_safety_and_contracts/06_delivery.znx) — Permit dispatch only after payment.
- [07 customs](03_safety_and_contracts/07_customs.znx) — Use ordered policy rules and inspect their audit trail.
- [08 terms](03_safety_and_contracts/08_terms.znx) — Bind a text clause to a settlement condition.
- [09 restart](03_safety_and_contracts/09_restart.znx) — Recover from a simulated transient read error.
- [10 scratch](03_safety_and_contracts/10_scratch.znx) — Return a scalar from temporary scratch work.
- [11 cleanup](03_safety_and_contracts/11_cleanup.znx) — Close the inner task before the enclosing session.
- [12 backoff](03_safety_and_contracts/12_backoff.znx) — Retry a timeout against a local idempotency key.
- [13 events](03_safety_and_contracts/13_events.znx) — Deliver two events in deterministic order under a time limit.
- [14 sensitive](03_safety_and_contracts/14_sensitive.znx) — Check that a serialised card omits its sensitive field.
- [15 testing](03_safety_and_contracts/15_testing.znx) — Compare compile-time inspection, inline tests and a timed example.
- [16 boundaries](03_safety_and_contracts/16_boundaries.znx) — Verify access denials without executing any of the quoted operations.
- [17 services](03_safety_and_contracts/17_services.znx) — Test a service policy without running a VM, native library or remote job.
- [18 ring zero](03_safety_and_contracts/18_ring_zero.znx) — Forbid network activity and bound memory before processing a batch.
- [19 delegation](03_safety_and_contracts/19_delegation.znx) — Ask the verifier whether a library can synthesize or compile unapproved code.
- [20 parallel](03_safety_and_contracts/20_parallel.znx) — Combine two independent totals and recover from a missing fee.
- [21 authority](03_safety_and_contracts/21_authority.znx) — An untrusted candidate cannot acquire the entry script's authority.

## 4. Math, science and data

- [01 invoice](04_math_science_and_data/01_invoice.znx) — Calculate a bill exactly and compare it with the expected amount.
- [02 fixed](04_math_science_and_data/02_fixed.znx) — Multiply two fixed-point coordinates using a shared scale.
- [03 capacity](04_math_science_and_data/03_capacity.znx) — Detect a counter overflow and compare a saturating counter.
- [04 statistics](04_math_science_and_data/04_statistics.znx) — Compare typical values with an outlier in a batch.
- [05 uncertainty](04_math_science_and_data/05_uncertainty.znx) — Check how an observation changes a prior probability.
- [06 neuron](04_math_science_and_data/06_neuron.znx) — Compare two synthetic input currents against a threshold.
- [07 composition](04_math_science_and_data/07_composition.znx) — Count the fraction of G and C letters in a toy string.
- [08 position](04_math_science_and_data/08_position.znx) — Measure the length of a diagonal in three dimensions.
- [09 algebra](04_math_science_and_data/09_algebra.znx) — Expand a square and evaluate the expanded polynomial.
- [10 schedule](04_math_science_and_data/10_schedule.znx) — Check two scheduling choices and isolate a contradiction.
- [11 inventory](04_math_science_and_data/11_inventory.znx) — Recover quantities from two independent measurements.
- [12 integration](04_math_science_and_data/12_integration.znx) — Compare numerical area and slope for the square function.
- [13 routing](04_math_science_and_data/13_routing.znx) — Find a path across two road segments.
- [14 phasor](04_math_science_and_data/14_phasor.znx) — Compute magnitude and squared magnitude of a phasor.
- [15 tiles](04_math_science_and_data/15_tiles.znx) — Find the largest square tile that covers a rectangle evenly.
- [16 packet](04_math_science_and_data/16_packet.znx) — Encode a four-byte reading in network byte order.
- [17 wire](04_math_science_and_data/17_wire.znx) — Round-trip the sequence number and message length.
- [18 vectors](04_math_science_and_data/18_vectors.znx) — Calculate the weighted total of four sensor readings.
- [19 fulfilment](04_math_science_and_data/19_fulfilment.znx) — Filter a columnar table and pick the highest quantity.
- [20 prediction](04_math_science_and_data/20_prediction.znx) — Fit a line to three points and test its slope.
- [21 stream](04_math_science_and_data/21_stream.znx) — Read the first two lines of this lesson without loading the entire file.
- [22 query](04_math_science_and_data/22_query.znx) — Filter parcels and return the labels of the heavy ones.
- [23 sql](04_math_science_and_data/23_sql.znx) — Bind an apostrophe as data in a static SQL query.
- [24 waves](04_math_science_and_data/24_waves.znx) — Detect peaks above a threshold and compute energy.
- [25 replication](04_math_science_and_data/25_replication.znx) — Combine offline counts and ignore a replayed merge.
- [26 smoothing](04_math_science_and_data/26_smoothing.znx) — Flag an unusual reading against the rest of its batch.
- [27 geofence](04_math_science_and_data/27_geofence.znx) — Check a delivery point against a triangular zone.
- [28 feedback](04_math_science_and_data/28_feedback.znx) — Limit a simulated actuator to its permitted range.
- [29 quantum](04_math_science_and_data/29_quantum.znx) — Build a two-qubit circuit and inspect its portable export.
- [30 logic](04_math_science_and_data/30_logic.znx) — Simulate an enabled switch and export its gate.
- [31 dashboard](04_math_science_and_data/31_dashboard.znx) — Create a tiny vector indicator and an accessible label.
- [32 audio](04_math_science_and_data/32_audio.znx) — Synthesize a short alert in memory and inspect its WAV header length.
- [33 entities](04_math_science_and_data/33_entities.znx) — Find all simulated objects with a mass component.
- [34 dimensions](04_math_science_and_data/34_dimensions.znx) — Subtract two weights of the same dimension.
- [35 timestamp](04_math_science_and_data/35_timestamp.znx) — Measure elapsed time without assuming a clock resolution.
- [36 metadata](04_math_science_and_data/36_metadata.znx) — Extract an order ID from a normalized JSON field.
- [37 columnar](04_math_science_and_data/files/37_columnar.znx) — Write two daily counts once, then read them on every run.
- [38 replay](04_math_science_and_data/files/38_replay.znx) — Record and inspect a single non-sensitive calculation in this lesson folder.
- [39 receipt io](04_math_science_and_data/files/39_receipt_io.znx) — Create a small receipt without overwriting an existing file.

## 5. Cryptography, vaults and reasoning

- [01 range](05_cryptography_and_vaults/01_range.znx) — Prove a synthetic amount falls within the agreed bounds.
- [02 membership](05_cryptography_and_vaults/02_membership.znx) — Check membership against a specific commitment set.
- [03 journal](05_cryptography_and_vaults/03_journal.znx) — Reconcile bank and sales balances in integer minor units.
- [04 envelope](05_cryptography_and_vaults/04_envelope.znx) — Recover a sealed message without printing either key.
- [05 approvals](05_cryptography_and_vaults/05_approvals.znx) — Authorize exactly one example amount using two detached signatures.
- [06 attest](05_cryptography_and_vaults/06_attest.znx) — Inspect the software provider and round-trip a synthetic record.
- [07 local index](05_cryptography_and_vaults/07_local_index.znx) — Retrieve a stored policy without network access.
- [08 evidence](05_cryptography_and_vaults/08_evidence.znx) — Measure whether an answer is grounded in a supplied source.
- [09 forecast](05_cryptography_and_vaults/09_forecast.znx) — Score a safe rollout while checking three temporal conditions.
- [10 agreement](05_cryptography_and_vaults/10_agreement.znx) — Ask four workers to vote on a common release lane.
- [11 snapshots](05_cryptography_and_vaults/11_snapshots.znx) — Merge two snapshots of a counter, then restore it.
- [12 qualified](05_cryptography_and_vaults/12_qualified.znx) — Combine a scored simulation with votes and a snapshot.

## 6. AI agents and MCP

- [01 tools](06_ai_agents_and_mcp/01_tools.znx) — Expose a typed tool with zenox mcp serve 01_tools.znx or run it directly.
- [02 client](06_ai_agents_and_mcp/02_client.znx) — Call the neighbouring tool over MCP stdio and audit its answer.
- [03 decompose](06_ai_agents_and_mcp/03_decompose.znx) — Turn a delivery task into two primitive actions.
- [04 search](06_ai_agents_and_mcp/04_search.znx) — Find a short route and select a high-value first move.
- [05 simulator](06_ai_agents_and_mcp/05_simulator.znx) — Send a simulated production count and read two registers.
- [06 mesh](06_ai_agents_and_mcp/mesh/06_mesh.znx) — Run locally by default. See the index to try the signed two-process path.
- [07 interop](06_ai_agents_and_mcp/07_interop.znx) — Calculate distance in an isolated Python worker and use a Zenox response.
- [08 agent](06_ai_agents_and_mcp/08_agent.znx) — Have a deterministic local agent choose a typed billing tool.
- [09 rules](06_ai_agents_and_mcp/09_rules.znx) — Use a weighted fact and a rule to infer availability.
- [10 causes](06_ai_agents_and_mcp/10_causes.znx) — Use an intervention and validate a refreshed belief.
- [11 candidate](06_ai_agents_and_mcp/11_candidate.znx) — Compare two tiny proposals against two test cases.
- [12 actors](06_ai_agents_and_mcp/12_actors.znx) — Serialize updates to a shared tally using a local actor.
- [13 queue](06_ai_agents_and_mcp/13_queue.znx) — Collect the first completed job from a bounded channel.
- [14 reactive](06_ai_agents_and_mcp/14_reactive.znx) — Recompute a derived value after updating a signal.
- [15 cancellation](06_ai_agents_and_mcp/15_cancellation.znx) — Stop a batch cooperatively and publish its progress.
- [16 offline prompt](06_ai_agents_and_mcp/16_offline_prompt.znx) — Extract a city with the local deterministic provider.
- [17 environment](06_ai_agents_and_mcp/17_environment.znx) — Use an optional environment override without revealing its value.
- [18 dynamic python](06_ai_agents_and_mcp/18_dynamic_python.znx) — Resolve an approved Python module by name.
- [19 human review](06_ai_agents_and_mcp/19_human_review.znx) — Keep a draft on hold when the reviewer has supplied no authenticated approval.
- [20 accessible view](06_ai_agents_and_mcp/20_accessible_view.znx) — Reflect the state of a queue in an accessible interface.

## 7. Official libraries

- [01 geo](07_official_libraries/01_geo.znx) — Check a route against a service zone and print its location code.
- [02 timeseries](07_official_libraries/02_timeseries.znx) — Flag a sudden rise in demand and forecast the next two points.
- [03 signal](07_official_libraries/03_signal.znx) — Find a pulse and compare its RMS with a reference signal.
- [04 control](07_official_libraries/04_control.znx) — Apply a bounded correction in a simulated temperature loop.
- [05 crdt](07_official_libraries/05_crdt.znx) — Combine counts from two stores and tolerate a duplicate message.
- [06 ledger](07_official_libraries/06_ledger.znx) — Write a balanced journal entry and verify the hash chain.
- [07 json schema](07_official_libraries/07_json_schema.znx) — Reject a shipment with a missing quantity.
- [08 csv kit](07_official_libraries/08_csv_kit.znx) — Read a quoted delivery address without splitting its internal comma.
- [09 http mock](07_official_libraries/09_http_mock.znx) — Test the success and missing paths without opening a socket.
