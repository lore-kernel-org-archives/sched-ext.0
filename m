Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310318;
	b=yOQeOpZ+k8/arD4PJbEpNiAf4UF7RT3HURoanLspa27LRTXwKlpUmmZQPYT3Ub/AJUYf
	 ssiupSujExBCPliOqFywr6ZsguxLFPB/hqhu7KwfJNsv15TrhhWedMYdjd76njQyMVB0C
	 MzZMj8eF+UBWary6GaAAWgFwMjtwBgCMA61nzAhviWHF/7PSbAkl4Gz8aM5g3gu1csqPw
	 uPZeD3uJlbeLp4x619OGTAgSTUyFWTyZKVdSwwyHUMFEAJkU66zgGR2nzM9oKxn/aP8vi
	 DQ5Ssr8XbqJjCIVLMj1hi9ZoyID7DN5Pyz1r+oCV1pQ+jCxzKSRKHeOyUuBvKGbnBSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310318;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:Feedback-ID:X-Zoho-CM-AccountID:
	 X-ZohoMailClient;
	bh=G5944Z4Cn0mzJAb4LyXO1XxD3KLEYwUVVq8Bni2ZDFA=;
	b=QARkFwfHr+VnLn/eufrrf0y2o1GXY3aNzsChmUYu0jKbviL4c1OrjcDKMp67z3Nuo/eZ
	 WhMRtw/6fr/zB8xmTESuyR+EkfV57W6i7zo6Mc4vpMFGVp4KyY5hLcaLayUk/RS+DGPLc
	 d1skUTRzrYeFNKwP+mPLWcmhPM6ulzPsDl2quQee33Lz/yX637rARaRIZz22y++GNkUY6
	 JhDsMPwHEz9Xp4C0N0WrFcUxiqk26yFzZ/M7eFWxr60RVyxROH+bK95O7sy1d5HOuYoHY
	 KRBp9AjKnilXB67WVrXwU4mt6R6mKuA63F0G+5+4i/I5yB0+Ds61Lk0e149tPyPESkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zohomail.com;
	spf=pass smtp.mailfrom=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=Lh6TZD5N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.91
