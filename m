Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835036;
	b=ZS/lY94iWOyhWWNcTk5XziCaCbp9KNXVErwkQizXuZ4dJrqZu//8vIJjAT9SwREwmCl/
	 QP89d2sqjOmNnI8hZTt/ocf1MYShKiZoZYGd4/xjJhRbQnjL9r9A1pTXBDLMv+m2G0wpR
	 UDjJjSs42BFMSymgAE0Pt1co/3TSD9hbRHSSlUHiU3D6l4tYORPbuwYoiwkcvvWw6HtJ6
	 qGtVObBHstlP3y+73H7bRZtRvMMJcWGh0rPbXij5DT4a4PxZRL3QK0vKe9nmEl73AmOWS
	 jLyIdPvW3I2dl3UhJY1COL0KDhUr6ZNJWhka/+dzvPijhd+RTnCFdWTWKnk4Pd4bW4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=luXwAK3rKg950c+i3j7BeY7zHUxUYqWEwBAl4wJyCg0=;
	b=vjJhKSiwQa4rU+jX3LsoZAYLe8IZKz7D57ogToZM1jh8Xqsq3lSTxh9e1lw7MrBLEdhn
	 DkAQXmXaRn/sC4SGKS9xU0wuc0//4s9RBmJXUzEUNhMg19wR1ivhSN0XLnpS3uBzK+fFx
	 n0DdOCuN6QLAT9hru8mrKrl/N88HzkSUU294fj2ACgpW0USw+H+0nauyF0y65/S7iGdCW
	 IfHFV1inVAVYackaU/RZ+wqyRQ7nmzIdofmg3N6MJMJQ1Nu3Iq+Ww5dLbWoOs2zMgdHKC
	 y8BScflfnoXGKaCYKBRBnWrpV6neHXmhWFnjCmoUZAMjU2Vnaf38z5QWNibRp95eM4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cS13Mttp;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE95F606A6B1
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 16:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE95F606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cS13Mttp
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4beee84c431so41697f8f.0
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 08:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835034; x=1797439834; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=luXwAK3rKg950c+i3j7BeY7zHUxUYqWEwBAl4wJyCg0=;
        b=cS13MttpRM62CfMV1OplXsV5FN6lvbKwL7j4ZCUTcPDGEwaghHXCljIJ9k+wtfya19
         nAIgQ0W4MOXJYe/jHb+bUJ6v1MK9+cJxbOFAblxrzz/yPvMjbBKfspk18Y8R+d20OThi
         jLSWH6Pn3A5AVSPinE698aI3M9XZFXwerWuVqwtuv/pkFrUHYskk3QR7kAsmTBajFAJw
         GC11B93Q6UwQJH5X/7X+KbsurEBCYNV/HgtHu4dSLd+9MEFrpBJcc3IE16oqMXUXc88D
         fJoXuTxi0WwieBUL41SKzrRQPOR0Z0grEf0UpGXShqa6pA7+2270SZK41UFy0b6hj0+N
         1Iiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835034; x=1797439834;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=luXwAK3rKg950c+i3j7BeY7zHUxUYqWEwBAl4wJyCg0=;
        b=NRYOnwrTyH6jnPLF846+vZiNewsjwv2/OmrIF62YN3rBkDoZqdMno8NWAOv9ojtc2n
         QjkqMXnSMXYvJiuOdRiqX8r0OpRQnD/FETJ/5nes1UODhou7lo/sKwQryg5i/pJw1zsH
         dVv7VeeY9hd5MmLPM3idZMpPCelUddoktM2BNn7bCdt0jPbCn/NqZ7DxFJPuRyAFdglO
         fbV4q0UkhQeyzh3f5yIyt9XJcK2sANkeG+HQEAWqQgQVc5MOSwZF6HuWJs2SBCZtWs20
         TdumJ4jNGFSbR54H8cHJHgMYYcRVMVci0LqC6FVRzDyNpSyR0lSceRe/FpVqigDKJ9g8
         IxJA==
X-Forwarded-Encrypted: i=1; AL+hErEPEDeLGmLFbo87J4I9teEDFzNfKhsCPNDLsGb2YMma/aoHCkO/4AdfPVnr81g80UEkz4Q9xErcL5s=@lists.linux.dev
X-Gm-Message-State: AB4q+uFyTvccWZq8eJ9P7EAkcHPte4612P3S8TuGl/LjSUAUuP0zXtlM
	Hbb/2mEYyfFtGxhh1pa0CmaNcLZdvEKcj3mZdK2DA5Q4QX1TApC6TBXJO7Sv5m48VBdpx9RD8M6
	E2VDl6S5rIC848w==
