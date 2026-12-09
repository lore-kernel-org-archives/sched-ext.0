Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835037;
	b=4cL7tv+r3B99aIsuFOtLjhQ6RfVVhSY3f8Tbj2pXI8gJ7BH4Ke5rkqJWNqW1MZ7T09DL
	 QTMYEXWDK6yf4gn9+iuKSgjzt9dp9HndcHnAVQdNylY+a4v6VlLrQ14BKxQizvUCPiWUL
	 fG8efT0lIuMXQyYMl92ooCLHVjJR+WyO+vPcltcHZd5K8HYKlhQteJ/QWnkM0PY0UpPy5
	 vO2i4LIb0TW4dMevRagsMoGFAL8s6yUNgT4S21G972kfYuJEvjiDfPJt0MPcskhaMantg
	 ALiCrJ7J0c/ldVcvNdlTfE2zzgfiyCPpGNOYNsG4IbzfPGJcUCs2a/m5l17JjaHUiTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NmpWMrjZPIifxK8N7DZ+iCu3hS96QVvScVEI2fC7+og=;
	b=zYUNjxnyPyUvIPdcH+4BwlZBIiBu8p0Yh6cMwzh2SHWq7geiTw1EvjNXUeSTMtLJlojT
	 SSEiM7Qd+m2sZ8us4D9NAlac4b2Wj/TxmcdH/WgiyvQh5WTIoSFvKzpf8cKrCh1a1YQkj
	 g9OiHZxqA0d6uUx4Qvyy0z9VjP/zq3/GyvbW/eIaGorPkgOe9Ug1+oWSlavPaZs7aipGB
	 /nz7A84sWYdVJgAA2C+Ja4Ab8z5qvJgrpc0a5eEqXm/1OSlMFfnYeVmF2dYuXQhFeZmmR
	 aDSQ5E5wlHFmocvTtgJ+RyS479Rku6FAKaamm/uBg9AUv8vuMiWX3/JfBg8CjOIgNLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ndrKorow;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F4E60A2608
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 16:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F4E60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ndrKorow
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4b9f361d9b8so819909f8f.1
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 08:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835035; x=1797439835; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmpWMrjZPIifxK8N7DZ+iCu3hS96QVvScVEI2fC7+og=;
        b=ndrKorow28fYgN7kFtdkUfVPP66aPg8WIBXHNuZZseDYn4m8lM4yne6HjZnW3Sz5Uu
         FHLPFa/JQFeraukCkBAyZGfsJoxl1YGfXd/z2i5cX4YvAHSVC5Ju57VVbfxKjDhBtZ4Z
         t2+3GfKsR7w0FKH0Hn8c0A3I+CR66FgW+7WFjKjqNQ7IlbVImrwLq6RE3Sc19K2ERUwM
         aCiESLwhYADI+Vt75C2xs3+xJqEzaAuK1gv0d20xVD6aKuEeBT+ZEK42dPhnWCSlZvQw
         URwteLBBrBLoP+6D6nln7M2b7BcD8obXFFDbwBPPfs4GyBl2yfS67bv3fCh29GLUh4dj
         HWww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835035; x=1797439835;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmpWMrjZPIifxK8N7DZ+iCu3hS96QVvScVEI2fC7+og=;
        b=ozqugQ5xGePZmAPpSuYTCDGrwfiIvk12RgDR+1YxVx59sZ+OZxNythpSu5jXTjbYpN
         E/TgVzXf7yJj5ocoxtDQ+e3WbJ+FCPxckbEGgxo591QdAStfu7f/Qf+/gioiYIAyRP3T
         z367FKaSO83bzYpy6HiFs6OOZfWDtDUBpudRN7AAitIDTLhDL7yRIJlPG2b53BVBrzsd
         +7s1P77KiuxQGaVE14S6B+PzPswSKdTxewN8YLfG1pcVGvVuyvLoVREberjTmfIIcK1p
         +c/kaa6P+JFNPQ7WFXpzp6qxn0WwCE6mPG6oPE9OUkZelm/ZBJx1AAADjG0VpYcWtZZK
         jYmw==
X-Forwarded-Encrypted: i=1; AL+hErGdGwXAG1/AaTRbqsL3uI12WkllEQZZOSci38xcexk6shwDMmSDnvsnFnx3uxrXmLrNw3mkdqDCnEU=@lists.linux.dev
X-Gm-Message-State: AB4q+uH1Q68dEecHzeQLI/8JOZ6xJH5Rm4trCR1wo1r8xFtACOgrB3Hv
	W9BsynIZHURldqpCvlIeCC9pbXjwRuwkIQzltnQ9u6qWwRhIIH5bmEhH/q90nznsBtjF49PZH7C
	0R4JKcDg0CIreSg==