Received: from sender5-pp-o91.zoho.com (sender5-pp-o91.zoho.com [165.173.182.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC266606A31A
	for <sched-ext@lists.linux.dev>; Sat, 26 Dec 2026 18:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC266606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zohomail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zohomail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=Lh6TZD5N
ARC-Seal: i=1; a=rsa-sha256; t=1798310283; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=A9Fbz3WDoG5zNGxukRirYJbw/yuMimfNCwIk2IlyQ/EmK6/0gF+45yvwpMZzoIvCpwhDGydkOwzjq8JhWGFqzgbiMpw0/ELj1YDKEObU85FpBhh8ZFfCgwUPNGRrROXRGDHLmIvQsRghzHb0utoEWWMyZfax1EOaRRoUui28u4k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798310283; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=G5944Z4Cn0mzJAb4LyXO1XxD3KLEYwUVVq8Bni2ZDFA=; 
	b=Dk4Kqbq6JcOMbj3auJivUCvtAkaGegwJWSFYW1dpkEBZPXy2bXMT7RwLT4X8kJQ4p1v3F/rf2OhyoSCqOr59SzARZgsJUSbCYMGlI6FF0Ayo/ImOAPhrt+q7nqsmTJu8gQSF42+Q6V9slenCBLUAMfjfAv1sNX0bMdt2F2wwEfU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=kingxukai@zohomail.com;
	dmarc=pass header.from=<kingxukai@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=Lh6TZD5NmPdEhJ/GjoS71ABV2ICSCYMDY1Pf+xpOlaCAOHwaxDDcoF2kEiD9VL4aK1/Q0QwZT71gW4h6tgie2rTY7TPbJlLps+xiLCDiL5hNjf0i6wT7RkAykU1jqOj6p4bjmhNLX2YBCyKQGmZ3z2mmaOQoa7FXcj6gCwtkQw0=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=G5944Z4Cn0mzJAb4LyXO1XxD3KLEYwUVVq8Bni2ZDFA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798310280350147.3660490399999;
	Sat, 26 Dec 2026 10:38:00 -0800 (PST)
From: Xukai Wang <kingxukai@zohomail.com>
Date: Sun, 27 Dec 2026 02:37:37 +0800
Subject: [PATCH RFC v4] sched/core: Separate task selection from donor
 commit
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com>
X-B4-Tracking: v=1; b=H4sIAHEJMGsC/22Oy07DMBBFfyXyGiO/YjtdISHxAWwRCz/GxBWpi
 51GLVX+HWMqAVWXd3TPuXNGBXKEgjbdGWVYYolpV4O465Abze4NcPQ1I0aYJIooXNwIHu9zOp6
 wEERYCYMyfkCV2GcI8dhsL+j56RG9/hzLwW7Bzd+eSy3Dx6FuzZeuNQWwS9MU501HnQ3UG6+U5
 dxKI7kHoRn1WjphFHWS9Io51+xjLHPKp/b/Qpvs5qsLxQT3A9M2SA8+kIfPNKbJxPf7uttUC/u
 DU/4fZxVXbKCKEM0k5zdw/otrdrXOMcXUBMmN6w308gpf1/ULz48lxYoBAAA=
X-Change-ID: 20260707-sched-proxy-4404b6e97ad9
To: Ingo Molnar <mingo@redhat.com>, John Stultz <jstultz@google.com>, 
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>
Cc: linux-kernel@vger.kernel.org, Xukai Wang <kingxukai@zohomail.com>, 
 Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
 Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
 sched-ext@lists.linux.dev
X-Mailer: b4 0.15.2
Feedback-ID: zu080112275cf380da1daee28288b1162c000074741e4a658046c94bec2904ab40026597562f0a4acae9b56e:ZohoMail
X-Zoho-CM-AccountID: 2ee5dd3c83366259b2ba1e9826250ffebed1ef2dd213857d649ad25aba73b429
X-ZohoMailClient: External

Currently, pick_next_task() both selects the next task and installs
its scheduling context through put_prev_set_next_task().
__schedule() then publishes the selected donor before attempting
proxy resolution.

With proxy execution, however, selecting a donor does not necessarily
establish the next execution context. Publishing rq->donor before
proxy resolution completes makes it serve both as the committed
scheduling context and as a provisional donor awaiting resolution.

This becomes particularly apparent now that sched_ext supports proxy
execution: ops.running() has to be deferred for blocked donors, as
the selected donor may never be used as the next scheduling context.

More generally, abandoning such a pick is not just a matter of
replacing rq->donor. The scheduling class callbacks are not inverse
operations. For example, set_next_task_fair() moves the selected task
to the head of the MRU list, which put_prev_task_fair() does not undo.

A cleaner model would be to:

1. Separate task selection from scheduling context commitment.
   Commit the selected donor only after proxy resolution succeeds.

2. Give rq->donor a consistent meaning as the last committed
   scheduling context. Pass the selected donor explicitly to
   functions that need it before commitment.

For a blocked pick that resolves successfully, the simplified call
ordering changes as follows:

    Before                          After
    ------                          -----
    pick_next_task()                pick_next_task()
      put_prev_set_next_task()       find_proxy_task()
    rq_set_donor()                   put_prev_set_next_task()
    find_proxy_task()                rq_set_donor()

An additional benefit of this approach is that when proxy resolution
requires a temporary switch to idle, the pending pick can be
abandoned and idle committed instead.

This allows sched_ext to scope its proxy-idle handling to the idle
commit itself, rather than tracking a provisional donor throughout
proxy resolution.

To keep this change focused on scheduling context commitment, retain
the existing post-publication ops.running() path for donors that
remain blocked. Further changes to the callback ordering and its
interaction with the BPF interfaces can be discussed separately.

Signed-off-by: Xukai Wang <kingxukai@zohomail.com>
---
Changes in v4:
- Rebase onto tip/sched/core (1cbf1dad77b3).
- Rework the motivation around separating task selection from donor
  commit and clarifying the publication semantics of rq->donor.
- Restructure __schedule() to use a single sched_proxy_exec()
  conditional.
- Move core balance queuing to the commit path and exclude offline
  CPUs.
- Keep the selected DL-server state in rq->dl_server during proxy
  resolution, and discard it on abandoned picks or temporary idle
  commits.
- Adapt to sched_ext proxy execution support by replacing
  SCX_RQ_PROXY_PENDING with state scoped to the proxy idle commit.
- Distinguish same-donor and different-donor idle commits to preserve
  the IMMED reenqueue behavior.
- Retain deferred ops.running() for donors that remain blocked.
  Donors unblocked during proxy resolution follow the regular
  ops.running() path.
- Link to v3: https://patch.msgid.link/20260827-sched-proxy-v3-1-1af63ac5ae56@zohomail.com

Changes in v3:
- Add the motivation and retry-frequency measurements previously posted
in the v1 discussion.
- Preserve rq->dl_server == NULL while find_proxy_task() is running by
saving and clearing the candidate DL-server state around proxy
resolution and restoring it only on success.
- Make the donor/execution-task distinction explicit in __schedule().
- Preserve the existing DL-server/accounting ordering by doing the
common put_prev_set_next_task() before the same-donor sched-class
callback refresh.
- Fix a W=1 !CONFIG_SCHED_PROXY_EXEC unused-function warning reported by
the kernel test robot.
- Link to v2: https://patch.msgid.link/20260713-sched-proxy-v2-0-729170082633@zohomail.com

Changes in v2:
- Move the final put_prev_set_next_task()/rq_set_donor() after the
  proxy/non-proxy branches.
- Move zap_balance_callbacks() from the NULL/idle proxy-resolution
  paths into proxy_resched_idle(), next to the idle commit.
- Link to v1: https://patch.msgid.link/20260707-sched-proxy-v1-0-5928bf6dedf0@zohomail.com

To: Ingo Molnar <mingo@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>
To: Juri Lelli <juri.lelli@redhat.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
To: Dietmar Eggemann <dietmar.eggemann@arm.com>
To: Steven Rostedt <rostedt@goodmis.org>
To: Ben Segall <bsegall@google.com>
To: Mel Gorman <mgorman@suse.de>
To: Valentin Schneider <vschneid@redhat.com>
To: K Prateek Nayak <kprateek.nayak@amd.com>
To: Tejun Heo <tj@kernel.org>
To: David Vernet <void@manifault.com>
To: Andrea Righi <arighi@nvidia.com>
To: Changwoo Min <changwoo@igalia.com>
Cc: linux-kernel@vger.kernel.org
Cc: sched-ext@lists.linux.dev
---
 kernel/sched/core.c    | 148 +++++++++++++++++++++++++------------------------
 kernel/sched/ext/ext.c |  58 ++++++++++---------
 kernel/sched/ext/ext.h |   7 +++
 kernel/sched/sched.h   |   3 +-
 4 files changed, 113 insertions(+), 103 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4d6353082339..2eb0216de501 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -5197,6 +5197,7 @@ static inline void finish_task(struct task_struct *prev)
 	smp_store_release(&prev->on_cpu, 0);
 }
 
+#ifdef CONFIG_SCHED_PROXY_EXEC
 /*
  * Only called from __schedule context
  *
@@ -5224,6 +5225,7 @@ static void zap_balance_callbacks(struct rq *rq)
 	}
 	rq->balance_callback = found ? &balance_push_callback : NULL;
 }
+#endif
 
 static void do_balance_callbacks(struct rq *rq, struct balance_callback *head)
 {
@@ -6294,7 +6296,6 @@ __pick_next_task(struct rq *rq, struct rq_flags *rf)
 		if (!p)
 			p = pick_task_idle(rq, rf);
 
-		put_prev_set_next_task(rq, rq->donor, p);
 		return p;
 	}
 
@@ -6305,10 +6306,8 @@ __pick_next_task(struct rq *rq, struct rq_flags *rf)
 		p = class->pick_task(rq, rf);
 		if (unlikely(p == RETRY_TASK))
 			goto restart;
-		if (p) {
-			put_prev_set_next_task(rq, rq->donor, p);
+		if (p)
 			return p;
-		}
 	}
 
 	BUG(); /* The idle class should always have a runnable task. */
@@ -6355,8 +6354,6 @@ static inline struct task_struct *pick_task(struct rq *rq, struct rq_flags *rf)
 
 extern void task_vruntime_update(struct rq *rq, struct task_struct *p, bool in_fi);
 
-static void queue_core_balance(struct rq *rq);
-
 static struct task_struct *
 pick_next_task(struct rq *rq, struct rq_flags *rf)
 	__must_hold(__rq_lockp(rq))
@@ -6404,7 +6401,7 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 		rq->dl_server = rq->core_dl_server;
 		rq->core_pick = NULL;
 		rq->core_dl_server = NULL;
-		goto out_set_next;
+		goto out_return_next;
 	}
 
 	prev_balance(rq, rf);
