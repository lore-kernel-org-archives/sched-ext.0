Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016173;
	b=qN7KHYcsKCZbvz3zqpufCuRW0z76Z4QfAc1z86D2lmpDRpQM2NaO0GwcQRf0HsTD+k3W
	 15jyrPVctjrbPPvUZdz/puAWJoAFP0DigJQwdwTH7LNSEBePUt7xjyR1RMNknAbjo2BHu
	 0JGcNojSRBshuquNclakkSXisVMo0F+bgXqGiax59NZzt90VW/8lXP0WeJM/rYfvD5F3H
	 /icIESFHfwzcx3BP/dkUA5riJnqP6I4z0cTsMX3AIjxGHqJmNJZIIHW7Jf+MOCwbY3SKe
	 C5TH7SpFQl0X0ojtXNjZYP6h4B1Z+6hQO1pZN2hIjt2D5hpgPrxXXioAgK5Ny4m1TyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FcILjeOfbDiScLN7yyexe6O0e9L1rjy76xI6FavrgZA=;
	b=auPmWFV5U/UTXJKluzY6ME5HdtnF8NcomxBYnXbjXx/k9tqea+SzzrljLa41sHU2VRnX
	 l01G0bpux/dhQliuQQciA8OCdhCWjOlDFDDoG9vPvAXhldCjVbMdzA3s73+/e2ZvOfAmb
	 IqoK/YZtPUVcQJ7cQ29yBWvszYhKaYhoB5Jc0P6rOqkCVjwslyEmTmnADo0eiR90UErMc
	 a04Rq7tbIsNpQy5QTu8EqFAHK8t1C+3m6GjMyTVLo+6MaDUHMHZZZkUHeKE22n+B1mPB+
	 dBSwBm9BO8Wf20el9SxVEJCbygGMChbXTqvy7A+znk0iK5JA36Jfyr3Rbzlm/xM4HGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q3e8jRdt;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5488606A680
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 19:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5488606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q3e8jRdt
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5101fd59e3so53102166b.0
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 11:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016170; x=1797620970; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FcILjeOfbDiScLN7yyexe6O0e9L1rjy76xI6FavrgZA=;
        b=Q3e8jRdtexZe6R3X+HqYD2waNvwxhtFokH+tF1sapis5woBHkGvrPX6o2VnQmFgruK
         YnpQ+6OCcV4wg1QOXcQWgTuxtTn15R3kBRszPo7wPndl2vO7vuKEeJ+f7uVVLWGRXP0G
         GMzpDJtcI0TzJiUsATBhps0yIgatd9s+dpw90nP36ObBOcg8Z9GbLVWIWQKU7rwMZx1T
         5KIiUwG01BNA+Qx/yu9ddXxFRoBjwkn3NJGdSOZyUJrzyNaSar4rmKsR1QBl7UFIZ0Qz
         QAuaAJrtteki5noSYdrMXmvfs9UCiwGcjN6K2rcFRuBd0mz1IhzjGzDOpq+xXt3seG+3
         cKuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016170; x=1797620970;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FcILjeOfbDiScLN7yyexe6O0e9L1rjy76xI6FavrgZA=;
        b=kZwprD1tP0eDIQvJBd3j3E2AlBnnD5uJ1LSQGTH2u+MPPGMzFedG5xZOcmHb4nuCy9
         lNguIMPE6pj7UOezHY7vcmxvuJ8sylJ8sKnEKwjNc0JN9nrN6eCi/YPkaOCI4uPMVLBm
         uUbZT+jJsc/KoWMWZLI0or5/Px+5uF+Vx5l4IwUcbMNxzN2kAHIPz1+Varr/XEk3yyMw
         rJst3lWfzAP5NXYMIJ0yMos/vSIf4wtSAV7U2GAJrNgfqeTB6tVBQG7Rbb8ckb7YfJji
         hU/QlLrSYR+FTbLzPEtxMACz/fMzNk/deiGxKio8FZMh6Rh3LjtW5Fp3l9kZrDO04yvP
         087Q==
X-Forwarded-Encrypted: i=1; AL+hErEGD4a2IaT7xTcyBe73eCCHnuVs9QjFC+OShitUMDBCOV5c15s6abd+jNKEHR5PkHUptL4kGCz+Z6I=@lists.linux.dev
X-Gm-Message-State: AB4q+uGv467FJl2QIzqG0VWsvGk5iI/ZsgQXTKzIh/D8AWZY6SJZsSl4
	jWay6zLfcG5Y5lHGFcv1wUJGkgCAX33VJk8xnQShOVPPmRQl0zN9cqR09Fqn9sHS/WUGNbWaf/5
	cAxFHKnbggGpt3A==
X-Received: from ejbks25.prod.google.com ([2002:a17:906:f859:b0:c3f:e2e4:401c])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:96a5:b0:c55:8da8:cd4f with SMTP id a640c23a62f3a-c55d0cc29e5mr253775166b.2.1797016170006;
 Fri, 11 Dec 2026 11:09:30 -0800 (PST)
