Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835039;
	b=5WctTe+8Vc4Ws7mcAcDzDuoZ7YEetxMXQvmXuL5W0T2lA0iHyTWd/U3Pl5o/TEHAxXiW
	 j34X1MqrMc1sICI4Ng132XvecNkKg6PB9iy2Xaj8hYJq2uGROTbd215Fgy4sPFWAnHRvQ
	 JBfwAq/PhsektiKOi1u7HgTj1hnKXW/TIbcArhfz72Noxygcir8ouFaI/obIOYtqo/ms1
	 7Qqc5RNWruh1p2jJCdjGdT6Wfb8E38J7rE//QdtUu6lSRlcCOcIGOxdaOAqEIC/CSMeSH
	 +JomKHRKarC4mDAYSY9edVTh66o3HKg/kXRxk/TLjzCCUbjncQGt13lNIXTGq8VmKTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ytkw2BUTvAOJo5F7KxiN49jSzno1r7hzd71WUgrOhII=;
	b=PKK4PdR63f00j7H4U+XoFEeTQNSwDVqK/5oUvsVwXgcImJkD0m4eFNcKT4XVkpm4i2lW
	 KDHn1UwwOBPvzP9G6fF/BPsRK4p4rs1/dCdmuiHx8v7fTZN86JkJwxNQI31vuBjfqhiEa
	 fDnQP4oHh85B8+fLJG/e5Ojwu7Q2sMt87Yf5m6trZmkuTzKM1BqxdebnhlQSVoh8oTtNC
	 bFlb6JqUctHlCTpydl8H7kO3bU2naWGgqhDA88W0hKWPGFaGUPlwdFVSK1ZazfiPijPxK
	 rd9BXMJS2Y+ztpGGGeFGHCCX/6+Ld6NUWlx2ddwVWTyR7iRvCoEHnukmShxyzLEQJcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MkAfyF1v;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D359960A381D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 16:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D359960A381D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MkAfyF1v
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4dddb4066baso35089f8f.0
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 08:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835037; x=1797439837; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ytkw2BUTvAOJo5F7KxiN49jSzno1r7hzd71WUgrOhII=;
        b=MkAfyF1v33cZhO67kTAhuKsK3JDsX0APDKqvPXlz/d41SZmRIkRYsRs0+wAZTmmV6Y
         osKe83U+wXYwsDyxjd1BrMlKqfazsSzd0PrBVckfoSYCl+LNXmdhoVy308OniilOmjav
         AUXs7dMwcZ2Or2vso8a24SxcGHO7tD6SmZNTG1PSni2BBbYjvX0LrhBhNc9pI76GxJWu
         +bXup38JIgpzn3Gtbzg3z3d+h49fkCGzwqdhUKA20oV/60P05aFenIXkCL1y140uTNmj
         iKPTFWsO31WMa2yAMIeeI8ikyWrIol+DWZlOn0JqQvMGVuJ0BWeV7tczlsHkYWsih7sN
         knHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835037; x=1797439837;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytkw2BUTvAOJo5F7KxiN49jSzno1r7hzd71WUgrOhII=;
        b=MNmDIGcCnlaMaxwm+uGEtDYlZg5j6ndrIpaWO9RKbRZ1etLAdSPRBO2EgnDxi/u+wS
         7OCvEO8lwiR0lG5rOy1ptpS1wLouJ+TXhONckiB/0sZc1c93Y5iepKVX3okycb9pbMfe
         YMElMZIuW7AcMD4uO+s/VzougY+lSaTed/hoYLutqKJI7tBqGDWNPOFUOfY0ndwL9T3s
         fbzf2Eajm0fVuEFM2yYqXjg4sMnlKXB+R++NVQV3T6RbRPeC4w1vPlnF0ZPpU1jOizwv
         Q9s5I3Yk7AcMGOPL6OXIiJ4iOmIkbDCaD0joBmWX3EXnUuEuwKvWPt3MrtA9y8Pfeh82
         I5ow==