@@ -6465,7 +6462,7 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 			 */
 			WARN_ON_ONCE(fi_before);
 			task_vruntime_update(rq, next, false);
-			goto out_set_next;
+			goto out_return_next;
 		}
 	}
 
@@ -6612,12 +6609,8 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 		resched_curr(rq_i);
 	}
 
-out_set_next:
+out_return_next:
 	rq->core->core_pick_in_flight--;
-	put_prev_set_next_task(rq, rq->donor, next);
-	if (rq->core->core_forceidle_count && next == rq->idle)
-		queue_core_balance(rq);
-
 	return next;
 }
 
@@ -6725,15 +6718,12 @@ static DEFINE_PER_CPU(struct balance_callback, core_balance_head);
 
 static void queue_core_balance(struct rq *rq)
 {
-	if (!sched_core_enabled(rq))
+	if (!forced_idle_rq(rq) || cpu_is_offline(cpu_of(rq)))
 		return;
 
 	if (!rq->core->core_cookie)
 		return;
 
-	if (!rq->nr_running) /* not forced idle */
-		return;
-
 	queue_balance_callback(rq, &per_cpu(core_balance_head, rq->cpu), sched_core_balance);
 }
 
@@ -6852,6 +6842,7 @@ static inline void sched_core_cpu_dying(unsigned int cpu)
 static inline void sched_core_cpu_starting(unsigned int cpu) {}
 static inline void sched_core_cpu_deactivate(unsigned int cpu) {}
 static inline void sched_core_cpu_dying(unsigned int cpu) {}