Date: Fri, 11 Dec 2026 19:09:25 +0000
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
Message-ID: <20261211190756.2674089-3-jpiecuch@google.com>
Subject: [PATCH 2/4] sched_ext: Factor out __dispatch_one() from dispatch_one()
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Split dispatch_one() into __dispatch_one() and a dispatch_one() wrapper.
__dispatch_one() computes and returns the scx_dsp_verdict directly, and
dispatch_one() owns SCX_RQ_IN_DISPATCH and the post-dispatch IMMED
reenqueue check. This removes the has_tasks label and the duplicated
flag-clear exit path.

No functional change.

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext/ext.c | 52 ++++++++++++++++++++----------------------
 1 file changed, 25 insertions(+), 27 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 6872d9e30d93..e52bf1b4f18f 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -3436,15 +3436,12 @@ static inline void maybe_queue_balance_callback(struct rq *rq)
 	rq->scx.flags &= ~SCX_RQ_BAL_CB_PENDING;
 }
 
-static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev)
+static enum scx_dsp_verdict __dispatch_one(struct rq *rq, struct task_struct *prev)
 {
 	struct scx_sched *root_sch = scx_root_protected_live();
 	enum scx_dsp_verdict verdict;
 	s32 cpu = cpu_of(rq);
 
-	lockdep_assert_rq_held(rq);
-	rq->scx.flags |= SCX_RQ_IN_DISPATCH;
-
 	scx_process_sync_ecaps(rq, prev);
 
 	if ((root_sch->ops.flags & SCX_OPS_HAS_CPU_PREEMPT) &&
@@ -3461,10 +3458,8 @@ static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev
 	}
 
 	/* the ecaps sync may have dropped the rq lock */
-	if (scx_dsp_prev_stale(rq, prev)) {
-		verdict = SCX_DSP_RETRY;
-		goto has_tasks;
-	}
+	if (scx_dsp_prev_stale(rq, prev))
+		return SCX_DSP_RETRY;
 
 	if (prev->sched_class == &ext_sched_class) {
 		update_curr_scx(rq);
@@ -3495,25 +3490,21 @@ static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev
 		 * scheduler wants to handle this explicitly, it should
 		 * implement ->cpu_release().
 		 */
-		if ((prev->scx.flags & SCX_TASK_QUEUED) && prev->scx.slice) {
-			verdict = SCX_DSP_PREV;
-			goto has_tasks;
-		}
+		if ((prev->scx.flags & SCX_TASK_QUEUED) && prev->scx.slice)
+			return SCX_DSP_PREV;
 	}
 
 	/* if there already are tasks to run, nothing to do */
-	if (rq->scx.local_dsq.nr) {
-		verdict = SCX_DSP_LOCAL;
-		goto has_tasks;
-	}
+	if (rq->scx.local_dsq.nr)
+		return SCX_DSP_LOCAL;
 
 	verdict = scx_dispatch_sched(root_sch, rq, prev, false);
 
 	/* scx_dispatch_sched() may have dropped the rq lock */
 	if (scx_dsp_prev_stale(rq, prev))
-		verdict = SCX_DSP_RETRY;
+		return SCX_DSP_RETRY;
 	if (verdict != SCX_DSP_NONE)
-		goto has_tasks;
+		return verdict;
 
 	/*
 	 * Didn't find another task to run. Keep running @prev unless its own
@@ -3527,8 +3518,7 @@ static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev
 		if ((!(prev_sch->ops.flags & SCX_OPS_ENQ_LAST) ||
 		     scx_bypassing(prev_sch, cpu)) && scx_task_can_stay_on_cpu(rq, prev)) {
 			__scx_add_event(prev_sch, SCX_EV_DISPATCH_KEEP_LAST, 1);
-			verdict = SCX_DSP_PREV;
-			goto has_tasks;
+			return SCX_DSP_PREV;
 		}
 
 		/*
@@ -3554,15 +3544,22 @@ static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev
 		 * would come after the pick settled on idle. Keep it running on
 		 * the remainder here.
 		 */
-		if (unlikely(prev == scx_rescuee(rq)) && scx_rescue_keep(rq, prev)) {
-			verdict = SCX_DSP_PREV;
-			goto has_tasks;
-		}
+		if (unlikely(prev == scx_rescuee(rq)) && scx_rescue_keep(rq, prev))
+			return SCX_DSP_PREV;
 	}
-	rq->scx.flags &= ~SCX_RQ_IN_DISPATCH;
+
 	return SCX_DSP_NONE;
+}
+
+static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev)
+{
+	enum scx_dsp_verdict verdict;
+
+	lockdep_assert_rq_held(rq);
+	rq->scx.flags |= SCX_RQ_IN_DISPATCH;
+
+	verdict = __dispatch_one(rq, prev);
 
-has_tasks:
 	/*
 	 * @rq may have extra IMMED tasks without reenq scheduled:
 	 *
@@ -3576,7 +3573,8 @@ static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev
 	 * - When dispatch keeps @prev, even a lone IMMED task queued during the
 	 *   dispatch can't run right away.
 	 */
-	if (unlikely((rq->scx.local_dsq.nr > 1 || verdict == SCX_DSP_PREV) &&
+	if (verdict != SCX_DSP_NONE &&
+	    unlikely((rq->scx.local_dsq.nr > 1 || verdict == SCX_DSP_PREV) &&
 		     rq->scx.nr_immed))
 		scx_schedule_reenq_local(rq, 0);
 
-- 
2.56.1.987.g2ec0ab4260-goog

