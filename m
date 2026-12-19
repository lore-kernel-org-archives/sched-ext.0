Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645249;
	b=AQfA0AAJi5A8JE16TDJXY+ZjV56f380eZ6PUQc8zlgftoh5OmHoNIjhp8R7OAe3iI8tW
	 YEvfIHkWWj5SK8DqwMBCGa52ij+b6iJeADytqLnN38H4UsecvdKKj4c19RP3WwOGj12vN
	 3EcFUXL6jkSh3ECcZsinET4sy8FxQWcZ4SD2PlBVIc57UDw88y6nAwBayQ6shwkwyu3HE
	 j4r4KNiiIJUWCEt+2x/0urZAjWk/tafrQqi6FdG+fEdxwhExgLnkzqI+HfUgcF7OgBeLY
	 zmo3KTyN1q0fnoHNYYXVyeP9IGdrKnW2bkhwducKZQ6mSBys21mQW4Zxit0/3PyI6xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Tj6kEYNeLeih4vmreHsnFRo82Ns5q13V9OvPIP0/Ub8=;
	b=1zhXv7kUm7eO5rsTG1SHlkihIJxQXlz+9ZBtt/KSOUHmUTUbVbYX0PlEi/0mTjaGcM0m
	 59yOfSYwZU288ex8KQR9SYvn2AiITGvOFcAaalqkdqNi0oOhR9KP/ZXUHTB2W82WnvGMZ
	 jPdVP1UJiNAP/5pYRur806h6LVzCPM03OUR5J9oJTA5wgy5j/sV2CXgTp9IAiRGtgKkl+
	 qx/O1++EfWkZiHIki332xIejtKguqdFMjG4KW2PeDDxZmg7l9ERUtGzKSmPC7DPIWM06i
	 wiIeR09/VzuOlu4XRCh5EoFkyp0JU7VFX2oKgxqFemFPTXybOWMxYf3/SU//+pZTdYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gpwsWZY1;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74356606A32D
	for <sched-ext@lists.linux.dev>; Sat, 19 Dec 2026 01:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74356606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gpwsWZY1
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f229e13935so1350845b3a.0
        for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 17:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797645248; x=1798250048; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tj6kEYNeLeih4vmreHsnFRo82Ns5q13V9OvPIP0/Ub8=;
        b=gpwsWZY1MtQp6R5PBzVpAbfx7DiIyE4GH+RZgRzRpALJtW3dW0j9svi6Wxu/ln6F6N
         Y/mjZcdM8EwVnC9Juc0vjN1PRUfaA1cFUBDL9/RfIhv6tKxkfDu1x9AbVvVW+Bxx6vir
         1smvRSaYw5XAVRA8XwYYvkUrT4G7/8cU4dKy/RXZu9R52ydVvw4n18uGxCko4uNaQJ5z
         xoKvMkw6EnfMFCXtweSKSV+NdQwLdNmaI+QYIlsdgks8FXJw0eCb1YDukWi4SKbd6G9Q
         EtfjcrRc6klt/j/q6YrL+EuENBbNZtLh2078JBTScWWu9a4gHoz/xwHVjFEZCrSwnN1+
         ovbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797645248; x=1798250048;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tj6kEYNeLeih4vmreHsnFRo82Ns5q13V9OvPIP0/Ub8=;
        b=bRgVcC8hbcYAS77nv6FxVI8AFAdsZkPsQCM7H6PAQmvmKKXDg3xry/jCF0uUtBs9ev
         KUFUi9f9joHK4e2kRD3y3RvHRUc105vdkaLvElTqAG+1TMjU14QddRWaOK6vpiKnciGJ
         S1z1jI4L/HX5m0dY1RE6PbH6QC3SL0+Paf6Uq3aR6A+eFSgG3OERMgMbtLJ1glEhwgVQ
         qup9p0E2nN7WfYkCnqbXnlSYlug3GzfbbFe2iedTi2fOdtCyAbfxjjNF4p/+nORhwQEG
         v1AhrvtymLqrWwr87Fwp4JBqWa0IHnO/uA+mz6JcAIvaKVDuFvEbPBO1UAWVikKLGCuF
         nygA==
