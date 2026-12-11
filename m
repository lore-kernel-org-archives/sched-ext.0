Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016172;
	b=JyJM5zNTdTRk40XFhNM/UyzLCcsonA5BFx9/31j1zlC+CsMSlARm4dwXnyVVQi/Lg164
	 2+1iqVDxZeDi3DoWBwec5qdmFdcCDK2r8ncn6A/N/UgwTJBtYyiDS/Eii9JtGW1K7ma/P
	 8P/QkyBzKdjtG0mn1+HYWi/E1RilBmkcZ/yigxAPchUJlUinOJofmzdDExBhND7V62heN
	 kY9sLWjd9EXg6PGa3+7XMXh2W7wP+sU0OH9rAkYHowUoV5fQiHYmHa9mnr0/frrzJSF8P
	 KDgq2DhGrnPre++84Nsn+sf5/PAXf01XvxcDtEkEThM3PFpjN6w2QfkPEVdMxAdBkzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QpZCmPHtD3faflE7uwNRhmjqaWe07Lc5EVdsuPM/XNM=;
	b=5i3oQZEINnMZ5Yta4Tr4KAflXG/CkyYNzYGMTExlAIbLfh/4wNC8mKD3nhC+DsCtb+0E
	 Bj7bMQ+jXtCeUg03646vQLMTC6yxxeU3eoFLWcYQIgceXTKjxx472D36X7vILsNh6aZ8O
	 64aUdP1Roi1AIGtHnPZiTFtyKMjpw9h/Y0D9X6C42EKKNkpzIF4lkKHTb0SC0Z+8I8DZU
	 VliVB9Zp5bZkV+EW5Qu1vTKpPcE8wtAyxrVhPJndhQ747n72fmt0WHduOlwT4a35PJx6e
	 qF0T6AbMJT0S953KBBrcDpQPeErKEhPetXi/AIsCjuwvwKhfIdmV9oSaFGJto3r6C2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=THBCmmBZ;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F84C606A32F
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 19:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F84C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=THBCmmBZ
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc23a9d3ddso11400655e9.1
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 11:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016171; x=1797620971; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QpZCmPHtD3faflE7uwNRhmjqaWe07Lc5EVdsuPM/XNM=;
        b=THBCmmBZ29b1Mrr2ZZ9W+kKV1vTwW06aBVqhmdTSQSoEyFdX+0jl03eY5xuttI2up5
         K/6c5SgoIimIXX0t6HOdVaPR8aD8B3KME//kyCOzSGdFEyXV3zXge0kEMu+CSyuZHxYh
         MO++KBt3YHZmhB2WGx6UulEW30/Xccw9Q7ADKv793o+7j0LXu+fsbbgfT+Mr02lFwS4J
         QNMCijsZJ9ZRdZmGZ6G+Kizizz/+0ZCiTZWxkEBRJbvg9nyJHxCR5n2BfiIVuljl4/Rf
         qKcRJIGZSgS1nx5/c4dlnSE4Oq6L3vStWuty+tUo1AWMCdPSmq7MEsVNKHEdUQp+TYWF
         4yVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016171; x=1797620971;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QpZCmPHtD3faflE7uwNRhmjqaWe07Lc5EVdsuPM/XNM=;
        b=SdzVkBGz1aZ6XklXlwK6qDvaZ/PLEpqhc0yAGcsXNyRdgJqbRsGrqVU3svlb/Wrufx
         /H6CJKfRSaF89XsMlQWo+B1PtVDTqzTE5KnkLH7sJFdTSuFaxFzAtKD3H590VCk+Hn8R
         RocM0u7q39Apnw3Zg5BfBItQh9DEtywvNhDXfCIrT3PKjP2D5MvcfAeBNdO/wtjGvjrM
         HBuynJ6/BI4F2ROweuywtHY4eyAKwYCDT9N6MI+5U4BtihL1AQNdqlRz6GSC8Ha3XxHP
         J/E+3rQO1s/3orP3gAhZ9s6bxDXRQWDlDR5uDiFq9TKZ54Ie5huGL2yW/O11BI8h5tUJ
         23oQ==
X-Forwarded-Encrypted: i=1; AL+hErH8hiKuB0u/Bd6EtY6RU8bvNrEoP/JEvtdhXRZ/xSE5ENF7PXPzbqWsHqGTjrX+DM6d3y0dyONifw4=@lists.linux.dev
X-Gm-Message-State: APuU4Z+i0iprlynA2XpKQBZWiv3Z6bjoA18dakp0teJWWVRn3xrVbzw0
	u8/basD6n3LmlBfBvjjdiww/Nbdck1sy1FgkJtQ83kGiw3aJ8yYZnUaEfqpfKSk505pomPwv/bB
	lOA95TJM0y9m0lg==
