Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835035;
	b=w1oMUJj6WnSIcPxPYzpqIXj1pxDNEvPxgnVncjn51XWL9F0/o4tVghPrBsA07C6LhkOO
	 ymLHtx+D8N7UFIKW/bMHcKg2vDBFBfgqLEwL7Y12q4yiuH7UC2iSI2TxqUkEm2jYnYnL5
	 R0rAmOYh1uy0zxhwA3cp6E/MVNPzmhbxjq/4A9jH1TR6BcdiwiIlaT5iJ89PHdLV5wHfw
	 MH5F8RfGw26Rrbv7h0I1tBEtAlx+8R++S0P0z2ltaaenJracnLZCGc2X0V5BDVTRtRi4h
	 nsBVwEkOTRPI+XRDOrNjNJZI5vq2SUCJFT597r1S4l3HCJ8O7lhuUYrLpRhivScl86g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=19Kxza6f3ICIZMavXScBbm/buyB44Jc7v7YSgMI0+NM=;
	b=HBMY5KjPPwjzT7xde/uLPDlQDnqoyBN+0UG5+k4/7/UQA4vJi8Ilkm+v4eB0so2Oj54K
	 oRVzj/nffBLhNxBo+FjAKlBq2Nnd/68lY8qVFxosPeWYnn7q0K4TSBSJh1y6R99gWLoT1
	 1s0OsJpD4Vtk3JfMBUeeMBeWFQiy05ZSyv5PgfHzNHF+eQcDNvO688zsdN9Bgny2su7dY
	 avLXW+JRNX2vb3eKCSskzv/Cx55MSQFIrJG6kNel3J1H1ZJGx9iLQ+V9Bvf2TRal44/fi
	 wqBRV7SBr+YdDyAS84JWLu1pUhYZFM0BGbcDvlWgCAmneXryInMN/bIbqld4PUwHmxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SayK3Ata;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D675E606A6B8
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 16:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D675E606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SayK3Ata
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4b9f361d9b8so819896f8f.1
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 08:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835033; x=1797439833; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=19Kxza6f3ICIZMavXScBbm/buyB44Jc7v7YSgMI0+NM=;
        b=SayK3AtaWXKx8zJQP/6Mw54PaWGsoIJqTFViw3dJCMar0u55KDiGGAbam3HIY3VCnG
         eKCmk737pMLu+wRmnl5cEPgvju7iMnydbtevVvcStMslPat5CK2PcvtlY29wtEkcvUgc
         XqbikmVBjn6nh63e9wpr0kIt9jMmEePSCjjnaBDU8SFkhmO0oHhUsQR80jPGdGl8ixHs
         hdHPH9Mla08Iyy02Fx8rAYVpcnCMbqwUyMPnseG4FaIvtiK5ofX3naWXnzgwHsaTtZNF
         SdWNcwRyvQsT0w/NopSgL0M8hYtm6ZN968+RZd9L85ElfJ8/+YwWxqzyDbf9hAL8d0ui
         wEMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835033; x=1797439833;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=19Kxza6f3ICIZMavXScBbm/buyB44Jc7v7YSgMI0+NM=;
        b=R0cELUsnuqhQbTRyh74v9JNHbC6+R8cZDIVhxR8s09fKOys+4iVkHFiQuxQ5T4EVZ2
         wF6uMVr9v5CrrzUhPM454c7EEHVYmQhOjitRoVvyEa0tkHkGPw4FpjHc2XMfSTOS183P
         y7vfOfekhkosYEC4LwPuK9Adisw8Fv7j0RPbw77tu2HMuAjZWVW4sbYNLC56jSNLjk2q
         p4rR2GwhHYKQrZ2RhOskP1cQVa2Y8wxVL8fmuI4iNUviohD5vKKiix4IqrQ1kPvAIJz8
         AffwKVQZMBroV3g6cS3nyj8GKkJvA+5yKv0VGdV1P/654QSG8TH6oW9QlK3xLQGIanZl
         O3ZA==
X-Forwarded-Encrypted: i=1; AL+hErFCmrGXYzzcuOdvXMpgokZ3aZ8NTmafvd5Iz8Fhzmw0e3zvjqKeWdLPdvKVlRKcgDX8rEtcXMB5uwU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHrljNGyP7KxqdtXybjjEYGFX5FPPMvcTIRZiR9c4RqZI1T/Jyb
	HvLumFjWbes/Rh9qWaYakGh6PBGG+xJXS6ZYExFXNZlr+zbVHn0+4HsH6FgmAWNcbbDOvHEueSx
	LaoS7ZIy5V/LGBQ==