X-Forwarded-Encrypted: i=1; AL+hErEc4razXTiUrojfMnL+1pLOPkRYWGAsNIG0uzomgXtOjz1eZnLjBNgM1GMp1IqfSmcEoYYqLtWI5r8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH/6exh7tdwHB6+EIJkqdCSZiyqlsX/8NI0jlEGv5eNbnMut87s
	eTPtFGAyBC2nUVjm85SRyoTVte4yV5cUwR4NjUWJXSoKGETe3WDgkr2f/1k0mMidBhv/aqK+l06
	/af5yaVS2
X-Received: from pfbgq27.prod.google.com ([2002:a05:6a00:3bdb:b0:8f2:3cde:4f53])
 (user=jstultz job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:4fc9:b0:89a:8a44:5db5
 with SMTP id d2e1a72fcca58-8f2461277cfmr196958b3a.44.1797645247298; Fri, 18
 Dec 2026 17:54:07 -0800 (PST)
Date: Sat, 19 Dec 2026 01:52:39 +0000
In-Reply-To: <ayTduu5ftLA6KXVt@gpd4>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <ayTduu5ftLA6KXVt@gpd4>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219015402.2067499-1-jstultz@google.com>
Subject: [RFC][PATCH] sched/proxy: Replace proxy_reset_donor() with proxy_reset_idle_donor()
From: John Stultz <jstultz@google.com>
To: LKML <linux-kernel@vger.kernel.org>
Cc: John Stultz <jstultz@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Andrea Righi <arighi@nvidia.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, Tao Cui <cuitao@kylinos.cn>, 
	Peng Huang <penghuang@google.com>, sched-ext@lists.linux.dev, kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"

Again, I'm headi1ng out until Jan, so not expecting anyone
to look at this, but wanted to share while I had it.

This is against tip/sched/urgent only to not collide with
Tejun's fix there (not as an actual signal for urgency).

thanks
-john


I've recently been getting AI review issues raised around
complications caused by proxy_reset_donor().

proxy_reset_donor() tries to handle the case where a blocked
rq->donor wakes up, and might be return-migrated to another
cpu. That means it can't continue donating to the current
running process, so we need to replace rq->donor with something
else.

Early in the proxy-exec series, we swapped it to idle, because
that matched what we do in the find_proxy_task() logic called
under __schedule().

But K Prateek noted this was non-optimal since we might as
well swap rq->curr's scheduler context to be the same task.
So proxy_reset_donor() currently sets rq->donor = rq->curr,
which seemed very sensible.

However, this straightforward approach ends up opening a lot of
complications in the class schedulers. This all fundamentally
stems from the fact that we're setting the scheduling context to
a task that was never returned from pick_next_task().

For example, a fair task (while holding a lock) might be
throttled, and on the throttled_limbo_list. With proxy we can
run that fair task on behalf of a lock waiter, but if the donor
wakes and stops donating, calling set_next_task() on rq->curr
means it will be re-added to the rq->cfs_tasks. So when the task
gets unthrottled, it will hit a double list_add.

With sched_ext I'm told we also can get into trouble since we're
bypassing dispatch_one() and calling ops_dequeue() and
ops.running() without calling ops.cpu_acquire().

And similar trouble seems possible with throttled DL tasks.

We could maybe try to add something to reproduce the class'
pick_next_task() eligibility checks, but I feel like the
simpler fix at this time is to just go back to switching
rq->donor = rq->idle and setting resched.

We do need to re-add the yield protection, we had earlier
since the idle class doesn't support yeild.

And as Andrea pointed out in discussions, this does mean
we effecively charge idle for the time between the switch
and when the rq's cpu actually gets back into __schedule()

Signed-off-by: John Stultz <jstultz@google.com>
---
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Ben Segall <bsegall@google.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Valentin Schneider <vschneid@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: David Vernet <void@manifault.com>
Cc: Changwoo Min <changwoo@igalia.com>
Cc: Tao Cui <cuitao@kylinos.cn>
Cc: Peng Huang <penghuang@google.com>
Cc: sched-ext@lists.linux.dev
Cc: kernel-team@android.com
---
 kernel/sched/core.c     | 30 ++++++++++++------------------
 kernel/sched/syscalls.c |  3 ++-
 2 files changed, 14 insertions(+), 19 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4fa1c4b37a67d..7014393fdb716 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3831,21 +3831,15 @@ void update_rq_avg_idle(struct rq *rq)
 }
 
 #ifdef CONFIG_SCHED_PROXY_EXEC