+static inline void queue_core_balance(struct rq *rq) {}
 
 static struct task_struct *
 pick_next_task(struct rq *rq, struct rq_flags *rf)
@@ -6934,32 +6925,45 @@ static inline void proxy_set_task_cpu(struct task_struct *p, int cpu)
 	p->wake_cpu = wake_cpu;
 }
 
-static inline struct task_struct *proxy_resched_idle(struct rq *rq)
+static inline struct task_struct *
+proxy_resched_idle(struct rq *rq, struct task_struct *donor)
 {
-	put_prev_set_next_task(rq, rq->donor, rq->idle);
+	struct task_struct *prev_donor = rq->donor;
+
+	/* Do not attach the candidate's DL server to idle. */
+	rq->dl_server = NULL;
+	scx_set_proxy_idle(rq, prev_donor, donor);
+	put_prev_set_next_task(rq, prev_donor, rq->idle);
+	scx_clear_proxy_idle(rq);
+
 	rq->next_class = &idle_sched_class;
 	rq_set_donor(rq, rq->idle);
 	set_tsk_need_resched(rq->idle);
+
+	/*
+	 * A proxy retry need not drop the rq lock. Zap callbacks here
+	 * rather than relying on proxy_release_rq_lock().
+	 */
+	zap_balance_callbacks(rq);
 	return rq->idle;
 }
 
