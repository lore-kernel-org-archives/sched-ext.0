Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835038;
	b=bMFlAXdajqiBWRvZ3Co/+qC6CX5XZ4ivalp16Er7fqFKG/lLvj+XsxIFN9cBaAw+MUiA
	 jWkuGtt4T02loRSZXe5f1mcE6KWatr1Tu97JhF51Z+y+VnLHK2oayjLQofMDszogw+FRh
	 FpKRLd60ZOMC3OhtQxGRWWGY5xImNHRNmPwrBIoqxzNVhH4ZzefzrhQWA8kTZE+gd0kUm
	 0Vk7ebiap54AA27oSN3osPsldSq2KETLTsKV2kz6CkquzTKQK1biTYfbMidSTZ3KdDmVN
	 1XZu3lEZIsGrTPAuhOiqK3EMcifedP8FMoT59L6OjS7MF/vnBPQiT7qP53stcI1thFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Q908HnowwdrneiEWZGJBGYnWoMasmeHTiQ+uF8cUJtU=;
	b=ZNrgcZn9vkJ/VDSO4nv/aEO2AFfdNdDnEAGUVI5AIXp5cDza8j/2l2gqhfeeoCt+oCo1
	 iJ64161B6rkVDresRETWKG4IES+w3/I70IAI/uc1fNCTf5ncMnbgGpJufRk0WGhM9A4Pf
	 RSvTo5ezAhkbOBko+A5OL79gPVEfwOjzwF8oAf0Qow+JSpc2N97rgAz7z7FMQ3GHGzTn5
	 /GJSKr+IR32VvncBO6D3cbqWicxlYSNF9inSom20r/HBMUjjZMjeiPqUrLe4oadKZLzlI
	 PzjuFHZtxZ0GmYJqqz88ng92xtpEYLhFOfxl20d4qPoGnrqAv/2+AtY1qgE78jLiFWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ifqbvju6;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8B960A3818
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 16:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C8B960A3818
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ifqbvju6
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so710825f8f.0
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 08:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835036; x=1797439836; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q908HnowwdrneiEWZGJBGYnWoMasmeHTiQ+uF8cUJtU=;
        b=ifqbvju6eps/TGrxQ70pGddPlySUiY5Yi8D1FyXPAhuZg/jLXpRAvzeR+gHTrIisJf
         3oI53cmuIE8e6SgSRSsi6h3Njj+oNWPqt9wNgSFcUSV7fa29339qLzVeQUDe+dzQ86JV
         1s8wuK8j4k2LNsrSF1AQwAAiIvExgNZi49zAtrJE6ievB/sT8pt7oN3TpcTIfjMxNIcE
         oPrBIQXHEjpkMKrxb0Lmqjo1cJFisJUK3/ydQAv/s+s29DRDV83+zjsQ2pdt4jvBQAsS
         f5CCAGGER1X4loM12Cb8tDdA9kqiSp3R89K/Ym4rxZnPjb4/g5ZRsJOZVx0moR10pYZ8
         i5Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835036; x=1797439836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q908HnowwdrneiEWZGJBGYnWoMasmeHTiQ+uF8cUJtU=;
        b=eKuW/7OFJtzazkQDSIFi4LT5V1i6wlmUVG5q2eXE2Jq6s7/9NYs/JDIv+flXyVnnCO
         kfFCXBxbQsWjpm6BakprFP5RluvAgFOVyVyuLtRfDU+rDoI83k95wke/kSZuNr9QWcjt
         OMd9Y6Z63ULJjxjxitO7lUi8JweWn5Tn4XAlk5Bapc8TRII91VBBvwLht3m7Y2UrWAKQ
         kgeO8wkhpNr8SH9j6ez/LCDeuq7NIzWyg21d2TULM9wtsIRpmxgsAMZQZVNHL9EPfYwf
         Bc90hbnYIwgreOAldFD2H65Wcd5UUpKBd51Xkl4fxLmcNEzOOyaBhCBIM2AIN4A1YWYP
         MRBw==
