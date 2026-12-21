# Learn Zenox 1.6.3 in 362 programs

Start in the folder containing `learning/`. Read the opening comment, predict the result, run the file and compare the lines marked `# Output:`. Change one input and run it again. For the visitor and badge input lessons, enter **Ada**.

~~~sh
zenox run learning/01_basics/01_ticket.znx
~~~

~~~text
Tickets 3 cost 36
~~~

Try changing the fare from 12 to 15. Which part of the formula changes? When you are ready to combine several ideas, open the [eight working applications](../examples/flagships/) and [two command-line tools](../software/). Search this page by topic or filename.

### What you need

- Put Zenox 1.6.3 on PATH. Keep each chapter together, including its signed `leakage.fing` and hidden `.zenox/approvals` files. Start with an unmodified copy. Review the granted capabilities before you run a signed project. No private signing key is included.
- The five lessons in `04_math_science_and_data/files/` create a receipt, recording and Parquet file if absent. Use a fresh exercise folder to repeat them from scratch. The other chapters do not need those files.
- The MCP client starts the neighbouring packing tool over stdio. The Python examples use a local Python 3 installation. Chapters 7 and 8 use all 13 official libraries. Follow the [local package setup](../software/README.md) for the four new modules before running these chapters.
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
## Contents

- [Basics](#1-basics) · 50
- [Types and schemas](#2-types-and-schemas) · 32
- [Safety and contracts](#3-safety-and-contracts) · 43
- [Math, science and data](#4-math-science-and-data) · 77
- [Cryptography, vaults and reasoning](#5-cryptography-vaults-and-reasoning) · 29
- [AI agents and MCP](#6-ai-agents-and-mcp) · 42
- [Official libraries](#7-official-libraries) · 35
- [Real-world patterns](#8-real-world-patterns) · 24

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
- [25 shift pay](01_basics/25_shift_pay.znx) — Calculate overtime pay in cents with a fixed threshold.
- [26 catering](01_basics/26_catering.znx) — Round up trays for a reception and count spare portions.
- [27 slug](01_basics/27_slug.znx) — Normalize a title before building a file name.
- [28 sensor defaults](01_basics/28_sensor_defaults.znx) — Keep an explicit zero when substituting missing readings.
- [29 seat map](01_basics/29_seat_map.znx) — Bind a reservation before printing its seat.
- [30 reverse route](01_basics/30_reverse_route.znx) — Build a round trip without repeating the turnaround.
- [31 alternate](01_basics/31_alternate.znx) — Select the right channel from interleaved samples.
- [32 dispatch label](01_basics/32_dispatch_label.znx) — Unpack shipping data and format a tracking label.
- [33 stock alert](01_basics/33_stock_alert.znx) — Route restock requests by remaining units.
- [34 odd jobs](01_basics/34_odd_jobs.znx) — Filter completed work before summing billable hours.
- [35 rollup](01_basics/35_rollup.znx) — Accumulate cart totals with a reducer.
- [36 bag labels](01_basics/36_bag_labels.znx) — Print a numbered packing list with aligned labels.
- [37 volunteers](01_basics/37_volunteers.znx) — Compare rosters to find returning and new helpers.
- [38 cache keys](01_basics/38_cache_keys.znx) — Retire stale entries and overlay new configuration.
- [39 priority desk](01_basics/39_priority_desk.znx) — Prioritize an urgent ticket and cancel the latest request.
- [40 quality gate](01_basics/40_quality_gate.znx) — Require a complete shipment and flag oversized boxes.
- [41 top three](01_basics/41_top_three.znx) — Pick three distinct scores with ties removed.
- [42 alphabet bins](01_basics/42_alphabet_bins.znx) — Convert zero-based shelf slots into human labels.
- [43 shipping weight](01_basics/43_shipping_weight.znx) — Parse a scale display and add packaging weight.
- [44 savings](01_basics/44_savings.znx) — Count full deposits until a savings goal is met.
- [45 stop code](01_basics/45_stop_code.znx) — Ignore idle samples and stop at the shutdown marker.
- [46 page sizes](01_basics/46_page_sizes.znx) — Generate a final short batch without allocating all pages.
- [47 directory](01_basics/47_directory.znx) — Build a lookup from parallel email and badge lists.
- [48 badge input](01_basics/48_badge_input.znx) — Enter Ada to personalize a badge and inspect the input type.
- [49 binary capacity](01_basics/49_binary_capacity.znx) — Count endpoints of a balanced tree using recursion.
- [50 diagonal](01_basics/50_diagonal.znx) — Round a map diagonal to a whole distance.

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
- [13 alias chain](02_types_and_schemas/13_alias_chain.znx) — Share a numeric ticket ID across service boundaries.
- [14 route key](02_types_and_schemas/14_route_key.znx) — Group matching origin and destination pairs structurally.
- [15 refund](02_types_and_schemas/15_refund.znx) — Unpack a refund reason before notifying support.
- [16 checkout state](02_types_and_schemas/16_checkout_state.znx) — Translate a payment response into a display message.
- [17 legacy price](02_types_and_schemas/17_legacy_price.znx) — Migrate whole currency amounts to integer minor units.
- [18 bin sensor](02_types_and_schemas/18_bin_sensor.znx) — Observe bin changes and derive free capacity.
- [19 net receipts](02_types_and_schemas/19_net_receipts.znx) — Add quantities in the same currency before subtracting a fee.
- [20 pace](02_types_and_schemas/20_pace.znx) — Derive a speed from matching distance and duration units.
- [21 missing phone](02_types_and_schemas/21_missing_phone.znx) — Choose a display string for nullable contact data.
- [22 duration ops](02_types_and_schemas/22_duration_ops.znx) — Combine durations without losing the unit wrapper.
- [23 parse age](02_types_and_schemas/23_parse_age.znx) — Propagate a failed age check and close the form.
- [24 header row](02_types_and_schemas/24_header_row.znx) — Read a header and retain all typed data cells.
- [25 invoice fields](02_types_and_schemas/25_invoice_fields.znx) — Destructure an invoice to compute tax-inclusive totals.
- [26 parcel tags](02_types_and_schemas/26_parcel_tags.znx) — Check whether two shipping destinations differ.
- [27 celsius](02_types_and_schemas/27_celsius.znx) — Expose a read-only temperature in another scale.
- [28 typed filter](02_types_and_schemas/28_typed_filter.znx) — Return only valid readings from a typed input list.
- [29 product lines](02_types_and_schemas/29_product_lines.znx) — Map product codes to quantities with a typed function.
- [30 storage tier](02_types_and_schemas/30_storage_tier.znx) — Handle an exhaustive enumeration in statement position.
- [31 currency separation](02_types_and_schemas/31_currency_separation.znx) — Report two currencies without accidental conversion.
- [32 task labels](02_types_and_schemas/32_task_labels.znx) — Handle a missing optional schema reference.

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
- [22 no disk](03_safety_and_contracts/22_no_disk.znx) — Verify four file operations are blocked before execution.
- [23 no extensions](03_safety_and_contracts/23_no_extensions.znx) — Check four disallowed integration points in an offline build.
- [24 restricted network](03_safety_and_contracts/24_restricted_network.znx) — Narrow access before processing a customer record.
- [25 service checks](03_safety_and_contracts/25_service_checks.znx) — Confirm an untrusted report cannot start workers.
- [26 runtime generation](03_safety_and_contracts/26_runtime_generation.znx) — Check that reporting code cannot extend the runtime.
- [27 session secret](03_safety_and_contracts/27_session_secret.znx) — Return an authentication label instead of printing a token.
- [28 anon survey](03_safety_and_contracts/28_anon_survey.znx) — Disclose only a survey cohort.
- [29 ticket privacy](03_safety_and_contracts/29_ticket_privacy.znx) — Confirm a diagnostic hides the contact field.
- [30 warehouse capacity](03_safety_and_contracts/30_warehouse_capacity.znx) — Check both bounds on a restocking operation.
- [31 overdraft](03_safety_and_contracts/31_overdraft.znx) — Prove a valid withdrawal preserves the minimum reserve.
- [32 repair flow](03_safety_and_contracts/32_repair_flow.znx) — Move a repair through diagnosis and testing.
- [33 refund policy](03_safety_and_contracts/33_refund_policy.znx) — Apply ordered refund rules and trace the winning outcome.
- [34 dispatch terms](03_safety_and_contracts/34_dispatch_terms.znx) — Connect shipment terms to the release decision.
- [35 printer restart](03_safety_and_contracts/35_printer_restart.znx) — Restart an unavailable label printer twice.
- [36 retry quote](03_safety_and_contracts/36_retry_quote.znx) — Recover from a transient quote timeout.
- [37 arena sum](03_safety_and_contracts/37_arena_sum.znx) — Keep only the squared error of a temporary sample set.
- [38 close order](03_safety_and_contracts/38_close_order.znx) — Observe nested cleanup order in a report job.
- [39 event bus](03_safety_and_contracts/39_event_bus.znx) — Publish bounded heartbeat messages.
- [40 pallet tests](03_safety_and_contracts/40_pallet_tests.znx) — Define a local check and a throughput workload for pallet loading.
- [41 parallel counts](03_safety_and_contracts/41_parallel_counts.znx) — Merge independently calculated regional counts.
- [42 fixed rules](03_safety_and_contracts/42_fixed_rules.znx) — Set an immutable network restriction before totaling expenses.
- [43 untrusted plugin](03_safety_and_contracts/43_untrusted_plugin.znx) — Reject authority changes in a synthesized plugin.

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
- [40 unit price](04_math_science_and_data/40_unit_price.znx) — Check a split invoice without binary rounding.
- [41 encoder gain](04_math_science_and_data/41_encoder_gain.znx) — Calibrate a fixed-point measurement by a fractional gain.
- [42 crate count](04_math_science_and_data/42_crate_count.znx) — Use the ceiling to count partially filled crates.
- [43 trimmed reading](04_math_science_and_data/43_trimmed_reading.znx) — Compare two measures of center after an outlier.
- [44 alert probability](04_math_science_and_data/44_alert_probability.znx) — Estimate the probability of a fault after an alert.
- [45 trigger level](04_math_science_and_data/45_trigger_level.znx) — Find the first input that makes a model neuron spike.
- [46 letter counts](04_math_science_and_data/46_letter_counts.znx) — Compare letter fractions on two short classroom strings.
- [47 garage route](04_math_science_and_data/47_garage_route.znx) — Sum two consecutive segments of a lift route.
- [48 rebate model](04_math_science_and_data/48_rebate_model.znx) — Evaluate a polynomial price model at three quantities.
- [49 shift conflict](04_math_science_and_data/49_shift_conflict.znx) — Identify an inconsistent pair of shift constraints.
- [50 transform area](04_math_science_and_data/50_transform_area.znx) — Measure the area scaling of a linear transform.
- [51 tank volume](04_math_science_and_data/51_tank_volume.znx) — Integrate a changing fill rate over four seconds.
- [52 line coloring](04_math_science_and_data/52_line_coloring.znx) — Check whether a production line can alternate worker teams.
- [53 phase cancellation](04_math_science_and_data/53_phase_cancellation.znx) — Combine two signals with opposite imaginary parts.
- [54 badge cycle](04_math_science_and_data/54_badge_cycle.znx) — Find the first simultaneous repeat of two schedules.
- [55 endian probe](04_math_science_and_data/55_endian_probe.znx) — Read a counter with both byte orders.
- [56 binary header](04_math_science_and_data/56_binary_header.znx) — Round-trip two unsigned counters in a small packet.
- [57 four channels](04_math_science_and_data/57_four_channels.znx) — Sum four sensor channels in one vector.
- [58 past due](04_math_science_and_data/58_past_due.znx) — Compute an outstanding balance from overdue rows only.
- [59 loss change](04_math_science_and_data/59_loss_change.znx) — Check that a second training step reduces squared error.
- [60 source header](04_math_science_and_data/60_source_header.znx) — Read only the opening comment of an existing lesson.
- [61 taxable](04_math_science_and_data/61_taxable.znx) — Project taxable totals using a query expression.
- [62 quoted name](04_math_science_and_data/62_quoted_name.znx) — Bind a name containing an apostrophe to a query.
- [63 vibration](04_math_science_and_data/63_vibration.znx) — Check signal energy and detect one dominant peak.
- [64 offline queue](04_math_science_and_data/64_offline_queue.znx) — Merge independent device updates twice without double-counting.
- [65 trend line](04_math_science_and_data/65_trend_line.znx) — Estimate two future values for steady demand.
- [66 location prefix](04_math_science_and_data/66_location_prefix.znx) — Bucket nearby shipments at a common geohash precision.
- [67 smooth control](04_math_science_and_data/67_smooth_control.znx) — Limit the effect of abrupt input changes.
- [68 circuit text](04_math_science_and_data/68_circuit_text.znx) — Inspect the public gate instruction in a single-qubit export.
- [69 dual switch](04_math_science_and_data/69_dual_switch.znx) — Model a light controlled from opposite ends of a corridor.
- [70 accessible meter](04_math_science_and_data/70_accessible_meter.znx) — Build an accessible status label and a small SVG bar.
- [71 sample rate](04_math_science_and_data/71_sample_rate.znx) — Compare two sample rates for the same duration.
- [72 active entities](04_math_science_and_data/72_active_entities.znx) — Select simulated vehicles with both position and speed.
- [73 loaded mass](04_math_science_and_data/73_loaded_mass.znx) — Add container tare to cargo mass.
- [74 timing probe](04_math_science_and_data/74_timing_probe.znx) — Time a calculation without hard-coding a host speed.
- [75 sku parse](04_math_science_and_data/75_sku_parse.znx) — Normalize a JSON stock label and extract digits.
- [76 scan column](04_math_science_and_data/files/76_scan_column.znx) — Create a local columnar snapshot and filter a single region.
- [77 replay state](04_math_science_and_data/files/77_replay_state.znx) — Replay a synthetic inventory change from a file in this lesson folder.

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
- [13 age band](05_cryptography_and_vaults/13_age_band.znx) — Verify a range claim and reject a different interval.
- [14 member lane](05_cryptography_and_vaults/14_member_lane.znx) — Check that a membership proof belongs to the original roster.
- [15 refund entry](05_cryptography_and_vaults/15_refund_entry.znx) — Apply a partial refund in exact minor units.
- [16 sealed dispatch](05_cryptography_and_vaults/16_sealed_dispatch.znx) — Send an encrypted dispatch using the long key names.
- [17 local sealing](05_cryptography_and_vaults/17_local_sealing.znx) — Check a local seal against a synthetic device identifier.
- [18 order index](05_cryptography_and_vaults/18_order_index.znx) — Index a support record offline and retrieve the best match.
- [19 answer source](05_cryptography_and_vaults/19_answer_source.znx) — Check the exact wording of a support response.
- [20 safe rollout](05_cryptography_and_vaults/20_safe_rollout.znx) — Choose the last safe step of an allocation plan.
- [21 quality vote](05_cryptography_and_vaults/21_quality_vote.znx) — Reach consensus on the inspection code.
- [22 stock restore](05_cryptography_and_vaults/22_stock_restore.znx) — Restore the stock level after a speculative revision.
- [23 plan merge](05_cryptography_and_vaults/23_plan_merge.znx) — Restore the merged warehouse plan from two checkpoints.
- [24 verified observation](05_cryptography_and_vaults/24_verified_observation.znx) — Use consensus to validate a local observation.
- [25 remember quote](05_cryptography_and_vaults/25_remember_quote.znx) — Restore a local quote via qualified memory operations.
- [26 checkpoint vote](05_cryptography_and_vaults/26_checkpoint_vote.znx) — Vote on the result of a short planning simulation.
- [27 json record](05_cryptography_and_vaults/27_json_record.znx) — Store structured data in a temporary local database.
- [28 due sum](05_cryptography_and_vaults/28_due_sum.znx) — Bind an integer minimum to a local balance query.
- [29 digest receipt](05_cryptography_and_vaults/29_digest_receipt.znx) — Verify that even a small receipt change alters the audit digest.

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
- [21 packing quote](06_ai_agents_and_mcp/21_packing_quote.znx) — Use a typed tool to quote a simple packing service.
- [22 desk vault](06_ai_agents_and_mcp/22_desk_vault.znx) — Check the signed vault served by the local packing desk.
- [23 desk capacity](06_ai_agents_and_mcp/23_desk_capacity.znx) — Compare two packing options using the same local MCP session.
- [24 plan launch](06_ai_agents_and_mcp/24_plan_launch.znx) — Decompose two phases into ordered actions.
- [25 short route](06_ai_agents_and_mcp/25_short_route.znx) — Find a route through even-numbered stops.
- [26 bounded search](06_ai_agents_and_mcp/26_bounded_search.znx) — Use a finite rollout to prefer the larger reward.
- [27 edge sample](06_ai_agents_and_mcp/27_edge_sample.znx) — Publish the size of a simulated sensor frame.
- [28 root interop](06_ai_agents_and_mcp/28_root_interop.znx) — Compare a Python calculation with native Zenox.
- [29 runtime math](06_ai_agents_and_mcp/29_runtime_math.znx) — Load a permitted module by name and compute pallet counts.
- [30 local agent](06_ai_agents_and_mcp/30_local_agent.znx) — Use a local agent to select a typed area tool.
- [31 fact lookup](06_ai_agents_and_mcp/31_fact_lookup.znx) — Infer an available service from a high-confidence fact.
- [32 weather plan](06_ai_agents_and_mcp/32_weather_plan.znx) — Trace how a changed condition influences a risk estimate.
- [33 select formula](06_ai_agents_and_mcp/33_select_formula.znx) — Compare candidate pricing formulas against two examples.
- [34 mailbox](06_ai_agents_and_mcp/34_mailbox.znx) — Model a running inventory count using messages.
- [35 channel pickup](06_ai_agents_and_mcp/35_channel_pickup.znx) — Join a background conversion before selecting its result.
- [36 status channel](06_ai_agents_and_mcp/36_status_channel.znx) — Transmit a decision through a bounded channel.
- [37 fare view](06_ai_agents_and_mcp/37_fare_view.znx) — Update a computed fare and render an accessible label.
- [38 stop worker](06_ai_agents_and_mcp/38_stop_worker.znx) — Save progress before requesting a cooperative stop.
- [39 environment default](06_ai_agents_and_mcp/39_environment_default.znx) — Select a fallback without revealing the environment value.
- [40 approve draft](06_ai_agents_and_mcp/40_approve_draft.znx) — Keep a second unattended workflow on hold.
- [41 offline extract](06_ai_agents_and_mcp/41_offline_extract.znx) — Extract a city with the built-in offline prompt model.
- [42 mesh quote](06_ai_agents_and_mcp/mesh/42_mesh_quote.znx) — Run a local quote by default or serve it from a separate signed workspace.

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
- [10 fence test](07_official_libraries/10_fence_test.znx) — Check a warehouse pickup against a rectangular boundary.
- [11 location grid](07_official_libraries/11_location_grid.znx) — Map a receiver into a five-character location cell.
- [12 demand level](07_official_libraries/12_demand_level.znx) — Update a sales forecast with a recent demand spike.
- [13 rolling load](07_official_libraries/13_rolling_load.znx) — Count complete windows of production samples.
- [14 smooth wave](07_official_libraries/14_smooth_wave.znx) — Use a two-tap filter to average adjacent audio samples.
- [15 pulse positions](07_official_libraries/15_pulse_positions.znx) — Locate two pulses above the noise floor.
- [16 feedback limit](07_official_libraries/16_feedback_limit.znx) — Clamp a negative control signal to the lowest permitted output.
- [17 sensor update](07_official_libraries/17_sensor_update.znx) — Compare two ways to smooth a noisy reading.
- [18 guest changes](07_official_libraries/18_guest_changes.znx) — Record arrivals and departures at two offline gates.
- [19 shared tags](07_official_libraries/19_shared_tags.znx) — Remove a tag without discarding a different observation.
- [20 split sale](07_official_libraries/20_split_sale.znx) — Split a receipt between revenue and tax accounts.
- [21 two postings](07_official_libraries/21_two_postings.znx) — Preserve the first journal while settling a partial reversal.
- [22 presence check](07_official_libraries/22_presence_check.znx) — Check required fields before routing a request.
- [23 typed import](07_official_libraries/23_typed_import.znx) — Count rows that validate against an import schema.
- [24 quoted address](07_official_libraries/24_quoted_address.znx) — Read a quoted CSV field containing an embedded comma.
- [25 csv to map](07_official_libraries/25_csv_to_map.znx) — Pair column names with the values of one CSV record.
- [26 fake create](07_official_libraries/26_fake_create.znx) — Test a create response without a server.
- [27 offline lookup](07_official_libraries/27_offline_lookup.znx) — Compare a hit and a miss in a simulated catalog.
- [28 secret scan](07_official_libraries/28_secret_scan.znx) — Detect a quoted synthetic credential without displaying it.
- [29 sink scan](07_official_libraries/29_sink_scan.znx) — Locate an unsafe output sink in a source string.
- [30 escaped report](07_official_libraries/30_escaped_report.znx) — Escape an untrusted file label for an HTML table.
- [31 markdown report](07_official_libraries/31_markdown_report.znx) — Check a Markdown export with a pipe in its file label.
- [32 per carton](07_official_libraries/32_per_carton.znx) — Validate a quantity and compute the exact line amount.
- [33 cash entry](07_official_libraries/33_cash_entry.znx) — Post a balanced pair of lines to an in-memory book.
- [34 column clip](07_official_libraries/34_column_clip.znx) — Keep long identifiers inside a fixed terminal column.
- [35 aligned row](07_official_libraries/35_aligned_row.znx) — Align two shipping columns and replace a line break.
- [36 jwt_kit](07_official_libraries/36_jwt_kit.znx) — Verify an expiring HS256 token with a demonstration key.
- [37 uuid_kit](07_official_libraries/37_uuid_kit.znx) — Validate fresh version 4 and timestamped version 7 UUIDs.
- [38 toml_lite](07_official_libraries/38_toml_lite.znx) — Round-trip a flat settings file containing a literal hash.
- [39 cron_parser](07_official_libraries/39_cron_parser.znx) — Find the next UTC quarter hour after the first one.
- [40 markdown_lite](07_official_libraries/40_markdown_lite.znx) — Escape a user-supplied title before rendering HTML.
- [41 qr_matrix](07_official_libraries/41_qr_matrix.znx) — Encode a short message as a 21 by 21 QR matrix.
- [42 url_router](07_official_libraries/42_url_router.znx) — Extract a route parameter from an API path.
- [43 rate_limiter](07_official_libraries/43_rate_limiter.znx) — Apply a one-token quota to simultaneous requests.
- [44 graph_algo](07_official_libraries/44_graph_algo.znx) — Choose a cheaper two-hop route.
- [45 cache_lru](07_official_libraries/45_cache_lru.znx) — Count a cache miss at the TTL boundary.
- [46 semver_kit](07_official_libraries/46_semver_kit.znx) — Constrain updates to compatible major releases.
- [47 jwt_kit](07_official_libraries/47_jwt_kit_case.znx) — Check a token before its activation time.
- [48 uuid_kit](07_official_libraries/48_uuid_kit_case.znx) — Reproduce a UUID from a fixture.
- [49 toml_lite](07_official_libraries/49_toml_lite_case.znx) — Read a feature toggle.
- [50 cron_parser](07_official_libraries/50_cron_parser_case.znx) — Find midnight on the first Sunday of 1970.
- [51 markdown_lite](07_official_libraries/51_markdown_lite_case.znx) — Inspect the tag of a block quote.
- [52 qr_matrix](07_official_libraries/52_qr_matrix_case.znx) — Check the SVG coordinate system.
- [53 url_router](07_official_libraries/53_url_router_case.znx) — Preserve repeated filters.
- [54 rate_limiter](07_official_libraries/54_rate_limiter_case.znx) — Limit requests in a sliding window.
- [55 graph_algo](07_official_libraries/55_graph_algo_case.znx) — Detect a circular dependency.
- [56 cache_lru](07_official_libraries/56_cache_lru_case.znx) — Evict a stale entry after a cache hit.
- [57 semver_kit](07_official_libraries/57_semver_kit_case.znx) — Order numbered prereleases.

## 8. Real-world patterns

- [01 inbound file](08_real_world_patterns/01_inbound_file.znx) — Parse a small shipment file and validate before charging.
- [02 dock screen](08_real_world_patterns/02_dock_screen.znx) — Render a clipped shipping label from a validated identifier.
- [03 audit pipeline](08_real_world_patterns/03_audit_pipeline.znx) — Scan a synthetic configuration and verify the report omits values.
- [04 route decision](08_real_world_patterns/04_route_decision.znx) — Choose a dispatch queue by zone and declared value.
- [05 safe transfer](08_real_world_patterns/05_safe_transfer.znx) — Validate a transfer and reconcile a pair of accounts.
- [06 stock buffer](08_real_world_patterns/06_stock_buffer.znx) — Order enough stock for the next two forecast periods.
- [07 motor alarm](08_real_world_patterns/07_motor_alarm.znx) — Detect a vibration anomaly before raising a maintenance flag.
- [08 thermostat](08_real_world_patterns/08_thermostat.znx) — Smooth a sensor reading before applying a bounded controller.
- [09 replica cache](08_real_world_patterns/09_replica_cache.znx) — Use a replicated count to construct a mock API response.
- [10 cash summary](08_real_world_patterns/10_cash_summary.znx) — Read a balanced journal into a fixed-width terminal summary.
- [11 dispatch queue](08_real_world_patterns/11_dispatch_queue.znx) — Retry a failed scan before forwarding the result.
- [12 price floor](08_real_world_patterns/12_price_floor.znx) — Protect a discount calculation with a precondition and a floor.
- [13 split manifest](08_real_world_patterns/13_split_manifest.znx) — Handle a missing shipping address in a typed order.
- [14 unit revenue](08_real_world_patterns/14_unit_revenue.znx) — Calculate a per-unit subtotal and compare against a contract.
- [15 parallel quote](08_real_world_patterns/15_parallel_quote.znx) — Compare two landed costs and retain the cheaper quote.
- [16 return status](08_real_world_patterns/16_return_status.znx) — Convert a payload enum into a client response.
- [17 desk search](08_real_world_patterns/17_desk_search.znx) — Return a local answer with an evidence score.
- [18 zero network](08_real_world_patterns/18_zero_network.znx) — Inspect a capability boundary before calculating a local quote.
- [19 inventory plan](08_real_world_patterns/19_inventory_plan.znx) — Create a traceable dispatch plan without running the steps.
- [20 sales trend](08_real_world_patterns/20_sales_trend.znx) — Select regional sales and smooth the trend for a dashboard.
- [21 normalize labels](08_real_world_patterns/21_normalize_labels.znx) — Extract shipment numbers and pad each reference.
- [22 manifest rows](08_real_world_patterns/22_manifest_rows.znx) — Retain only nonempty lines of a shipping manifest.
- [23 packing options](08_real_world_patterns/23_packing_options.znx) — Count packing orders for five distinct items.
- [24 retry contact](08_real_world_patterns/24_retry_contact.znx) — Handle an unavailable contact and emit a fallback.

### Verified computations and data pipelines

- [25_shipping_batches](08_real_world_patterns/25_shipping_batches.znx) — Price pairs of shipments using the same tariff matrix.
- [26_matrix_views](08_real_world_patterns/26_matrix_views.znx) — Sum readings from a bounded subset of the stations.
- [27_ordered_workers](08_real_world_patterns/27_ordered_workers.znx) — Store the shipping estimates in submission order.
- [28_message_authentication](08_real_world_patterns/28_message_authentication.znx) — Use a disposable key, verify a message, and reject a changed body.
- [29_telemetry_bytes](08_real_world_patterns/29_telemetry_bytes.znx) — Read a packet without copying its payload.
- [30_proven_inventory](08_real_world_patterns/30_proven_inventory.znx) — Prove each stock lookup lies inside the shelf.
- [31_port_validation](08_real_world_patterns/31_port_validation.znx) — Keep proof-only state out of the program.
- [32_inductive_limit](08_real_world_patterns/32_inductive_limit.znx) — The bound holds initially and after every increment.