-static void proxy_deactivate(struct rq *rq, struct task_struct *donor)
+static void proxy_deactivate(struct rq *rq, struct task_struct *p,
+			     struct task_struct *donor)
 {
-	unsigned long state = READ_ONCE(donor->__state);
+	unsigned long state = READ_ONCE(p->__state);
 
 	WARN_ON_ONCE(state == TASK_RUNNING);
-	WARN_ON_ONCE(donor->blocked_on);
+	WARN_ON_ONCE(p->blocked_on);
 	/*
-	 * Because we got donor from pick_next_task(), it is *crucial*
-	 * that we call proxy_resched_idle() before we deactivate it.
-	 * As once we deactivate donor, donor->on_rq is set to zero,
-	 * which allows ttwu() to immediately try to wake the task on
-	 * another rq. So we cannot use *any* references to donor
-	 * after that point. So things like cfs_rq->curr or rq->donor
-	 * need to be changed from next *before* we deactivate.
+	 * If @p is the current donor, drop rq and class-current
+	 * references before block_task(). Once p->on_rq is cleared,
+	 * ttwu() may move @p to another rq.
 	 */
-	proxy_resched_idle(rq);
-	block_task(rq, donor, state);
+	if (p == rq->donor)
+		proxy_resched_idle(rq, donor);
+
+	block_task(rq, p, state);
 }
 
 /*
@@ -6994,16 +6998,8 @@ static inline void proxy_release_rq_lock(struct rq *rq, struct rq_flags *rf)
 	__releases(__rq_lockp(rq))
 {
 	/*
-	 * The class scheduler may have queued a balance callback
-	 * from pick_next_task() called earlier.
-	 *
-	 * So here we have to zap callbacks before unlocking the rq
-	 * as another CPU may jump in and call sched_balance_rq
-	 * which can trip the warning in rq_pin_lock() if we
-	 * leave callbacks set.
-	 *
-	 * After we later reaquire the rq lock, we will force __schedule()
-	 * to pick_again, so the callbacks will get re-established.
+	 * Another CPU may take the rq lock before we repick. Do not
+	 * leave ordinary balance callbacks pending across the lock drop.
 	 */
 	zap_balance_callbacks(rq);
 	rq_unpin_lock(rq, rf);