X-Received: from wrnt11.prod.google.com ([2002:adf:eb8b:0:b0:4dd:ba26:dac9])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:460b:b0:4a4:ee9f:a3d9 with SMTP id ffacd0b85a97d-4e04b4a36a7mr5640827f8f.16.1796835035164;
 Wed, 09 Dec 2026 08:50:35 -0800 (PST)
Date: Wed,  9 Dec 2026 16:50:29 +0000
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
Message-ID: <20261209164840.1867875-3-jpiecuch@google.com>
Subject: [RFC PATCH v2 2/5] sched_ext: Park running proxy owners instead of
 reenqueueing them
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, Peter Zijlstra <peterz@infradead.org>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Under proxy execution, a lock owner can execute on a CPU (rq->curr) using
another task's scheduling context (rq->donor) while remaining queued in
sched_ext. A same-CPU local DSQ insertion can place that running owner on
its own CPU's local DSQ, because the existing proxy guards only run on
cross-CPU moves. When reenq_local() drains it (for example, an
SCX_ENQ_IMMED task with rq_is_open() false), it reenqueues a task that is
already executing and asks the BPF scheduler to place it again. If the
scheduler puts it back on the local DSQ with SCX_ENQ_IMMED, the reenqueue
repeats, and reenq_cnt isn't reset because set_next_task_scx() never runs
for the owner; the scheduler is then ejected at SCX_REENQ_MAX_REPEAT.

In reenq_local(), after dequeueing a candidate from the local DSQ, divert
it to rq->scx.reject_dsq via scx_proxy_reject_task() if it is executing
as a proxy owner (sched_proxy_exec() && task_on_cpu(rq, p) &&
!task_current_donor(rq, p)). scx_reenq_reject() keeps it parked and
rearms SCX_RQ_PROXY_RETRY until it leaves the CPU, then reenqueues it
once with SCX_TASK_REENQ_PROXY (replacing the original reenqueue reason).
Move the SCX_EV_REENQ_IMMED event increment out of
local_task_should_reenq() so parked tasks aren't counted as IMMED
reenqueues.

Fixes: c6fe97c34a1a ("sched: Allow enabling proxy exec with sched_ext")
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext/ext.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 32729a8b6418..52978ff5d4c8 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -2885,9 +2885,9 @@ static bool task_proxy_unsafe_to_move(struct task_struct *p)
 }
 
 /*
- * Park a task whose remote transfer raced with proxy execution. Reenqueueing
- * from the source rq makes the task's owning scheduler choose its placement
- * again and preserves sub-scheduler containment.
+ * Park a task whose placement raced with proxy execution. Reenqueueing from
+ * the source rq makes the task's owning scheduler choose its placement again
+ * and preserves sub-scheduler containment.
  */
 static void scx_proxy_reject_task(struct scx_sched *sch, struct rq *rq,
 				  struct task_struct *p, u64 enq_flags)
@@ -5035,7 +5035,6 @@ static bool local_task_should_reenq(struct rq *rq, struct task_struct *p,
 
 	if ((p->scx.flags & SCX_TASK_IMMED) &&
 	    (!first || !(*reenq_flags & SCX_REENQ_TSR_RQ_OPEN))) {
-		__scx_add_event(scx_task_sched(p), SCX_EV_REENQ_IMMED, 1);
 		*reason = SCX_TASK_REENQ_IMMED;
 		return true;
 	}
@@ -5107,6 +5106,26 @@ static u32 reenq_local(struct scx_sched *sch, struct rq *rq, u64 reenq_flags)
 		scx_wait_dispatching(p);
 		scx_dispatch_dequeue(rq, p);
 
+		/*
+		 * A proxy owner running on another task's scheduling context
+		 * can sit on the local DSQ. Don't ask the BPF scheduler to
+		 * place a running task. Park it on the reject DSQ, which
+		 * reenqueues it once it leaves the CPU.
+		 *
+		 * The current donor is not parked. ops.cpu_release() can call
+		 * scx_bpf_reenqueue_local() from put_prev_task_scx() before
+		 * rq->donor and on_cpu update, and the outgoing donor must
+		 * still be reenqueued normally.
+		 */
+		if (unlikely(sched_proxy_exec() && task_on_cpu(rq, p) &&
+			     !task_current_donor(rq, p))) {
+			scx_proxy_reject_task(task_sch, rq, p, 0);
+			continue;
+		}
+
+		if (reason == SCX_TASK_REENQ_IMMED)
+			__scx_add_event(task_sch, SCX_EV_REENQ_IMMED, 1);
+
 		WARN_ON_ONCE(p->scx.flags & SCX_TASK_REENQ_REASON_MASK);
 		p->scx.flags |= reason;
 
-- 
2.56.1.987.g2ec0ab4260-goog