X-Received: from wrbgl17-n1.prod.google.com ([2002:a05:6000:2991:10b0:49e:1f29:9f51])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2b11:b0:49b:b94c:e8e8 with SMTP id ffacd0b85a97d-4e1b930b3d2mr71509f8f.8.1796835033856;
 Wed, 09 Dec 2026 08:50:33 -0800 (PST)
Date: Wed,  9 Dec 2026 16:50:28 +0000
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
Message-ID: <20261209164840.1867875-2-jpiecuch@google.com>
Subject: [RFC PATCH v2 1/5] sched_ext: Reenqueue IMMED tasks when a higher
 class wins the pick
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, Peter Zijlstra <peterz@infradead.org>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

SCX_ENQ_IMMED relies on rq->next_class to tell whether a higher class task
is about to take the CPU. rq_is_open() makes IMMED insertions reenqueue
while next_class is above ext, and wakeup_preempt_scx() reenqueues IMMED
tasks when a higher class task raises next_class. However, a higher class
task can take the CPU without going through wakeup_preempt(), leaving
IMMED tasks on the local DSQ until it gives the CPU up:

- DL replenishment, CFS bandwidth unthrottling (in partial mode) and RT
  group unthrottling make tasks runnable without wakeup_preempt().

- When the ext dl_server picks an SCX task, next_class becomes ext even
  though RT tasks are queued. Once the server runs out of budget, RT takes
  over without a wakeup.

- With core scheduling, a forced idle pick resets next_class to idle while
  tasks remain on the local DSQ. An RT task waking up on the CPU then goes
  through wakeup_preempt_idle() instead of wakeup_preempt_scx().

With proxy execution enabled, scx_proxy_reenqueue_retry() already catches
these. __schedule() sets rq->next_class from the picked task right before
calling it, so it reenqueues IMMED tasks whenever a higher class wins the
pick, whether or not that task went through wakeup_preempt(). Without
proxy execution (CONFIG_SCHED_PROXY_EXEC=n or sched_proxy_exec=0), nothing
does.

Rather than chasing every path which can make a higher class task
runnable, check once the pick is final, whether or not proxy execution is
enabled. Add scx_settle_pick(), called by __schedule() after proxy
resolution, on the path which every pick reaches. If rq->next_class is
above SCX and the local DSQ has IMMED tasks, schedule a reenqueue. It runs
right after the context switch. rq_is_open() is false by then, so the
IMMED tasks go back to the BPF scheduler. With proxy execution,
rq->next_class is the class of the donor, so a higher class donor running
an SCX lock owner counts too. A core-sched sibling for which another CPU
picks a different task applies that pick in its own __schedule(), so it's
covered as well.

This makes the IMMED check in scx_proxy_reenqueue_retry() redundant, so
remove it. Leave wakeup_preempt_scx() alone to keep the fix minimal.
When no BPF scheduler is loaded, the new hook is a static branch.

Fixes: 98d709cba319 ("sched_ext: Implement SCX_ENQ_IMMED")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/core.c    |  1 +
 kernel/sched/ext/ext.c | 49 ++++++++++++++++++++++++++++++++++--------
 kernel/sched/ext/ext.h | 13 +++++++++++
 3 files changed, 54 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 2f46922982f3..996ff48ffa36 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7308,6 +7308,7 @@ static void __sched notrace __schedule(int sched_mode)
 	clear_tsk_need_resched(prev);
 	clear_preempt_need_resched();
 keep_resched:
+	scx_settle_pick(rq);
 	rq->last_seen_need_resched_ns = 0;
 
 	is_switch = prev != next;
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index e3d1bb3fadd8..32729a8b6418 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -1228,14 +1228,6 @@ void scx_proxy_reenqueue_retry(struct rq *rq, struct task_struct *next)
 		scx_proxy_update_tick(rq, next);
 #endif
 
