Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478923;
	b=Vt2vuJyoW6Rr6odmRati7O3IhnSopmTUhUIHCfrT1sNw3I/nG4tqHoRgpc8xNHMfnBSY
	 8Ks0vBcgNM/nvhBuxRyKDdIQvwiB/3M1qj7yZ0AVMPJMp2o6uWrwU3/wHOtzGxvWjbYSV
	 mCj7XdKdnA+jYVbIpTlFqdbZHajDeTxasVmwKCigHn1vbqSx5yx1/5lKTnDowp8fcYeh0
	 u0w0D9ExkW56gVmzeVcGRanLazHG669gJ5xuLZZTbJ3GxBotSf/2yRtCNMaecoRLKeegZ
	 T+CVx4FQy2Uh48A6UGDW2Y/okv803KxmeqLi0/Y95mfRys2VRlnPz7dz5yQ0ccg8y3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VLGWHld38Mc56rUA5cdYyLObkuJXWZNPv/yd8hQeLZ0=;
	b=OsyZ1tT+38x2BoEVN/wtMiA6p53R3z8f4IHmDeMXCIWZSJ8dteTuX2Ed7kh9+oFoFuBR
	 YL+3rXP4+D/QeEd6AOAtFZteOsMfstMBk90R2tavJOUAHCblsJ93WaUEoE5QZwd9+1EDB
	 5Po6FieJZXusW4qdbN8YynwEQM5IJh4ZITGyg/V2r8aoDLzHHrn+5mDeRTf4oEIRLLqgW
	 /LBOTw3MhcMznUArAzC2DlQ7KMN/nzlVKEaeTMYrs8WW8ErwoK7RYypYK+IBNZbTp/r/f
	 WaVNaE6D64nQRoRt+I+iHslHq3AN8lIUpPmDXZOXv4pOuchZ34AjAe5z6nJGtwauWbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y7n9K8TM;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54897606A32E
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 03:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54897606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y7n9K8TM
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso646978eec.1
        for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 19:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478922; x=1798083722; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VLGWHld38Mc56rUA5cdYyLObkuJXWZNPv/yd8hQeLZ0=;
        b=Y7n9K8TMxJSbgyidLsHmoYDRG0vfR7xKKwl53fHE0H1MljyfyRMn9rJwmFnsaQ0fDT
         S5V30WU9kb4yuzt6OHDXwtgmr+HlwGgjkLI+h9fTinh8KQShbKCt1G3x4Jr2Nv1t8Q+Y
         4XyesKhqOhO8U+rtHf6KuGYxKAtZHym5vM5yoBxbHucRsw1U6HY6dLf7hwawow7Loit3
         dKGRp7jnGKB3JzSX4J8MoWt8gOH/Ii9W9cicWxgmp3irattmRg3oLmDmJOzg5XJZh5e9
         gGg4ea/npN9ar6SuCJ4QYYMM4noA2oMSvoKPmREV/YVGpsPGV992gKFa86cIxHpMNT0H
         8b7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478922; x=1798083722;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLGWHld38Mc56rUA5cdYyLObkuJXWZNPv/yd8hQeLZ0=;
        b=1wSo5Hjb0Fu+i6XTRpxbDwn57s0MnpbJNZJo+K9EnmGxZXKDvjNxEeRnovIDekx1vV
         cyoUvwM/7d/kSHYs5RN1MUFOKDP43YgUrOYbqE4IEtZHFA7DtmdSWRcQOTrUD0/WmzMq
         AohHJS1NTFE2VSepQ0dhzx23I0tE3K+0hMa08U12zh/veBVa3GcbSxwpBZOtikoO098s
         Ds8t77lxw+xPxZfBgAbmr1lcpHFlfxW1w7wDb8HVQvDwlOUjIzpv/sQfqeLtcpZrUILb
         Etgakv0IEWHTtS6caSpT6/jrKSbwOPpJbnW0AB8hRMNEqSs5SSILfzRrkglucB9tjUUD
         CapA==
X-Forwarded-Encrypted: i=1; AL+hErFSXYWTHlhxVWuRIHvzt2bRytfdX+ysp2VL7o7LAQw6u8pxa+HZiR+xONirBHA3WHNziNJbVRPcmc8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFsdjsxdY4IPhWO2CoTIlV+7jjfvUoxvbbNyUfqldpV6TwQzY2i
	+qIxte4tgHyTkGp8mzY4/m+b5PbUz4Xp8BgHrOXdmoTl4OXglgcmloG7cBebQN4RFShZeXHQAS4
	fYTW1LujtfEGhHSgeUw==
X-Received: from dycqw27-n1.prod.google.com ([2002:a05:7300:c01b:10b0:387:69ff:6e29])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:2d08:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-38a725c72cdmr571657eec.15.1797478922012;
 Wed, 16 Dec 2026 19:42:02 -0800 (PST)
