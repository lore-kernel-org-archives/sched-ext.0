Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998308;
	b=uh7iq0Wsp4E4ToxK4EHR8JiuR96SWInvlrHi5QCRQtVx7Bu1rICJOiysuhx9u/zwmFAo
	 yMb5PCg/NoSzFRNkXXSUKJz1QpsSNvR401rn3q+kjVBfMgWI2BIwM3l+RjZq5SQviau9C
	 osY2D9GmYEhfsXS+1MP+3SnyeaQc9j10bbdZJYsaky1vCMEvD0KlKcSgJtyjNUovTx8oI
	 rcoKFv3Y5S8iKE8OfxMUpSe49Tk3UYrTwJjlUGfWngPSiU5+LcLTXF4B1TIfbf+k+vSGd
	 bwjpA8ZeXis34aK4HjDH8nUjvKN1ADMdREaZ/EKEDRk2rkWjf21ALowTSGHw8VfQ63w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SXcygfNV+uhq8XFRngfMO23rlu5MMHY0ue7sTsCqzOc=;
	b=tYP5NS1dU2uBdNK0Zu3y8KvjOAwuwIbdtTzDLCrPFZ8L8OgnNX7m2fiEydvpB73kWqoR
	 4o1qJTcCXKk64HVM7cII9psEBBxhstgPfOeAPgi1SvSu6/BIvjNS3f+8cYtp05ie8IIFq
	 H+TGnof0IcYmfbIGddpJJsLM1ezhCpGMmJxT3ztr/crtqftnTGIOQZyHE+NHwBTYv9HBv
	 wUJfUpdQX+JV7R0xF1sev41KJrlmp9t8BhVtTYvxhhL/AA4rsbBMMyy7EXGWUt9WNihGv
	 gL1T4MEMzFBYGM2SJqrpo+I/XG8XpQXZg4WyEXVVzO5VkZx9RoCEAReUrg8ucr15buw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Eh+Zf6Z+;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BE1606A6B5
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BE1606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Eh+Zf6Z+
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so8595035e9.2
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998306; x=1797603106; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SXcygfNV+uhq8XFRngfMO23rlu5MMHY0ue7sTsCqzOc=;
        b=Eh+Zf6Z+GBAlKlMM06xZqFpUYAWOlzouTAU5+jpyhnHde8Etg9XeSHLcScONbvo2Rx
         AjsAB+cz9lhflvkjFjWrxuNQ97X791HS4luDA5xC24iic12MV3pGCDOtD8GXrmZt6eDM
         4Wk3FH3maiqcVoDVgockWSXVLBtcAKXQ/9r7pkedcKz169heD+u/rr7nWuRsl+D/ldE7
         ZgyRLqtzcduCjsoFP8qgn8DFR1qetpfA96mLshkUSvtHoKeraJFOCKflmPTMRewOIirk
         h5DiIXbcQN2annKfrHLx347tLyT7izuB2KwXKIpdG0gKu/TxKJZtycGvLOngfSn3PmKt
         Lrdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998306; x=1797603106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SXcygfNV+uhq8XFRngfMO23rlu5MMHY0ue7sTsCqzOc=;
        b=jjOBYE9s7hiODMDpF8WHhARIyQkNpftqbpTVY9NNHFZC/SiGUiiO6USjxfKmC9Jl6F
         IP6jHm6fid5CpPwwfy9vPkUqQMA5ovpZvLBWXvi463jOS+vMRfJg8WdPPHsmjRmBJa7i
         CW/k1iN7k7dI/jnIc2KlcmYSs99VCdAQigMHNW2mmgi1GFETrvd5SRkxW0peQfDlzmQS
         jSA+6xWRqqI+2eyEbnyIvn0FsgWokXHvS4SbjbPbKBf2AD0QtEpVFzGBaJenGJ8g0UPs
         mdepk2GA1O2PQ64/kk0aInXAyOMkEVnOvqxaPxnApAX/0ckEaCrLL7in1iHkyWF2xI9c
         FySA==