@@ -7031,7 +7027,8 @@ static inline void proxy_reacquire_rq_lock(struct rq *rq, struct rq_flags *rf)
  * and leave that CPU to sort things out.
  */
 static void proxy_migrate_task(struct rq *rq, struct rq_flags *rf,
-			       struct task_struct *p, int target_cpu)
+			       struct task_struct *p, struct task_struct *donor,
+			       int target_cpu)
 	__must_hold(__rq_lockp(rq))
 {
 	struct rq *target_rq = cpu_rq(target_cpu);
@@ -7039,17 +7036,10 @@ static void proxy_migrate_task(struct rq *rq, struct rq_flags *rf,
 
 	lockdep_assert_rq_held(rq);
 	/*
-	 * Since we are migrating a blocked donor, it could be rq->donor,
-	 * and we want to make sure there aren't any references from this
-	 * rq to it before we drop the lock. This avoids another cpu
-	 * jumping in and grabbing the rq lock and referencing rq->donor
-	 * or cfs_rq->curr, etc after we have migrated it to another cpu,
-	 * and before we pick_again in __schedule.
-	 *
-	 * So call proxy_resched_idle() to drop the rq->donor references
-	 * before we release the lock.
+	 * Abandon the pick and commit idle before migrating the chain:
+	 * it may contain rq->donor, and we will drop the rq lock.
 	 */
-	proxy_resched_idle(rq);
+	proxy_resched_idle(rq, donor);
 	for (; p; p = p->blocked_donor) {
 		WARN_ON(p == rq->curr);
 		deactivate_task(rq, p, DEQUEUE_NOCLOCK);
@@ -7231,7 +7221,7 @@ find_proxy_task(struct rq *rq, struct task_struct *donor, struct rq_flags *rf)
 
 	if (owner && !sched_cpu_cookie_match(rq, owner)) {
 		if (curr_in_chain)
-			return proxy_resched_idle(rq);
+			return proxy_resched_idle(rq, donor);
 		p = donor; /* Deactivate the donor, not the runnable owner */
 		clear_task_blocked_on(p, NULL);
 		goto deactivate;
@@ -7239,12 +7229,12 @@ find_proxy_task(struct rq *rq, struct task_struct *donor, struct rq_flags *rf)
 	return owner;
 
 resched_idle:
-	return proxy_resched_idle(rq);
+	return proxy_resched_idle(rq, donor);
 deactivate:
-	proxy_deactivate(rq, p);
+	proxy_deactivate(rq, p, donor);
 	return NULL;
 migrate_task:
-	proxy_migrate_task(rq, rf, p, owner_cpu);
+	proxy_migrate_task(rq, rf, p, donor, owner_cpu);
 	return NULL;
 }
 #else /* SCHED_PROXY_EXEC */
@@ -7297,7 +7287,7 @@ find_proxy_task(struct rq *rq, struct task_struct *donor, struct rq_flags *rf)
  */
 static void __sched notrace __schedule(int sched_mode)
 {
-	struct task_struct *prev, *next;
+	struct task_struct *prev, *next, *donor;
 	/*
 	 * On PREEMPT_RT kernel, SM_RTLOCK_WAIT is noted
 	 * as a preemption by schedule_debug() and RCU.
@@ -7387,27 +7377,34 @@ static void __sched notrace __schedule(int sched_mode)
 
 pick_again:
 	assert_balance_callbacks_empty(rq);
-	next = pick_next_task(rq, &rf);
-	rq->next_class = next->sched_class;
+
+	donor = pick_next_task(rq, &rf);
+	next = donor;
+
 	if (sched_proxy_exec()) {
 		struct task_struct *prev_donor = rq->donor;
 
-		rq_set_donor(rq, next);
-		next->blocked_donor = NULL;
-		if (unlikely(next->is_blocked)) {
-			next = find_proxy_task(rq, next, &rf);
+		donor->blocked_donor = NULL;
+
+		if (unlikely(donor->is_blocked)) {
+			next = find_proxy_task(rq, donor, &rf);
 			if (!next) {
-				zap_balance_callbacks(rq);
+				rq->dl_server = NULL;
 				goto pick_again;
 			}
+
 			if (next == rq->idle) {
-				zap_balance_callbacks(rq);
 				scx_proxy_reenqueue_retry(rq, next);
 				goto keep_resched;
 			}
 		}
-		if (rq->donor == prev_donor && prev != next) {
-			struct task_struct *donor = rq->donor;
+
+		put_prev_set_next_task(rq, prev_donor, donor);
+		if (donor == rq->idle)
+			queue_core_balance(rq);
+		rq->next_class = donor->sched_class;
+
+		if (donor == prev_donor && prev != next) {
 			/*
 			 * When transitioning like:
 			 *
@@ -7415,18 +7412,25 @@ static void __sched notrace __schedule(int sched_mode)
 			 * donor:    B            B
 			 * curr:     A          B or C
 			 *
-			 * then put_prev_set_next_task() will not have done
-			 * anything, since B == B. However, A might have
-			 * missed a RT/DL balance opportunity due to being
-			 * on_cpu.
+			 * put_prev_set_next_task() only called set_next_task()
+			 * with SNT_REPICK. Run the full put/set pair since A
+			 * might have missed an RT/DL balance opportunity due
+			 * to being on_cpu.
 			 */
 			donor->sched_class->put_prev_task(rq, donor, donor);
 			donor->sched_class->set_next_task(rq, donor, SNT_PICK);
 		}
+
+		rq_set_donor(rq, donor);
+
 		scx_proxy_donor_start(rq);
 		scx_proxy_reenqueue_retry(rq, next);
 	} else {
-		rq_set_donor(rq, next);
+		put_prev_set_next_task(rq, rq->donor, donor);
+		if (donor == rq->idle)
+			queue_core_balance(rq);
+		rq->next_class = donor->sched_class;
+		rq_set_donor(rq, donor);
 	}
 
 picked:
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 81018f6fa45c..90f205b6e6fc 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -3601,6 +3601,24 @@ static void scx_start_task_running(struct rq *rq, struct task_struct *p)
 	p->scx.flags |= SCX_TASK_RUN_TRACKED;
 }
 
+void scx_set_proxy_idle(struct rq *rq, struct task_struct *prev_donor,
+			struct task_struct *donor)
+{
+	lockdep_assert_rq_held(rq);
+
+	rq->scx.flags |= SCX_RQ_PROXY_IDLE;
+	if (prev_donor == donor)
+		rq->scx.flags |= SCX_RQ_PROXY_IDLE_SAME_DONOR;
+	else
+		rq->scx.flags &= ~SCX_RQ_PROXY_IDLE_SAME_DONOR;
+}
+
+void scx_clear_proxy_idle(struct rq *rq)
+{
+	lockdep_assert_rq_held(rq);
+	rq->scx.flags &= ~(SCX_RQ_PROXY_IDLE | SCX_RQ_PROXY_IDLE_SAME_DONOR);
+}
+
 static void kick_sync_wait_bal_cb(struct rq *rq);
 
 static void set_next_task_scx(struct rq *rq, struct task_struct *p, enum snt_e type)
@@ -3608,16 +3626,6 @@ static void set_next_task_scx(struct rq *rq, struct task_struct *p, enum snt_e t
 	bool first = type == SNT_PICK;
 	bool can_stop_tick;
 
-	/*
-	 * A blocked pick is provisional until proxy resolution completes, see
-	 * put_prev_task_scx(). A retry can repick the same donor, so
-	 * SNT_REPICK must set it again.
-	 */
-	rq->scx.flags &= ~SCX_RQ_PROXY_PENDING;
-	if (sched_proxy_exec() && p->is_blocked &&
-	    (type == SNT_PICK || type == SNT_REPICK))
-		rq->scx.flags |= SCX_RQ_PROXY_PENDING;
-
 	/*
 	 * Defer the kick_sync wait to a balance callback which can drop rq lock
 	 * and enable IRQs. Waiting directly in the pick path would deadlock
@@ -3650,14 +3658,9 @@ static void set_next_task_scx(struct rq *rq, struct task_struct *p, enum snt_e t
 	/*
 	 * See dequeue_task_scx() for why we skip when !QUEUED.
 	 *
-	 * During a normal switch (@first), a blocked task is only a provisional
-	 * donor. Proxy resolution may fail or migrate the donor to another CPU,
-	 * so defer ops.running() until scx_proxy_donor_start() confirms that
-	 * resolution succeeded.
-	 *
-	 * !@first denotes restoration after a SAVE/RESTORE cycle. The matching
-	 * dequeue already issued ops.stopping(), so restart the session here
-	 * regardless of the donor state.
+	 * For picks still blocked after resolution, scx_proxy_donor_start()
+	 * starts the session after rq_set_donor(). SAVE/RESTORE must restart
+	 * the session after the matching ops.stopping().
 	 */
 	if ((p->scx.flags & SCX_TASK_QUEUED) && !(p->is_blocked && first))
 		scx_start_task_running(rq, p);
@@ -3711,7 +3714,6 @@ void scx_proxy_donor_start(struct rq *rq)
 	struct task_struct *donor = rq->donor;
 
 	lockdep_assert_rq_held(rq);
-	rq->scx.flags &= ~SCX_RQ_PROXY_PENDING;
 
 	if (donor->sched_class == &ext_sched_class && (donor->scx.flags & SCX_TASK_QUEUED))
 		scx_start_task_running(rq, donor);
@@ -3772,15 +3774,14 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 			      struct task_struct *next)
 {
 	struct scx_sched *sch = scx_task_sched(p);
-	bool proxy_put = p->is_blocked && next == rq->idle &&
-			 (rq->scx.flags & SCX_RQ_PROXY_PENDING);
+	bool proxy_idle = next == rq->idle && (rq->scx.flags & SCX_RQ_PROXY_IDLE);
+	bool proxy_put = proxy_idle && p->is_blocked &&
+			 (rq->scx.flags & SCX_RQ_PROXY_IDLE_SAME_DONOR);
 	bool proxy_block = rq->scx.flags & SCX_RQ_PROXY_BLOCKING;
 	bool rescue_keep = false;
-	bool going_idle = !proxy_put && next &&
+	bool going_idle = !proxy_idle && next &&
 			  sched_class_above(&ext_sched_class, next->sched_class);
 
-	rq->scx.flags &= ~SCX_RQ_PROXY_PENDING;
-
 	/* see kick_sync_wait_bal_cb() */
 	smp_store_release(&rq->scx.kick_sync, rq->scx.kick_sync + 1);
 
@@ -3835,9 +3836,9 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 		 * DSQ unless it was an IMMED task. IMMED tasks should not
 		 * linger on a busy CPU, reenqueue them to the BPF scheduler.
 		 *
-		 * The exception is an IMMED donor put by proxy_resched_idle():
-		 * the CPU isn't busy, proxy resolution is only retrying through
-		 * idle, so keep the donor where it can be picked again.
+		 * Keep a repicked blocked IMMED donor on the local DSQ
+		 * across a temporary proxy idle commit so it can be
+		 * picked again.
 		 *
 		 * A task with a kernel slice stays on the local DSQ even while
 		 * @sch bypasses. Under bypass, rescue runs @p when the host
@@ -4066,9 +4067,6 @@ do_pick_task_scx(struct rq *rq, struct rq_flags *rf, bool force_scx)
 	enum scx_dsp_verdict verdict;
 	struct task_struct *p;
 
-	/* A retry can abandon a provisional blocked-donor pick. */
-	rq->scx.flags &= ~SCX_RQ_PROXY_PENDING;
-
 	/* see kick_sync_wait_bal_cb() */
 	smp_store_release(&rq->scx.kick_sync, rq->scx.kick_sync + 1);
 
diff --git a/kernel/sched/ext/ext.h b/kernel/sched/ext/ext.h
index d32bc01071b0..4089fd65a08e 100644
--- a/kernel/sched/ext/ext.h
+++ b/kernel/sched/ext/ext.h
@@ -24,6 +24,9 @@ bool scx_allow_ttwu_queue(const struct task_struct *p);
 bool __scx_allow_proxy_exec(const struct task_struct *p);
 void scx_proxy_donor_start(struct rq *rq);
 void scx_proxy_reenqueue_retry(struct rq *rq, struct task_struct *next);
+void scx_set_proxy_idle(struct rq *rq, struct task_struct *prev_donor,
+			struct task_struct *donor);
+void scx_clear_proxy_idle(struct rq *rq);
 void init_sched_ext_class(void);
 void __scx_update_idle(struct rq *rq, bool idle, bool do_notify);
 
@@ -75,6 +78,10 @@ static inline void scx_prepare_setscheduler(struct task_struct *p, int policy) {
 static inline bool task_on_scx(const struct task_struct *p) { return false; }
 static inline bool scx_allow_ttwu_queue(const struct task_struct *p) { return true; }
 static inline bool scx_allow_proxy_exec(const struct task_struct *p) { return true; }
+static inline void scx_set_proxy_idle(struct rq *rq,
+				      struct task_struct *prev_donor,
+				      struct task_struct *donor) {}
+static inline void scx_clear_proxy_idle(struct rq *rq) {}
 static inline void scx_proxy_donor_start(struct rq *rq) {}
 static inline void scx_proxy_reenqueue_retry(struct rq *rq,
 					     struct task_struct *next) {}
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c6337416d03d..c5ca2ac1e7a6 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -822,8 +822,9 @@ enum scx_rq_flags {
 	SCX_RQ_ROOT_IDLE_RENOTIFY	= 1 << 8, /* the root is owed update_idle() */
 	SCX_RQ_PROXY_RETRY	= 1 << 9, /* proxy-rejected tasks need retry */
 	SCX_RQ_PROXY_TICK	= 1 << 10, /* proxy execution requires the tick */
-	SCX_RQ_PROXY_PENDING	= 1 << 11, /* blocked donor awaits proxy resolution */
+	SCX_RQ_PROXY_IDLE	= 1 << 11, /* committing temporary proxy idle */
 	SCX_RQ_PROXY_BLOCKING	= 1 << 12, /* donor is being removed for sched change */
+	SCX_RQ_PROXY_IDLE_SAME_DONOR = 1 << 13, /* picked donor == committed donor */
 
 	SCX_RQ_IN_WAKEUP	= 1 << 16,
 	SCX_RQ_IN_DISPATCH	= 1 << 17,

---
base-commit: 1cbf1dad77b33b6a63de4821d86c4a71c60572cc
change-id: 20260707-sched-proxy-4404b6e97ad9

Best regards,
--  
Xukai Wang <kingxukai@zohomail.com>

