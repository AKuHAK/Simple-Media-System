# SMS synchronization and pause/seek follow-up, 2026-11-03

## Refreshed baseline

GitHub `master` and `rolling` both resolve to
`54db532ec921abbb00f4e734719a91af8a2bc69f` (PR #50). The build, test-media,
converter, SMB consistency, documentation and Pages workflows for that commit
completed successfully. There were no open PRs at the initial audit.

Changes since the previous MOV sample-size handoff include the converter
signed-seek limit (#43), browser reload redraw (#45), AVI audio/AAC rate
alignment (#46), documentation updates (#44/#47/#48), confirmed-USB read-ahead
(#49), and the 720p width ceiling correction (#50). The former rolling-tag gap
after #42 is resolved.

The older local `claude/issue-fixes-2026-10-27` checkout at `23d1693` has
untracked MPEG investigation files. It and all existing worktrees were
preserved. This work starts from current `origin/master` in a separate
`codex/pause-seek-followup` worktree.

## Issue leads

The issue collection and all comments on #10, #20, #22, #23, #24, #25, #27 and
#29 were refreshed. Nine issues remain open, including the artwork request #26.
There are no newly opened bug reports after #29 in the returned collection.

The actionable new result is
[the latest #24 reporter comment](https://github.com/NathanNeurotic/Simple-Media-System/issues/24#issuecomment-6570196619),
testing `8a25e22` with the same drive, port and high-bitrate video:

- USB still has a perceived slowdown around seconds 10-16 compared with 2.9rev4.
- MX4SIO still stutters.
- Ordinary pause/resume works, but seeking backward after pausing and then
  resuming freezes playback.

This is reporter evidence for that build and setup. It does not establish
the cause, the specific pause UI used, or which device exhibits the freeze.
The read-ahead change is therefore not accepted as a complete #24 fix.

Other open reports retain their existing acceptance gaps: #20/#23 have
same-converter playback comparison links but no newer result establishing a
color fix; #10/#29 still need exact-file retests; #27 has the supplied Spanish
ZIP and no skin persistence acceptance; #22/#25/#26 have implementation work
but no new reporter acceptance in the issue discussions. Do not close them
on this patch or successful CI.

## Confirmed scrollbar control-flow defects

`PlayerControl_ScrollBar` used to call `SMS_Codec_MPEG12_Reset` and perform
the container seek before `InitQueues(0)`. Pause acknowledgements come from
the renderers; they do not terminate decoder workers. MPEG reset changes
shared decoder state, resets the IPU and clears the active packet pointer.
The separate fast-forward/rewind entry points already stop workers through
`_init_queues(0)` before entering their seek controller.

The scrollbar now stops workers and drains their queues before resetting
decoder state or touching storage. The existing hardware frame-ownership
reset remains after workers stop.

A second defect occurs if `lpCont->Seek` fails. The old function still
terminated workers but returned `1`, sending `_sms_play` to its ordinary
resume label, which only signals pause semaphores. Those signals do not
restart terminated threads. Failed scrollbar seeks now return `0`, using
the existing stop/exit path. A successful seek still returns `-1`, which
reinitializes audio, starts workers, and fills packet queues. An unchanged
selection still returns `1` without terminating workers.

These are source-level lifecycle defects. The host fixture checks their
ordering and return contracts; it does not reproduce the reporter's console
freeze or establish that these changes resolve it. Remaining USB slowdown,
MX4SIO throughput, seek direction/keyframe policy, and other seek paths are
outside this patch.

## Validation

- `tools/test_player_scrollbar_seek.py` extracts and executes the actual
  scrollbar function under ASan/UBSan, with controlled buttons and lifecycle
  stubs. Twelve scenarios cover backward/forward seek, failed seek, unchanged
  resume, cancellation and cancellation after moving, each with/without
  subtitles. All pass.
- The unmodified source fails the reset-before-worker-stop assertion. A
  control containing only the ordering fix independently fails the failed-seek
  return assertion. These demonstrate control-flow failures, not EE races.
- 39 of the 40 CI player host suites pass completely. The existing USB
  read-ahead suite completes its ASan/UBSan and DIAG cases, then the TSan
  runtime aborts with `unexpected memory mapping` before its first case.
  No successful local TSan result is claimed.
- Standard `make all` and legacy `make BDM=0 all` both pass in isolated
  container copies using the repository's `ps2dev/ps2dev:v1.0` toolchain.
- `git diff --check` passes. No physical-console or emulator test was run.

## Console acceptance still needed

Use one unchanged affected MPG and record the exact candidate commit, device,
console model, and whether Select opens the scrollbar or ordinary pause.
Compare the candidate against `8a25e22` on the same device and port:

1. Pause and resume without moving the scrollbar.
2. Pause, move backward, confirm playback; repeat forward and backward.
3. Cancel out of the scrollbar both before and after moving its position.
4. Repeat with subtitles, then stop and open a second file.
5. Separately compare unchanged-file USB slowdown and MX4SIO stutter. A seek
   improvement must not be reported as a throughput fix.

Keep issue #24 open until the reporter's acceptance evidence is available.