X-Forwarded-Encrypted: i=1; AL+hErGFAyOQPgBr6YAb9vw2boeUly8CbQQ9t69Z7YIKTXEeRflH7D/YbII/wY5Tpa+jo+1J0HuiWUUmuXw=@lists.linux.dev
X-Gm-Message-State: AB4q+uEOrZ+9BQlGlzmzWYeqY4n9aH8r75NF6VK82KM9cKT81YekX3oD
	0kpqzh5EydHetFgOqDHxqcKDJ1StjB3GAtyhX+U3HbeK+aX8YUFOirypxzWJsOHKEh9x+Lefo3Z
	8behaqXAbdIFwcA==
X-Received: from wrj5.prod.google.com ([2002:a5d:5a45:0:b0:4be:e4fb:cf53])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2012:b0:493:8847:841b with SMTP id ffacd0b85a97d-4e048b6f717mr5869715f8f.19.1796835036381;
 Wed, 09 Dec 2026 08:50:36 -0800 (PST)
Date: Wed,  9 Dec 2026 16:50:30 +0000
In-Reply-To: <20261209164840.1867875-1-jpiecuch@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209164840.1867875-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209164840.1867875-4-jpiecuch@google.com>
Subject: [RFC PATCH v2 3/5] sched_ext: Reenqueue IMMED tasks left behind by
 core-sched cookie matching
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, Peter Zijlstra <peterz@infradead.org>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

With core scheduling, the core-wide pick in pick_next_task() runs
pick_task() for every SMT sibling, which may call pick_task_scx() and
dispatch tasks on the siblings. This can happen even if a sibling has
higher class tasks runnable, through the ext dl_server. The dispatch runs
with SCX_RQ_IN_DISPATCH set, so rq_is_open() accepts a lone IMMED task
and rq_owned_post_enq() doesn't resched the CPU, and pick_task() returns
the IMMED task. Cookie matching can then pick another task for the CPU,
leaving the IMMED task on the local DSQ:

- If cookie matching picks another SCX task, scx_settle_pick() does
  nothing, as it only reenqueues IMMED tasks when next_class is above
  ext. The IMMED task waits until that task's slice runs out. This
  happens on the CPU doing the core-wide pick and on siblings.

- If a sibling gets its current task back, pick_next_task() skips
  resched_curr() for it. The sibling never goes through __schedule(), so
  scx_settle_pick() doesn't run at all. In the dl_server case,
  do_pick_task_scx() has also lowered the sibling's next_class to ext,
  so rq_is_open() accepts PREEMPT|IMMED insertions while the higher
  class task keeps running.

By the time scx_settle_pick() runs, the picked task is off the local DSQ
(except a running proxy owner, which reenq_local() parks), so an IMMED
task still on it can't run unless the CPU goes idle. Make
__scx_settle_pick() schedule a reenqueue whenever the CPU doesn't go idle
and either a higher class won or core scheduling is enabled, and let
rq_is_open() decide which tasks go back to the BPF scheduler when the
reenqueue runs. Gating the SCX-pick path on sched_core_enabled(rq) avoids
triggering a spurious irq_work self-IPI on non-core-sched SCX picks, where
dispatch_one() already queued a balance callback. A CPU going idle,
including forced idle, keeps its IMMED tasks as before. Pass the task
about to run to scx_settle_pick() to tell whether the CPU goes idle, as
rq->donor is still the previous task there without
CONFIG_SCHED_PROXY_EXEC.

When a sibling keeps curr, restore its next_class from its donor's class
if pick_task() lowered it, and call scx_settle_pick() for it, as
__schedule() would.

If a sibling's dispatch drops the rq lock, the core-wide pick restarts.
Without a core cookie or forced idle, the restart can then take the fast
path for an uncookied local pick and skip the sibling loop, which leaves
the siblings' state from the abandoned selection unsettled. Once the
siblings have been through pick_task(), finish the selection core-wide.