X-Forwarded-Encrypted: i=1; AL+hErEHPE+zUc/jp6XI6gAaE+hU7/uVW6OsdepDTeVuCWM72BFivdn4aB79/wwNvACd6Ov0pZFl6dXIDNA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/9+lCTlpk7jhkGFiiM0ry60Z1e70H2BUudIhHifFJNigeqkcIj
	er3U5GP1iq8ka7KReXzktMOHZpa7b3tIcLSOUe4bR4qOpAbR/wolqSPUI6ouO6VxHAQ=
X-Gm-Gg: AZFdTZffyVKzaKFt1UnVWIjL9N0hLpEbENckODlz/+xivEW/ogMrDYE2Mks6S5c+Dpe
	G8eL3JuERD1Bjj2Wy07s/NorfHMrKx3OLGCkHdk/vF8LERbbZWUFJSLwqiFAVdffvYbVP6tN/IL
	LU1oF/fNViG+nb0JZUeJ3Wcl2MVvnCS7TL4hKO3qM6ESR9Ygxi83cYG4xb+2MqVKEbYn/aP2ob2
	8XyjOb8YT0tYo9KD7TG1YPpL4dC6ttAIggQdZ9ij3XbGzPVw5ef8XZiFVnTjALLPZoFssJEXpwo
	LxsV1cWdwCUol0HB/mQpLSv+G1mBx0cicDepmll9vkRwQkulVR/SW/9q0jqI9+Bhs2cRELxDxZr
	aOQ5KrPj+IWYsqwEhKy2DYyEnnFYKVESI/r7MXS1Uad4xIHCdRW75EUo4x+8lH8NNUgvyTyVX/8
	EOHI2zYnXqAamPltPPteDkcZs73I5VQMaEIm3cRMtdizIfOw5T9GbK3L2UvembYeN3ceGyaUKnu
	H4M2X7eUQY/3ERNkZpKINRwy+/O+0SCYpsCnn2TAJ8SiGQ2BYafRAkI6Tuqu43p1ENKM4OSrxn5
	xqwHDa7KwTxXeheaJgYCzPThlbkBP+Q1BivnJTgQa5Cr754=
X-Received: by 2002:a05:600c:3490:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bc27a49b61mr58447845e9.31.1796998306001;
        Fri, 11 Dec 2026 06:11:46 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:45 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 14/20 v4] sched/core: Add rq flag to tick parameters
Date: Fri, 11 Dec 2026 15:11:12 +0100
Message-ID: <20261211141119.1442608-15-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In order to force migration in tick, we need to unlock the rq

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/core.c      | 6 +++---
 kernel/sched/deadline.c  | 2 +-
 kernel/sched/ext/ext.c   | 2 +-
 kernel/sched/fair.c      | 2 +-
 kernel/sched/idle.c      | 2 +-
 kernel/sched/rt.c        | 2 +-
 kernel/sched/sched.h     | 2 +-
 kernel/sched/stop_task.c | 2 +-
 8 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4277091f62e0..eb4c35839065 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -951,7 +951,7 @@ static enum hrtimer_restart hrtick(struct hrtimer *timer)
 
 	rq_lock(rq, &rf);
 	update_rq_clock(rq);
-	rq->donor->sched_class->task_tick(rq, rq->donor, 1);
+	rq->donor->sched_class->task_tick(rq, rq->donor, &rf, 1);
 	rq_unlock(rq, &rf);
 
 	return HRTIMER_NORESTART;
@@ -5891,7 +5891,7 @@ void sched_tick(void)
 	if (dynamic_preempt_lazy() && tif_test_bit(TIF_NEED_RESCHED_LAZY))
 		resched_curr(rq);
 
-	donor->sched_class->task_tick(rq, donor, 0);
+	donor->sched_class->task_tick(rq, donor, &rf, 0);
 	if (sched_feat(LATENCY_WARN))
 		resched_latency = cpu_resched_latency(rq);
 	calc_global_load_tick(rq);
@@ -5987,7 +5987,7 @@ static void sched_tick_remote(struct work_struct *work)
 				u64 delta = rq_clock_task(rq) - curr->se.exec_start;
 				WARN_ON_ONCE(delta > (u64)NSEC_PER_SEC * 30);
 			}