-	/*
-	 * A higher priority class may wake up while @rq is transiently idle
-	 * for proxy resolution. wakeup_preempt_scx() isn't invoked in that
-	 * case, so reenqueue IMMED donors parked on the local DSQ here.
-	 */
-	if (rq->scx.nr_immed && sched_class_above(rq->next_class, &ext_sched_class))
-		scx_schedule_reenq_local(rq, 0);
-
 	if (rq->scx.flags & SCX_RQ_PROXY_RETRY) {
 		rq->scx.flags &= ~SCX_RQ_PROXY_RETRY;
 		schedule_deferred_locked(rq);
@@ -2647,18 +2639,57 @@ static void wakeup_preempt_scx(struct rq *rq, struct task_struct *p, int wake_fl
 
 	/*
 	 * Getting preempted by a higher-priority class. Reenqueue IMMED tasks.
-	 * This captures all preemption cases including:
+	 * This captures the preemption cases which go through wakeup_preempt()
+	 * including:
 	 *
 	 * - A SCX task is currently running.
 	 *
 	 * - @rq is waking from idle due to a SCX task waking to it.
 	 *
 	 * - A higher-priority wakes up while SCX dispatch is in progress.
+	 *
+	 * The rest is caught by scx_settle_pick() once the higher-priority task
+	 * gets picked.
 	 */
 	if (rq->scx.nr_immed)
 		scx_schedule_reenq_local(rq, 0);
 }
 
+/**
+ * __scx_settle_pick - Reenqueue IMMED tasks left behind by a pick
+ * @rq: rq of the current CPU, locked
+ *
+ * __schedule() calls this once the pick, including proxy resolution, is final.
+ * If @rq->next_class is above SCX, IMMED tasks on @rq's local DSQ can't run.
+ * With proxy execution, @rq->next_class is the donor's class. A higher class
+ * can take the CPU without going through wakeup_preempt_scx():
+ *
+ * - DL replenishment and CFS or RT bandwidth unthrottling make tasks runnable
+ *   without calling wakeup_preempt().
+ *
+ * - When the ext dl_server picks an SCX task, @rq->next_class becomes ext even
+ *   if RT tasks are queued. RT takes over once the server runs out of budget.
+ *
+ * - Under core scheduling, a forced idle pick resets @rq->next_class to idle
+ *   while tasks stay on the local DSQ. A later wakeup goes through
+ *   wakeup_preempt_idle().
+ *
+ * - While @rq is transiently idle for proxy resolution, a higher class wakeup
+ *   also goes through wakeup_preempt_idle().
+ *
+ * Schedule a deferred reenqueue to catch these cases. It runs after the pick
+ * completes. @rq->next_class is still above SCX then, so rq_is_open() is false
+ * and the IMMED tasks go back to the BPF scheduler.
+ */
+void __scx_settle_pick(struct rq *rq)
+{
+	lockdep_assert_rq_held(rq);
+
+	if (rq->scx.nr_immed &&
+	    sched_class_above(rq->next_class, &ext_sched_class))
+		scx_schedule_reenq_local(rq, 0);
+}
+
 void scx_move_local_task_to_local_dsq(struct scx_sched *sch, struct task_struct *p,
 				      u64 enq_flags, struct rq *dst_rq)
 {
diff --git a/kernel/sched/ext/ext.h b/kernel/sched/ext/ext.h
index d32bc01071b0..42c874991265 100644
--- a/kernel/sched/ext/ext.h
+++ b/kernel/sched/ext/ext.h
@@ -26,6 +26,7 @@ void scx_proxy_donor_start(struct rq *rq);
 void scx_proxy_reenqueue_retry(struct rq *rq, struct task_struct *next);
 void init_sched_ext_class(void);
 void __scx_update_idle(struct rq *rq, bool idle, bool do_notify);
+void __scx_settle_pick(struct rq *rq);
 
 static inline bool scx_allow_proxy_exec(const struct task_struct *p)
 {
@@ -41,6 +42,17 @@ static inline void scx_update_idle(struct rq *rq, bool idle, bool do_notify)
 		__scx_update_idle(rq, idle, do_notify);
 }
 
+/*
+ * Called by __schedule() once the pick, including proxy resolution, is final.
+ * A pick which lands in a class above SCX can leave %SCX_ENQ_IMMED tasks behind
+ * on the local DSQ.
+ */
+static inline void scx_settle_pick(struct rq *rq)
+{
+	if (scx_enabled())
+		__scx_settle_pick(rq);
+}
+
 static inline u32 scx_cpuperf_target(s32 cpu)
 {
 	if (scx_enabled())
@@ -80,6 +92,7 @@ static inline void scx_proxy_reenqueue_retry(struct rq *rq,
 					     struct task_struct *next) {}
 static inline void init_sched_ext_class(void) {}
 static inline void scx_update_idle(struct rq *rq, bool idle, bool do_notify) {}
+static inline void scx_settle_pick(struct rq *rq) {}
 
 #endif	/* CONFIG_SCHED_CLASS_EXT */
 
-- 
2.56.1.987.g2ec0ab4260-goog