X-Received: from wrtr13.prod.google.com ([2002:a5d:4e4d:0:b0:4ca:4dfd:e760])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:188c:b0:48d:fd4d:7fbe with SMTP id ffacd0b85a97d-4e18aa3341dmr1074632f8f.2.1796835033030;
 Wed, 09 Dec 2026 08:50:33 -0800 (PST)
Date: Wed,  9 Dec 2026 16:50:27 +0000
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209164840.1867875-1-jpiecuch@google.com>
Subject: [RFC PATCHSET v2 sched_ext/for-7.5] sched_ext: Reenqueue IMMED tasks
 when a higher class wins the pick
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, Peter Zijlstra <peterz@infradead.org>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This is v2 of the SCX_ENQ_IMMED fix extracted from the
ops.cpu_acquire/release() RFC, as requested by Tejun:

  https://lore.kernel.org/all/657547efeaea54276c50a0c106399366@kernel.org/

SCX_ENQ_IMMED relies on rq->next_class to detect when a higher scheduling
class occupies the CPU: rq_is_open() makes IMMED insertions reenqueue when
next_class is above ext, and wakeup_preempt_scx() schedules a reenqueue
when a wakeup raises next_class.

Several paths make a higher-class task runnable or let it win the pick
without passing through wakeup_preempt_scx(), leaving IMMED tasks stranded
on the local DSQ:

1) DL replenishment, CFS bandwidth unthrottling (in partial mode), and RT
   group unthrottling enqueue tasks without going through wakeup_preempt().

2) When the ext dl_server picks an SCX task, rq->next_class becomes ext
   even though RT tasks are queued; once the server exhausts its budget, RT
   takes over without a wakeup.

3) Under core scheduling, a forced-idle pick resets rq->next_class to idle
   while tasks remain on the local DSQ. A later RT wakeup on that CPU goes
   through wakeup_preempt_idle() instead of wakeup_preempt_scx().

4) Under core scheduling, the core-wide pick runs pick_task() on every SMT
   sibling, which can dispatch SCX tasks on them (even with a higher-class
   task current, through the ext dl_server), and cookie matching can then
   pick another task than the IMMED task the dispatch inserted, including
   keeping the sibling's current task. A sibling which keeps its current
   task isn't rescheduled at all, and in the dl_server case its next_class
   stays lowered to ext.

With proxy execution enabled, scx_proxy_reenqueue_retry() already covers
1)-3): __schedule() sets rq->next_class from the picked task right before
calling it, so it reenqueues IMMED tasks whenever a higher class wins the
pick, whether or not that task went through wakeup_preempt(). Without proxy
execution (CONFIG_SCHED_PROXY_EXEC=n, or sched_proxy_exec=0), nothing
covers those cases. Case 4) is not covered regardless of proxy execution.

Patch 1 adds scx_settle_pick() to __schedule(). It is called on every pick,
once we know for certain which task we will be switching to. It schedules a
local DSQ reenqueue if necessary. The IMMED check in
scx_proxy_reenqueue_retry() becomes redundant and is removed. This fixes
cases 1)-3) without requiring proxy execution to be enabled.

Note that forced idle CPUs don't reenqueue IMMED tasks. This matches the
current behavior of rq_is_open(), which returns true while the CPU is
forced idle, as rq->next_class is idle. The IMMED task at the head of the
local DSQ waits for the next core pick. Tejun, can you confirm that this is
the intended behavior for IMMED tasks on a forced idle CPU?

Patch 2 prepares for the fix of 4) and fixes a pre-existing proxy execution
issue on local DSQ reenqueues. Under proxy execution, a running proxy owner
stays queued in sched_ext and can land on its own CPU's local DSQ. Instead
of reenqueueing a task that is already executing, reenq_local() now parks
it on the reject DSQ via scx_proxy_reject_task() until it leaves the CPU.
This prevents dispatch-reenqueue loops that would otherwise be made
possible by patch 3 when a kept core-sched sibling settles its local DSQ.