Date: Wed, 16 Dec 2026 19:41:58 -0800
In-Reply-To: <cover.1797477291.git.penghuang@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <cover.1797477291.git.penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <0b41e4443811f962ecd1b81d96677d53b7a56233.1797477291.git.penghuang@google.com>
Subject: [PATCH v2 2/3] sched/proxy: Defer DL donor blocking into sched_change_begin()
From: Peng Huang <penghuang@google.com>
To: Tejun Heo <tj@kernel.org>, Andrea Righi <arighi@nvidia.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, sched-ext@lists.linux.dev
Cc: David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, linux-kernel@vger.kernel.org, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

When a retained SCHED_DEADLINE proxy donor switches to another class,
calling sched_proxy_block_task() before sched_change_begin() runs
dequeue_dl_entity(DEQUEUE_SLEEP) -> task_non_contending(&p->dl, true)
and clears p->on_rq. If the donor's 0-lag point has already passed,
inactive_timer is not armed, and switched_from_dl() then skips
task_non_contending(&p->dl, false) because !task_on_rq_queued(p). This
permanently leaks dl_b->total_bw and leaves stale p->dl parameters on
the non-deadline task.

Add sched_proxy_block_class_switch() which returns DEQUEUE_SLEEP for
dl_sched_class donors so sched_change_begin() dequeues them as sleeping
with DEQUEUE_CLASS, runs put_prev_task() and switched_from_dl() while
p->on_rq is still set, and then finishes __block_task() with re-enqueue
suppressed. Update dequeue_dl_entity() to release rq bandwidth and defer
task_non_contending() to switched_from_dl() when DEQUEUE_CLASS is set
with DEQUEUE_SLEEP.

Fixes: 57c75e3ae38c ("sched: Add helper to block retained proxy donors")
Signed-off-by: Peng Huang <penghuang@google.com>
---
 kernel/sched/core.c     | 68 ++++++++++++++++++++++++++++++++++++-----
 kernel/sched/deadline.c | 11 +++++--
 kernel/sched/sched.h    |  7 +++++
 3 files changed, 76 insertions(+), 10 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ef3cb61b080c..42597102e3e3 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -2255,10 +2255,10 @@ void deactivate_task(struct rq *rq, struct task_struct *p, int flags)
 	dequeue_task(rq, p, flags);
 }
 