X-Received: from wmoo26.prod.google.com ([2002:a05:600d:11a:b0:4bb:7ad9:3047])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:548d:b0:4bb:f744:73d5 with SMTP id 5b1f17b1804b1-4bc27a20102mr72207965e9.18.1797016170867;
 Fri, 11 Dec 2026 11:09:30 -0800 (PST)
Date: Fri, 11 Dec 2026 19:09:26 +0000
In-Reply-To: <20261211190756.2674089-1-jpiecuch@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211190756.2674089-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211190756.2674089-4-jpiecuch@google.com>
Subject: [PATCH 3/4] sched_ext: Don't lose kicks arriving during dispatch_one()
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dispatch_one() can drop rq->lock, for example to pull a task from a
remote runqueue or process an ecaps sync. If a kick arrives during that
lock drop, kick_one_cpu() and kick_one_cpu_if_idle() only call
resched_curr() or scx_resched_curr_lazy() to set need_resched on
rq->curr.

On the non-core-scheduling pick path, dispatch_pick() does not restart
selection after a lock drop. Once pick_next_task() returns, __schedule()
calls clear_tsk_need_resched(prev) and erases the kick. Depending on the
kick type and the dispatch outcome, losing the kick can cause one of
three failures:

- SCX_KICK_IDLE or a plain kick: if dispatch_one() returns SCX_DSP_NONE
  and the CPU goes idle, it skips re-running ops.dispatch(). On an
  idle->idle re-pick, ops.update_idle(cpu, true) does not fire, so tasks
  queued on non-local DSQs stay stranded until the watchdog aborts.
- SCX_KICK_PREEMPT[_LAZY]: if dispatch_one() keeps @prev, keep-last makes
  do_pick_task_scx() refill @prev's zeroed slice, or scx_rescue_keep()
  restores a rescuee's remaining slice. Either path undoes the preemption
  once __schedule() clears need_resched.
- SCX_KICK_WAIT: if dispatch_one() keeps @prev (SCX_DSP_PREV),
  put_prev_task_scx() does not run. Because kick_one_cpu() snapshotted
  the already-bumped rq->scx.kick_sync, kick_sync_wait_bal_cb() stalls
  until @prev's slice expires.

Add SCX_RQ_DISPATCH_KICKED and SCX_RQ_DISPATCH_PREEMPTED to enum
scx_rq_flags:

- When SCX_RQ_IN_DISPATCH is set, set SCX_RQ_DISPATCH_KICKED in
  kick_one_cpu() and kick_one_cpu_if_idle(). In kick_one_cpu(), also set
  SCX_RQ_DISPATCH_PREEMPTED when SCX_KICK_PREEMPT[_LAZY] zeroes
  rq->donor->scx.slice.
- Clear both flags on entry to and exit from dispatch_one().
- If scx_dispatch_sched() returns SCX_DSP_NONE with
  SCX_RQ_DISPATCH_KICKED set, return SCX_DSP_RETRY from __dispatch_one()
  before keep-last or scx_rescue_keep() runs.
- If __dispatch_one() returns neither SCX_DSP_LOCAL nor SCX_DSP_RETRY
  with SCX_RQ_DISPATCH_KICKED set, override the verdict to SCX_DSP_RETRY
  in dispatch_one(). If the verdict is SCX_DSP_PREV and
  SCX_RQ_DISPATCH_PREEMPTED is set, zero any stale slice refill on @prev.
  If SCX_RQ_DISPATCH_PREEMPTED is clear, leave @prev's slice intact so
  non-preempting or preempt-denied kicks do not expire it.

Returning SCX_DSP_RETRY from __dispatch_one() skips keep-last and
scx_rescue_keep(). Returning it from dispatch_one() makes
do_pick_task_scx() return RETRY_TASK before its slice refill runs. This
matches how rq_modified_above() and dispatch_core_pick() restart
selection after rq->lock drops. The restarted pick advances
rq->scx.kick_sync for SCX_KICK_WAIT and sees the zeroed slice for
SCX_KICK_PREEMPT[_LAZY]. It then re-runs ops.dispatch() for SCX_KICK_IDLE
and plain kicks.