X-Forwarded-Encrypted: i=1; AL+hErFsu8X2q0ssRsQVCBL5EeVbwWm0z8vKNajNrGQVXueIHJWdjEgDMREWZaoHsQqQMcA3/sCOBwMmvNQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z9KvMB9jtDMYrv7e2bvq4bL+ObtqxQgPyoHBcAZ6b1/T7f9QYVk
	fUrEAL7+L2lXU8YngRwtsqnc5eg97KRDo/eXrEOzn6TLRgc8imdD+mO6W32ZcdVCFieevnQzlbG
	1w51rJrwt4lSM6Q==
X-Received: from wmcn11.prod.google.com ([2002:a05:600c:c0cb:b0:4b6:b851:c655])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:530d:b0:4bc:541:3765 with SMTP id 5b1f17b1804b1-4bc19d787edmr1212885e9.14.1796835037099;
 Wed, 09 Dec 2026 08:50:37 -0800 (PST)
Date: Wed,  9 Dec 2026 16:50:31 +0000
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
Message-ID: <20261209164840.1867875-5-jpiecuch@google.com>
Subject: [RFC PATCH v2 4/5] sched_ext: Drop the IMMED reenqueue on wakeups
 from wakeup_preempt_scx()
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, Peter Zijlstra <peterz@infradead.org>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

wakeup_preempt_scx() reenqueues IMMED tasks when a higher class task wakes
up on a CPU whose next_class is ext. scx_settle_pick() now covers this as
well, so the reenqueue isn't needed anymore.

wakeup_preempt() calls wakeup_preempt_scx() for a higher class task only
together with resched_curr(). The pick which follows calls
scx_settle_pick(), which reenqueues the IMMED tasks if the higher class
task wins. IMMED tasks now go back to the BPF scheduler after the context
switch rather than at wakeup time, which can be later by a
preemption-disabled section.

If the pick lands on ext instead, because the ext dl_server still has
budget or the woken task got pushed away, the IMMED task can run right
after it. The reenqueue from wakeup_preempt_scx() would have sent it back
to the BPF scheduler for nothing. Under core scheduling, if the higher
class wakee can't run because of a cookie mismatch and the CPU goes
forced idle, the IMMED task now stays on the local DSQ through forced
idle, matching the forced-idle policy.

sched_change_end() also calls wakeup_preempt_scx() when the current task
is promoted to a higher class, but without resched_curr(). If an IMMED
task was inserted behind it with SCX_ENQ_PREEMPT_LAZY, it stays on the
local DSQ with only TIF_NEED_RESCHED_LAZY set; if the running task is
promoted before a reschedule happens, no pick follows until the tick
upgrades the lazy resched (or longer under NO_HZ_FULL, where a promotion
to SCHED_FIFO can stop the tick). Keep the reenqueue for that case.