Fixes: 98d709cba319 ("sched_ext: Implement SCX_ENQ_IMMED")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-233340@kernel.org/
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/core.c    | 21 +++++++++++++++-
 kernel/sched/ext/ext.c | 54 +++++++++++++++++++++++++++---------------
 kernel/sched/ext/ext.h | 14 +++++------
 3 files changed, 62 insertions(+), 27 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 996ff48ffa36..a518697a8ac6 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6376,6 +6376,13 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 		}
 	}
 
+	/*
+	 * pick_task() on the siblings below can have side effects, e.g. a
+	 * sched_ext dispatch lowering next_class. If the selection restarts,
+	 * finish it core-wide, so that the siblings get settled.
+	 */
+	need_sync = true;
+
 	/*
 	 * For each thread: do the regular task pick and find the max prio task
 	 * amongst them.
@@ -6499,6 +6506,18 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 		if (rq_i->curr == rq_i->core_pick) {
 			rq_i->core_pick = NULL;
 			rq_i->core_dl_server = NULL;
+			/*
+			 * rq_i keeps running curr without going through
+			 * __schedule(). pick_task() may have lowered
+			 * rq_i->next_class, e.g. when sched_ext dispatched
+			 * through the ext dl_server, so restore it from the
+			 * donor's class and settle the pick as __schedule()
+			 * would.
+			 */
+			if (sched_class_above(rq_i->donor->sched_class,
+					      rq_i->next_class))
+				rq_i->next_class = rq_i->donor->sched_class;
+			scx_settle_pick(rq_i, rq_i->curr);
 			continue;
 		}
 
@@ -7308,7 +7327,7 @@ static void __sched notrace __schedule(int sched_mode)
 	clear_tsk_need_resched(prev);
 	clear_preempt_need_resched();
 keep_resched:
-	scx_settle_pick(rq);
+	scx_settle_pick(rq, next);
 	rq->last_seen_need_resched_ns = 0;
 
 	is_switch = prev != next;
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 52978ff5d4c8..035a351cef19 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -2657,36 +2657,52 @@ static void wakeup_preempt_scx(struct rq *rq, struct task_struct *p, int wake_fl
 
 /**
  * __scx_settle_pick - Reenqueue IMMED tasks left behind by a pick
- * @rq: rq of the current CPU, locked
+ * @rq: rq of the current CPU or of an SMT sibling, locked
+ * @next: task @rq is about to run
  *
  * __schedule() calls this once the pick, including proxy resolution, is final.
- * If @rq->next_class is above SCX, IMMED tasks on @rq's local DSQ can't run.
- * With proxy execution, @rq->next_class is the donor's class. A higher class
- * can take the CPU without going through wakeup_preempt_scx():
+ * The core-wide pick in pick_next_task() also calls it for an SMT sibling that
+ * keeps running its current task.
  *
- * - DL replenishment and CFS or RT bandwidth unthrottling make tasks runnable
- *   without calling wakeup_preempt().
+ * The picked task is no longer on the local DSQ, so an IMMED task still queued
+ * there can't run before the next pick. This happens when:
  *
- * - When the ext dl_server picks an SCX task, @rq->next_class becomes ext even
- *   if RT tasks are queued. RT takes over once the server runs out of budget.
+ * - A higher class task wins without going through wakeup_preempt_scx(): after
+ *   DL replenishment, CFS or RT bandwidth unthrottling, ext dl_server budget
+ *   exhaustion, or a wakeup on a forced idle or proxy-idle CPU.
  *
- * - Under core scheduling, a forced idle pick resets @rq->next_class to idle
- *   while tasks stay on the local DSQ. A later wakeup goes through
- *   wakeup_preempt_idle().
+ * - Core scheduling's cookie matching picks another task instead of the IMMED
+ *   task that pick_task() chose.
  *
- * - While @rq is transiently idle for proxy resolution, a higher class wakeup
- *   also goes through wakeup_preempt_idle().
+ * Schedule a deferred reenqueue when a higher class wins or core scheduling is
+ * enabled. On a non-core-sched SCX pick, dispatch_one() already schedules the
+ * reenqueue via the balance callback when proxy execution is off, so skip it
+ * here to avoid a spurious irq_work self-IPI. The reenqueue runs on @rq's CPU
+ * once the picked task runs there. rq_is_open() is false then, and the IMMED
+ * tasks go back to the BPF scheduler. Under proxy execution, a running lock
+ * owner can still be on the local DSQ; reenq_local() parks it instead of
+ * reenqueueing it.
  *
- * Schedule a deferred reenqueue to catch these cases. It runs after the pick
- * completes. @rq->next_class is still above SCX then, so rq_is_open() is false
- * and the IMMED tasks go back to the BPF scheduler.
+ * If @rq goes idle (including forced idle and transient proxy-idle), do
+ * nothing. rq_is_open() is true then, so the IMMED task at the head of the
+ * local DSQ stays, and any tasks behind it already have a reenqueue scheduled.
+ * An SCX pick takes either the current task or the head of the local DSQ, so
+ * @rq only goes idle with IMMED tasks queued when it's forced idle or
+ * transiently idle for proxy resolution.
  */
-void __scx_settle_pick(struct rq *rq)
+void __scx_settle_pick(struct rq *rq, struct task_struct *next)
 {
 	lockdep_assert_rq_held(rq);
 
-	if (rq->scx.nr_immed &&
-	    sched_class_above(rq->next_class, &ext_sched_class))
+	/*
+	 * Test @next, not @rq->donor. Without CONFIG_SCHED_PROXY_EXEC,
+	 * @rq->donor is @rq->curr, which __schedule() updates after this call.
+	 */
+	if (!rq->scx.nr_immed || next == rq->idle)
+		return;
+
+	if (sched_class_above(rq->next_class, &ext_sched_class) ||
+	    sched_core_enabled(rq))
 		scx_schedule_reenq_local(rq, 0);
 }
 
diff --git a/kernel/sched/ext/ext.h b/kernel/sched/ext/ext.h
index 42c874991265..e1c21229ae18 100644
--- a/kernel/sched/ext/ext.h
+++ b/kernel/sched/ext/ext.h
@@ -26,7 +26,7 @@ void scx_proxy_donor_start(struct rq *rq);
 void scx_proxy_reenqueue_retry(struct rq *rq, struct task_struct *next);
 void init_sched_ext_class(void);
 void __scx_update_idle(struct rq *rq, bool idle, bool do_notify);
-void __scx_settle_pick(struct rq *rq);
+void __scx_settle_pick(struct rq *rq, struct task_struct *next);
 
 static inline bool scx_allow_proxy_exec(const struct task_struct *p)
 {
@@ -43,14 +43,14 @@ static inline void scx_update_idle(struct rq *rq, bool idle, bool do_notify)
 }
 
 /*
- * Called by __schedule() once the pick, including proxy resolution, is final.
- * A pick which lands in a class above SCX can leave %SCX_ENQ_IMMED tasks behind
- * on the local DSQ.
+ * Called once the pick, including proxy resolution, is final: by __schedule(),
+ * and by the core-wide pick for an SMT sibling which keeps running its current
+ * task. The pick can leave %SCX_ENQ_IMMED tasks behind on the local DSQ.
  */
-static inline void scx_settle_pick(struct rq *rq)
+static inline void scx_settle_pick(struct rq *rq, struct task_struct *next)
 {
 	if (scx_enabled())
-		__scx_settle_pick(rq);
+		__scx_settle_pick(rq, next);
 }
 
 static inline u32 scx_cpuperf_target(s32 cpu)
@@ -92,7 +92,7 @@ static inline void scx_proxy_reenqueue_retry(struct rq *rq,
 					     struct task_struct *next) {}
 static inline void init_sched_ext_class(void) {}
 static inline void scx_update_idle(struct rq *rq, bool idle, bool do_notify) {}
-static inline void scx_settle_pick(struct rq *rq) {}
+static inline void scx_settle_pick(struct rq *rq, struct task_struct *next) {}
 
 #endif	/* CONFIG_SCHED_CLASS_EXT */
 
-- 
2.56.1.987.g2ec0ab4260-goog