-static bool dequeue_block_task(struct rq *rq, struct task_struct *p,
-			       unsigned long task_state)
+static bool __dequeue_block_task(struct rq *rq, struct task_struct *p,
+				 unsigned long task_state, int flags)
 {
-	int flags = DEQUEUE_NOCLOCK;
+	flags |= DEQUEUE_SLEEP | DEQUEUE_NOCLOCK;
 
 	p->sched_contributes_to_load =
 		(task_state & TASK_UNINTERRUPTIBLE) &&
@@ -2280,7 +2280,13 @@ static bool dequeue_block_task(struct rq *rq, struct task_struct *p,
 	 * Once the caller invokes __block_task(), schedule() must not care about
 	 * p->state any more.
 	 */
-	return dequeue_task(rq, p, DEQUEUE_SLEEP | flags);
+	return dequeue_task(rq, p, flags);
+}
+
+static bool dequeue_block_task(struct rq *rq, struct task_struct *p,
+			       unsigned long task_state)
+{
+	return __dequeue_block_task(rq, p, task_state, 0);
 }
 
 static void block_task(struct rq *rq, struct task_struct *p, unsigned long task_state)
@@ -6880,8 +6886,15 @@ static void proxy_deactivate(struct rq *rq, struct task_struct *donor)
  * drops it from the runqueue. If DELAY_DEQUEUE keeps a blocked fair task
  * queued, switching_from_fair() completes the dequeue in the immediately
  * following sched_change_begin().
+ *
+ * When @class_switch is true and @p is on dl_sched_class, defer
+ * blocking into sched_change_begin() via DEQUEUE_SLEEP so
+ * switched_from_dl() still sees task_on_rq_queued(p) and releases
+ * root-domain bandwidth before __block_task() clears p->on_rq.
  */
-void sched_proxy_block_task(struct rq *rq, struct task_struct *p)
+static unsigned int __sched_proxy_block_task(struct rq *rq,
+					     struct task_struct *p,
+					     bool class_switch)
 {
 	unsigned long state = READ_ONCE(p->__state);
 
@@ -6889,9 +6902,9 @@ void sched_proxy_block_task(struct rq *rq, struct task_struct *p)
 	lockdep_assert_rq_held(rq);
 
 	if (!p->is_blocked || !task_on_rq_queued(p))
-		return;
+		return 0;
 	if (WARN_ON_ONCE(state == TASK_RUNNING))
-		return;
+		return 0;
 
 	/*
 	 * Reset rq->donor only when @p is proxying for a different
@@ -6902,10 +6915,25 @@ void sched_proxy_block_task(struct rq *rq, struct task_struct *p)
 	if (task_current_donor(rq, p) && !task_current(rq, p))
 		proxy_reset_donor(rq);
 
+	if (class_switch && p->sched_class == &dl_sched_class)
+		return DEQUEUE_SLEEP;
+
 	if (!p->se.sched_delayed)
 		block_task(rq, p, state);
 
 	WARN_ON_ONCE(task_on_rq_queued(p) && !p->se.sched_delayed);
+	return 0;
+}
+
+void sched_proxy_block_task(struct rq *rq, struct task_struct *p)
+{
+	__sched_proxy_block_task(rq, p, false);
+}
+
+unsigned int sched_proxy_block_class_switch(struct rq *rq,
+					    struct task_struct *p)
+{
+	return __sched_proxy_block_task(rq, p, true);
 }
 
 static inline void proxy_release_rq_lock(struct rq *rq, struct rq_flags *rf)
@@ -11231,6 +11259,32 @@ struct sched_change_ctx *sched_change_begin(struct task_struct *p, unsigned int
 			ctx->prio = p->prio;
 	}
 
+	if (flags & DEQUEUE_SLEEP) {
+		unsigned long state = READ_ONCE(p->__state);
+		bool dequeued;
+
+		/*
+		 * Blocking a retained proxy donor while leaving its
+		 * class: dequeue as sleeping with DEQUEUE_CLASS so
+		 * switched_from() still sees p->on_rq set, then finish
+		 * __block_task() and suppress re-enqueue on change end.
+		 */
+		WARN_ON_ONCE(!(flags & DEQUEUE_CLASS));
+		WARN_ON_ONCE(!p->is_blocked || !ctx->queued);
+		WARN_ON_ONCE(state == TASK_RUNNING);
+
+		dequeued = __dequeue_block_task(rq, p, state, DEQUEUE_CLASS);
+		if (ctx->running)
+			put_prev_task(rq, p);
+		if (p->sched_class->switched_from)
+			p->sched_class->switched_from(rq, p);
+		if (dequeued)
+			__block_task(rq, p);
+		ctx->flags &= ~DEQUEUE_SLEEP;
+		ctx->queued = false;
+		return ctx;
+	}
+
 	if (ctx->queued)
 		dequeue_task(rq, p, flags);
 	if (ctx->running)
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index c0ebdcde5fe5..47844a26d2d5 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2463,7 +2463,7 @@ static void dequeue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 {
 	__dequeue_dl_entity(dl_se);
 
-	if (flags & (DEQUEUE_SAVE|DEQUEUE_MIGRATING)) {
+	if (flags & (DEQUEUE_SAVE | DEQUEUE_MIGRATING | DEQUEUE_CLASS)) {
 		struct dl_rq *dl_rq = dl_rq_of_se(dl_se);
 
 		sub_running_bw(dl_se, dl_rq);
@@ -2477,9 +2477,14 @@ static void dequeue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 	 * (p->state == TASK_DEAD). We can handle the two cases in the same
 	 * way, because from GRUB's point of view the same thing is happening
 	 * (the task moves from "active contending" to "active non contending"
-	 * or "inactive")
+	 * or "inactive").
+	 *
+	 * Skip when DEQUEUE_CLASS is set alongside DEQUEUE_SLEEP
+	 * (blocking a proxy donor during a class switch), as
+	 * switched_from_dl() runs immediately after and invokes
+	 * task_non_contending(dl_se, false).
 	 */
-	if (flags & DEQUEUE_SLEEP)
+	if ((flags & DEQUEUE_SLEEP) && !(flags & DEQUEUE_CLASS))
 		task_non_contending(dl_se, true);
 }
 
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 017ebb5308df..5c9b02417873 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2542,8 +2542,15 @@ static inline bool task_is_blocked(struct task_struct *p)
 
 #ifdef CONFIG_SCHED_PROXY_EXEC
 void sched_proxy_block_task(struct rq *rq, struct task_struct *p);
+unsigned int sched_proxy_block_class_switch(struct rq *rq,
+					    struct task_struct *p);
 #else
 static inline void sched_proxy_block_task(struct rq *rq, struct task_struct *p) {}
+static inline unsigned int
+sched_proxy_block_class_switch(struct rq *rq, struct task_struct *p)
+{
+	return 0;
+}
 #endif
 
 static inline int task_on_cpu(struct rq *rq, struct task_struct *p)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