Remove the reenqueue for woken tasks, leaving scx_settle_pick() as the
only place which reenqueues IMMED tasks queued on the local DSQ when a
higher class task wins the pick. Update the comments that relied on it.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext/ext.c | 62 ++++++++++++++++++------------------------
 1 file changed, 26 insertions(+), 36 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 035a351cef19..e4ab0fa589a1 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -1751,14 +1751,12 @@ static void rq_owned_post_enq(struct scx_sched *sch, struct rq *rq,
 	 * Both examples work the same if we replace dispatching with moving
 	 * the tasks from a user-created DSQ.
 	 *
-	 * We must detect these wakeups so that we can re-enqueue IMMED tasks
-	 * from @rq's local DSQ. scx_wakeup_preempt() serves exactly this
-	 * purpose, but for it to be invoked, we must ensure that we bump
-	 * @rq->next_class to &ext_sched_class if it's currently idle.
-	 *
-	 * wakeup_preempt() does the bumping, and since we only invoke it if
-	 * @rq->next_class is below &ext_sched_class, it will also
-	 * resched_curr(rq).
+	 * An IMMED @p must then go back to the BPF scheduler. scx_settle_pick()
+	 * does that once a higher class task is picked. If @rq->next_class is
+	 * below &ext_sched_class, @rq is idle or going idle, and nothing else
+	 * makes it pick again. wakeup_preempt() bumps @rq->next_class to
+	 * &ext_sched_class and calls resched_curr(rq). The next pick then takes
+	 * @p, reenqueues it, or keeps it on a forced idle CPU.
 	 */
 	if (sched_class_above(p->sched_class, rq->next_class))
 		wakeup_preempt(rq, p, 0);
@@ -2625,34 +2623,25 @@ static void wakeup_preempt_scx(struct rq *rq, struct task_struct *p, int wake_fl
 	 * that ops.dispatch() can reconsider the task after ttwu_runnable() clears
 	 * is_blocked. A full wakeup activation has already enqueued the task and
 	 * doesn't need the additional reschedule.
-	 */
-	if (p->sched_class == &ext_sched_class) {
-		if (sched_proxy_exec() && (wake_flags & WF_TTWU_RQ) &&
-		    p->is_blocked) {
-			struct scx_sched *sch = scx_task_sched(p);
-
-			if (sch && (sch->ops.flags & SCX_OPS_ENQ_BLOCKED))
-				resched_curr(rq);
-		}
+	 *
+	 * A higher class task waking up needs nothing here. wakeup_preempt()
+	 * reschedules @rq, and scx_settle_pick() reenqueues IMMED tasks once
+	 * the higher class task is picked. sched_change_end() also calls this
+	 * when the current task is promoted to a higher class, but without
+	 * resched_curr(), so no pick follows. Reenqueue IMMED tasks then.
+	 */
+	if (p->sched_class != &ext_sched_class) {
+		if (rq->scx.nr_immed && task_current_donor(rq, p))
+			scx_schedule_reenq_local(rq, 0);
 		return;
 	}
 
-	/*
-	 * Getting preempted by a higher-priority class. Reenqueue IMMED tasks.
-	 * This captures the preemption cases which go through wakeup_preempt()
-	 * including:
-	 *
-	 * - A SCX task is currently running.
-	 *
-	 * - @rq is waking from idle due to a SCX task waking to it.
-	 *
-	 * - A higher-priority wakes up while SCX dispatch is in progress.
-	 *
-	 * The rest is caught by scx_settle_pick() once the higher-priority task
-	 * gets picked.
-	 */
-	if (rq->scx.nr_immed)
-		scx_schedule_reenq_local(rq, 0);
+	if (sched_proxy_exec() && (wake_flags & WF_TTWU_RQ) && p->is_blocked) {
+		struct scx_sched *sch = scx_task_sched(p);
+
+		if (sch && (sch->ops.flags & SCX_OPS_ENQ_BLOCKED))
+			resched_curr(rq);
+	}
 }
 
 /**
@@ -2667,9 +2656,10 @@ static void wakeup_preempt_scx(struct rq *rq, struct task_struct *p, int wake_fl
  * The picked task is no longer on the local DSQ, so an IMMED task still queued
  * there can't run before the next pick. This happens when:
  *
- * - A higher class task wins without going through wakeup_preempt_scx(): after
- *   DL replenishment, CFS or RT bandwidth unthrottling, ext dl_server budget
- *   exhaustion, or a wakeup on a forced idle or proxy-idle CPU.
+ * - A higher class task wins the pick, whether it arrived through
+ *   wakeup_preempt() or without it (DL replenishment, CFS or RT bandwidth
+ *   unthrottling, ext dl_server budget exhaustion, or a wakeup on a forced idle
+ *   or proxy-idle CPU).
  *
  * - Core scheduling's cookie matching picks another task instead of the IMMED
  *   task that pick_task() chose.
-- 
2.56.1.987.g2ec0ab4260-goog