Fixes: 81aae789181b ("sched_ext: Implement scx_bpf_kick_cpu() and task preemption support")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext/ext.c | 39 ++++++++++++++++++++++++++++++++++++---
 kernel/sched/sched.h   |  2 ++
 2 files changed, 38 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index e52bf1b4f18f..2737ffada33a 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -3505,6 +3505,13 @@ static enum scx_dsp_verdict __dispatch_one(struct rq *rq, struct task_struct *pr
 		return SCX_DSP_RETRY;
 	if (verdict != SCX_DSP_NONE)
 		return verdict;
+	/*
+	 * If a kick landed while rq->lock was dropped during dispatch, restart
+	 * before keep-last or scx_rescue_keep() retains @prev or __schedule()
+	 * clears need_resched.
+	 */
+	if (unlikely(rq->scx.flags & SCX_RQ_DISPATCH_KICKED))
+		return SCX_DSP_RETRY;
 
 	/*
 	 * Didn't find another task to run. Keep running @prev unless its own
@@ -3557,9 +3564,26 @@ static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev
 
 	lockdep_assert_rq_held(rq);
 	rq->scx.flags |= SCX_RQ_IN_DISPATCH;
+	rq->scx.flags &= ~(SCX_RQ_DISPATCH_KICKED | SCX_RQ_DISPATCH_PREEMPTED);
 
 	verdict = __dispatch_one(rq, prev);
 
+	/*
+	 * If a kick landed while rq->lock was dropped during dispatch and
+	 * __dispatch_one() produced no local DSQ task, restart the pick. If
+	 * the kick preempted @prev, clear any stale slice refill on @prev.
+	 * Otherwise leave @prev's slice intact and still retry so kicks such
+	 * as %SCX_KICK_WAIT advance kick_sync.
+	 */
+	if (verdict != SCX_DSP_LOCAL && verdict != SCX_DSP_RETRY &&
+	    unlikely(rq->scx.flags & SCX_RQ_DISPATCH_KICKED)) {
+		if (verdict == SCX_DSP_PREV &&
+		    (rq->scx.flags & SCX_RQ_DISPATCH_PREEMPTED) &&
+		    prev->scx.slice)
+			scx_set_task_slice(prev, 0);
+		verdict = SCX_DSP_RETRY;
+	}
+
 	/*
 	 * @rq may have extra IMMED tasks without reenq scheduled:
 	 *
@@ -3578,7 +3602,8 @@ static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev
 		     rq->scx.nr_immed))
 		scx_schedule_reenq_local(rq, 0);
 
-	rq->scx.flags &= ~SCX_RQ_IN_DISPATCH;
+	rq->scx.flags &= ~(SCX_RQ_IN_DISPATCH | SCX_RQ_DISPATCH_KICKED |
+			   SCX_RQ_DISPATCH_PREEMPTED);
 	return verdict;
 }
 
@@ -9747,6 +9772,8 @@ static bool kick_one_cpu(s32 cpu, struct scx_sched_pcpu *pcpu, struct rq *this_r
 					immediate = true;
 				} else if (unlikely(!scx_set_task_slice(rq->donor, 0))) {
 					__scx_add_event(pcpu->sch, SCX_EV_SLICE_DENIED, 1);
+				} else if (rq->scx.flags & SCX_RQ_IN_DISPATCH) {
+					rq->scx.flags |= SCX_RQ_DISPATCH_PREEMPTED;
 				}
 			}
 			cpumask_clear_cpu(cpu, pcpu->cpus_to_preempt);
@@ -9766,6 +9793,9 @@ static bool kick_one_cpu(s32 cpu, struct scx_sched_pcpu *pcpu, struct rq *this_r
 			resched_curr(rq);
 		else
 			scx_resched_curr_lazy(rq);
+
+		if (rq->scx.flags & SCX_RQ_IN_DISPATCH)
+			rq->scx.flags |= SCX_RQ_DISPATCH_KICKED;
 	} else {
 		/* a kickable cpu was skipped solely for the missing caps */
 		if (kickable)
@@ -9792,10 +9822,13 @@ static void kick_one_cpu_if_idle(s32 cpu, struct scx_sched_pcpu *pcpu,
 	/* idle kicks need baseline access too, see kick_one_cpu() */
 	if (!can_skip_idle_kick(rq) &&
 	    (cpu_online(cpu) || cpu == cpu_of(this_rq))) {
-		if (likely(!scx_missing_caps(pcpu->sch, cpu, SCX_CAP_BASE)))
+		if (likely(!scx_missing_caps(pcpu->sch, cpu, SCX_CAP_BASE))) {
 			resched_curr(rq);
-		else
+			if (rq->scx.flags & SCX_RQ_IN_DISPATCH)
+				rq->scx.flags |= SCX_RQ_DISPATCH_KICKED;
+		} else {
 			__scx_add_event(pcpu->sch, SCX_EV_SUB_KICK_DENIED, 1);
+		}
 	}
 
 	scx_rq_lock_drop(rq);
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 017ebb5308df..3fdacdbcfa5e 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -808,6 +808,8 @@ enum scx_rq_flags {
 
 	SCX_RQ_IN_WAKEUP	= 1 << 16,
 	SCX_RQ_IN_DISPATCH	= 1 << 17,
+	SCX_RQ_DISPATCH_KICKED	= 1 << 18, /* kicked while in dispatch_one() */
+	SCX_RQ_DISPATCH_PREEMPTED = 1 << 19, /* preempted while in dispatch_one() */
 };
 
 /* per-rq rescue execution state, see scx_rescue_timerfn() */
-- 
2.56.1.987.g2ec0ab4260-goog