-static void zap_balance_callbacks(struct rq *rq);
-
-static inline void proxy_reset_donor(struct rq *rq)
+static inline void __proxy_reset_idle_donor(struct rq *rq)
 {
-	WARN_ON_ONCE(rq->donor == rq->curr);
+	put_prev_set_next_task(rq, rq->donor, rq->idle);
+	rq_set_donor(rq, rq->idle);
+}
 
-	put_prev_set_next_task(rq, rq->donor, rq->curr);
-	/*
-	 * A pick that dropped the rq lock checks next_class after relocking to
-	 * catch a higher class wakeup, see rq_modified_above(). Don't lower it.
-	 */
-	if (sched_class_above(rq->curr->sched_class, rq->next_class))
-		rq->next_class = rq->curr->sched_class;
-	rq_set_donor(rq, rq->curr);
-	zap_balance_callbacks(rq);
+static inline void proxy_reset_idle_donor(struct rq *rq)
+{
+	__proxy_reset_idle_donor(rq);
 	resched_curr(rq);
 }
 
@@ -3890,12 +3884,13 @@ static inline bool proxy_needs_return(struct rq *rq, struct task_struct *p)
 	 * Dequeue @p from its scheduling class before resetting rq->donor.
 	 * In particular, sched_ext needs to end the donor's running session
 	 * and clear SCX_TASK_QUEUED before put_prev_task_scx() is called by
-	 * proxy_reset_donor(); otherwise it would reenqueue the blocked donor.
+	 * proxy_reset_idle_donor(); otherwise it would reenqueue the blocked
+	 * donor.
 	 *
 	 * Keep on_rq set until all donor references have been replaced.
 	 */
 	if (task_current_donor(rq, p))
-		proxy_reset_donor(rq);
+		proxy_reset_idle_donor(rq);
 
 	if (dequeued)
 		__block_task(rq, p);
@@ -6891,9 +6886,8 @@ static inline void proxy_set_task_cpu(struct task_struct *p, int cpu)
 
 static inline struct task_struct *proxy_resched_idle(struct rq *rq)
 {
-	put_prev_set_next_task(rq, rq->donor, rq->idle);
+	__proxy_reset_idle_donor(rq);
 	rq->next_class = &idle_sched_class;
-	rq_set_donor(rq, rq->idle);
 	set_tsk_need_resched(rq->idle);
 	return rq->idle;
 }
@@ -6937,7 +6931,7 @@ void sched_proxy_block_task(struct rq *rq, struct task_struct *p)
 		return;
 
 	if (task_current_donor(rq, p))
-		proxy_reset_donor(rq);
+		proxy_reset_idle_donor(rq);
 
 	if (!p->se.sched_delayed)
 		block_task(rq, p, state);
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 0ec401af80d12..fc91305b81c0f 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -1344,7 +1344,8 @@ static void do_sched_yield(void)
 	rq = this_rq_lock_irq(&rf);
 
 	schedstat_inc(rq->yld_count);
-	rq->donor->sched_class->yield_task(rq);
+	if (rq->donor->sched_class->yield_task)
+		rq->donor->sched_class->yield_task(rq);
 
 	preempt_disable();
 	rq_unlock_irq(rq, &rf);
-- 
2.98.0.rc2.307.g244b56dba8-goog