Patch 3 fixes 4). By the time scx_settle_pick() runs, the picked task is
off the local DSQ (except a running proxy owner, which is parked by
reenq_local()), so an IMMED task still on it can't run unless the CPU goes
idle. scx_settle_pick() now reenqueues whenever the CPU doesn't go idle and
either a higher class won or core scheduling is enabled (avoiding a
spurious irq_work self-IPI on non-core-sched SCX picks, where
dispatch_one() already queued a balance callback). When pick_next_task()
leaves a sibling running its current task, it restores the sibling's
next_class from the donor's class if pick_task() lowered it, and calls
scx_settle_pick() for it. A core-wide pick which restarts after the
siblings went through pick_task() is now finished core-wide, so that this
always happens.

Patch 4 drops the reenqueue on wakeups from wakeup_preempt_scx(), as
suggested by Tejun. On higher-class wakeups, wakeup_preempt() always
follows up wakeup_preempt_scx() with resched_curr(), so scx_settle_pick()
catches the IMMED tasks at the following pick if the higher class task
wins. IMMED tasks now go back to the BPF scheduler after the context switch
rather than at wakeup time, which can be delayed by preempt_disable().

We keep the reenqueue in wakeup_preempt_scx() for one case: promoting a
running SCX task to a higher sched class. An IMMED task inserted with
SCX_ENQ_PREEMPT_LAZY behind it stays on the local DSQ waiting for a lazy
reschedule; if the running task is promoted in that window,
sched_change_end() calls wakeup_preempt_scx() without resched_curr(), so
no pick follows until the tick (or longer under NO_HZ_FULL, where promoting
to SCHED_FIFO can stop the tick).

Patch 5 adds the immed_strand selftest covering the core-scheduling forced
idle case 3). It enables CONFIG_SCHED_CORE in the selftest config because
forced idle is the only case that strands an IMMED task deterministically
without other non-default config options. The test is skipped without SMT
siblings or core scheduling. Without patch 1 and with proxy execution
disabled (sched_proxy_exec=0), immed_strand fails with:

  immed_strand: CPU 3: inserts=1 reenqs=0 hazards=2 strands=1 max=200149us
  Expected bss->nr_strands == 0 (1 == 0)

Peter, could you take a look at the kernel/sched/core.c changes:
- Patch 1: adding scx_settle_pick() to __schedule()
- Patch 3, in pick_next_task(): next_class restore, scx_settle_pick() and
  need_sync = true

The series is based on sched_ext/for-7.5, which doesn't have the IMMED
fixes from for-7.4-fixes yet: commit 5173b2965834 ("sched_ext: Fix a lone
IMMED task waiting behind a kept prev") and commit 6efda33405cd
("sched_ext: Avoid unnecessary IMMED reenqueues on idle CPUs"). It applies
cleanly with for-7.4-fixes merged too.

The patches were written with the help of an AI coding assistant. I have
reviewed the patches and verified the tests run by the tool.

Changes in v2:
- Patch 1: narrow the core-sched sibling claim, drop the stale
  setscheduler/PI case fixed by commit 118a2cf4ced6, and drop the claim
  that the wakeup_preempt_scx() reenqueue kicks in earlier.
- New patch 2: park proxied lock owners on the reject DSQ in
  reenq_local() instead of reenqueueing them.
- New patch 3: fix IMMED tasks left behind by core-sched cookie matching
  (reported by Sashiko).
- New patch 4: drop the IMMED reenqueue on wakeups from
  wakeup_preempt_scx(), keeping it only for promoting the current task
  (suggested by Tejun).
- Rebase onto sched_ext/for-7.5.

v1: https://lore.kernel.org/all/20261125114932.3198836-1-jpiecuch@google.com/

Kuba Piecuch (5):
  sched_ext: Reenqueue IMMED tasks when a higher class wins the pick
  sched_ext: Park running proxy owners instead of reenqueueing them
  sched_ext: Reenqueue IMMED tasks left behind by core-sched cookie
    matching
  sched_ext: Drop the IMMED reenqueue on wakeups from
    wakeup_preempt_scx()
  selftests/sched_ext: Add immed_strand test

 kernel/sched/core.c                           |  20 +
 kernel/sched/ext/ext.c                        | 132 +++--
 kernel/sched/ext/ext.h                        |  13 +
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 tools/testing/selftests/sched_ext/config      |   1 +
 .../selftests/sched_ext/immed_strand.bpf.c    | 188 +++++++
 .../selftests/sched_ext/immed_strand.c        | 476 ++++++++++++++++++
 7 files changed, 793 insertions(+), 38 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/immed_strand.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/immed_strand.c


base-commit: 18a5b2b1cd4492ee2d96f0fa0a137c947cd356f1
-- 
2.56.1.987.g2ec0ab4260-goog