-			curr->sched_class->task_tick(rq, curr, 0);
+			curr->sched_class->task_tick(rq, curr, NULL, 0);
 
 			calc_load_nohz_remote(rq);
 		}
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 33fea0ce25dc..eaa489c1a271 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3020,7 +3020,7 @@ static void put_prev_task_dl(struct rq *rq, struct task_struct *p, struct task_s
  * and everything must be accessed through the @rq and @curr passed in
  * parameters.
  */
-static void task_tick_dl(struct rq *rq, struct task_struct *p, int hrtick)
+static void task_tick_dl(struct rq *rq, struct task_struct *p, struct rq_flags *rf, int hrtick)
 {
 	update_curr_dl(rq);
 
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 81018f6fa45c..59ef22a740d2 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4582,7 +4582,7 @@ void scx_tick(struct rq *rq)
 	update_other_load_avgs(rq);
 }
 
-static void task_tick_scx(struct rq *rq, struct task_struct *donor, int hrtick)
+static void task_tick_scx(struct rq *rq, struct task_struct *donor, struct rq_flags *rf, int hrtick)
 {
 	struct scx_sched *sch = scx_task_sched(donor);
 
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 94f43faefee6..312594284855 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -15730,7 +15730,7 @@ static inline void task_tick_core(struct rq *rq, struct task_struct *curr) {}
  * and everything must be accessed through the @rq and @curr passed in
  * parameters.
  */
-static void task_tick_fair(struct rq *rq, struct task_struct *curr, int hrtick)
+static void task_tick_fair(struct rq *rq, struct task_struct *curr, struct rq_flags *rf, int hrtick)
 {
 	struct sched_entity *se = &curr->se;
 
diff --git a/kernel/sched/idle.c b/kernel/sched/idle.c
index 451b4846219d..ba06edb2d5c3 100644
--- a/kernel/sched/idle.c
+++ b/kernel/sched/idle.c
@@ -542,7 +542,7 @@ dequeue_task_idle(struct rq *rq, struct task_struct *p, int flags)
  * and everything must be accessed through the @rq and @curr passed in
  * parameters.
  */
-static void task_tick_idle(struct rq *rq, struct task_struct *curr, int hrtick)
+static void task_tick_idle(struct rq *rq, struct task_struct *curr, struct rq_flags *rf, int hrtick)
 {
 	update_curr_idle(rq);
 }
diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 81a71aa5f094..093a4d4652e0 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -2551,7 +2551,7 @@ static inline void watchdog(struct rq *rq, struct task_struct *p) { }
  * and everything must be accessed through the @rq and @curr passed in
  * parameters.
  */
-static void task_tick_rt(struct rq *rq, struct task_struct *p, int hrtick)
+static void task_tick_rt(struct rq *rq, struct task_struct *p, struct rq_flags *rf, int hrtick)
 {
 	struct sched_rt_entity *rt_se = &p->rt;
 
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 9258443864de..f70fe1a85825 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2826,7 +2826,7 @@ struct sched_class {
 	 * sched_tick: rq->lock
 	 * sched_tick_remote: rq->lock
 	 */
-	void (*task_tick)(struct rq *rq, struct task_struct *p, int hrtick);
+	void (*task_tick)(struct rq *rq, struct task_struct *p, struct rq_flags *rf, int hrtick);
 	/*
 	 * sched_cgroup_fork: p->pi_lock
 	 */
diff --git a/kernel/sched/stop_task.c b/kernel/sched/stop_task.c
index 1e0109ec36b3..3d99b23afd89 100644
--- a/kernel/sched/stop_task.c
+++ b/kernel/sched/stop_task.c
@@ -74,7 +74,7 @@ static void put_prev_task_stop(struct rq *rq, struct task_struct *prev, struct t
  * and everything must be accessed through the @rq and @curr passed in
  * parameters.
  */
-static void task_tick_stop(struct rq *rq, struct task_struct *curr, int queued)
+static void task_tick_stop(struct rq *rq, struct task_struct *curr, struct rq_flags *rf, int queued)
 {
 }
 
-- 
2.53.0

