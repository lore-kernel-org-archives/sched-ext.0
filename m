Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191276;
	b=j8Dsy4+oRcLBMYYIctrujdKmIGK2RnsRHnmIYFnyA0HM+x7Ef/uDAcJHWi6UG475V/jk
	 sz2MSj3rA37GVn/XAgnPJvCG7lokBftgDVjKmIcBjanQz4CIbthQkjUp78oH6KLFtdGbr
	 zuRX4vi24N1TzAHKRPHGvv8eHc3SA7TBWDG3Evv4JIqYNCQ7Qpra+K1l65eh7DZU+FiEm
	 5WwQJzx2QBSR8//pOm+IFkIBq4EycBjFUuIyHQQSw6Idea9C4jvMlavadnge9rD6PY4Na
	 UU5Arfa3dnDc7gJirP1ZieG+DTwYxeK5FhOIcP5amNen8k+vTImDQ/AIjgbxYmLBhsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=o7ptPQtV/EADqIiEN5RgsBw4jnCyJccvQqCQOD1EJkg=;
	b=nNDttO8yDC+Rx0/B2TYcDpho8IpZeeiDVwN4p7i8IxppbX2bcJatotuXuVEnGZ4jc0ci
	 Af3bMKzqc7H2aNRAruD2osg90j40RpvaXfnMec8hUxUGkZUt+iLb1IEztcpll7cm9g/gX
	 4hk1VQJMwJhUu5AVJeFnTRM2ckJYtNFW3Qs2VnbXox67cq6xLcIwUvy055BbaXj9T0eqZ
	 JLAnUpXAVGoe9OM20E2MtRdV0H1htVDmJ/WUw7odFbX3y7ZdBbWCC0O9mfaRhvfnKZgTM
	 GSLr4xl68XZVFQ+j0Q6wbldeVOZ3sFqQdvJEtE0L1HXgAGNGtoRYmALQdgAR9zU38Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ZYU8LQ/S";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7EC1606A323
	for <sched-ext@lists.linux.dev>; Wed,  2 Dec 2026 06:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7EC1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZYU8LQ/S
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso14793072eec.1
        for <sched-ext@lists.linux.dev>; Tue, 01 Dec 2026 22:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796191275; x=1796796075; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o7ptPQtV/EADqIiEN5RgsBw4jnCyJccvQqCQOD1EJkg=;
        b=ZYU8LQ/S5GnO/bbyV1p2N+b+zNFPr5H4u3So6go0AlAiv47UElrBgkAd5H3U71RBLe
         28ROD3bI6noSmo9YZvPprqe2R4vMJyOnrjfdcV9AXtFvs8H6IuY7ymunxAnCWZA1LDhn
         P+XFtfuYqGqudybaTbaK1J9AzOz2XEiISapwJ9BsK++hVk99XxVdYi2XqNApguJpy/wO
         5J3ygEwT/m705mqOQ6/LGgoiziD7OPlbIY93S05/jO9X8VVr9AyUiPDBU0WyGWLL4RJJ
         oClyogjcE9uWJtgk7Ps6SKKxAPzHI+74KZG/1KnWEiYYUzmJMJOe7vBX/SMD+YsNZWny
         s4sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191275; x=1796796075;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o7ptPQtV/EADqIiEN5RgsBw4jnCyJccvQqCQOD1EJkg=;
        b=N/9pUqQ197ytDuZVrsdKtMxUZERDYUbemkNW6Uyk88JNAMwgHAlIKmRfqgapOiehce
         jbaD+I3UkRrBQQLxDs+cfwyom4Bq0IQ+iW4kERhWBFlpg8sIfZkdSjRVBJwARSUSEDAR
         mEDv2JtMtghMiG3Kbaco49xpmGjeGRgkDPRwLWyp/5eJBWV4g/MN7JB4c0YH7WO19Oo0
         MjqVZh4Y9B24ZWBoRZ10R6QB4qG4vVW2Lkd3CwQm8r7OT+RV21cQwujFIaSaJh2SYGGI
         qTv2vVgNPcHxqE/ksWf9NYsndEsf/goXNXEEa+rZlkGh0faxQ1E4zAf03mqEgmm/kjCA
         VGxQ==
X-Forwarded-Encrypted: i=1; AL+hErElPQcnknX1eA2TLv2ZJm7iG+4+YIm7TvAU3hXgOdP59o5G7ADZcrGQ75DHWvMn2K1oAi076aSoGxA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/V0yQIdC+v1Uz1DyoEGAk14AhigtLwfSgW3pbnk739jNaWRZI1
	Ks58euAV9YQNpJdtUEX+nnWB9ETGrEQL0C944PVCY9bgPJ8OQ6WqXvVxOOofRYrCZdcg6ACNvut
	Nwzce8bZ4Si1SroWSLg==
X-Received: from dlgw3-n2.prod.google.com ([2002:a05:701a:cc83:20b0:184:b43a:63ac])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:4306:20b0:1b2:4c54:d976 with SMTP id a92af1059eb24-1b55ff0e104mr34403726c88.31.1796191274162;
 Tue, 01 Dec 2026 22:01:14 -0800 (PST)
Date: Tue,  1 Dec 2026 22:01:13 -0800
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261202060113.1950478-1-penghuang@google.com>
Subject: [PATCH v3] sched_ext, sched/fair: Drain blocked load on scx_switched_all
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, 
	stable@vger.kernel.org, Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

Tasks that exit or migrate while sleeping queue their PELT load and
utilization in cfs_rq->removed rather than deducting and propagating
immediately. When scx_enable() switches all fair tasks to sched_ext,
switched_from_fair() only visits cfs_rq chains that still hold live
fair tasks, leaving unvisited leaf cfs_rqs undrained in rq->cfs.avg.

Once __scx_switched_all is enabled, scheduler_tick() skips
sched_balance_trigger() and fair_sched_class is bypassed, freezing
blocked-load updates. Stale rq->cfs.avg.util_sum can then combine with
active RT/DL util_sum in update_idle_rq_clock_pelt() to exceed divider,
inflating rq->lost_idle_time and stalling rq_clock_pelt().

Export __sched_balance_update_blocked_averages() and call it on each
CPU in scx_enable()'s per-CPU scx_switched_all() loop so pending
cfs_rq->removed entries and task-group propagations are drained cleanly.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
Cc: stable@vger.kernel.org
Signed-off-by: Peng Huang <penghuang@google.com>
Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
---
Peter, Tejun mentioned on v2 [1] that this looks fine to go through
sched_ext and asked for your ack on exporting
__sched_balance_update_blocked_averages() -- resending as a standalone
patch after dropping v2 patch 1/2.

Changes in v3:
- Drop v2 patch 1/2 (clearing residual _sum in update_tg_cfs_*()) per
  Vincent Guittot and resend as a standalone patch.
- Collect Reviewed-by from Vincent Guittot.
- Rebase onto sched_ext/for-7.4-fixes.

Changes in v2:
- Drop the pelt.h workaround from v1 and reuse
  __sched_balance_update_blocked_averages() in scx_enable() under
  scx_switched_all() to drain remaining blocked fair load (Vincent
  Guittot, Tejun Heo).

[1] https://lore.kernel.org/r/322ab097a3e7c2dbae960aee2e8b4573@kernel.org
v1: https://lore.kernel.org/r/20261122015729.2512645-1-penghuang@google.com
v2: https://lore.kernel.org/r/cover.1795462673.git.penghuang@google.com

 kernel/sched/ext/ext.c | 9 ++++-----
 kernel/sched/fair.c    | 7 ++++++-
 kernel/sched/sched.h   | 1 +
 3 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 4139b90d37fb..a8c22249d2a9 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -9086,11 +9086,9 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 		static_branch_enable(&__scx_switched_all);
 
 	/*
-	 * Detach the fair_server bandwidth reservation now that the switch
-	 * is fully committed. In full mode (!SCX_OPS_SWITCH_PARTIAL) no
-	 * task will ever run in the fair class, so give that bandwidth
-	 * back to the RT class. The matching ext_server attach already
-	 * happened earlier; this only releases bandwidth and cannot fail.
+	 * Detach the fair_server bandwidth reservation and drain any
+	 * remaining blocked or removed fair load now that the switch is
+	 * fully committed and periodic fair blocked-load updates stop.
 	 *
 	 * In partial mode keep fair_server attached.
 	 */
@@ -9101,6 +9099,7 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 			guard(rq_lock_irqsave)(rq);
 			update_rq_clock(rq);
 			dl_server_detach_bw(&rq->fair_server);
+			__sched_balance_update_blocked_averages(rq);
 		}
 	}
 
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index cfc982205b98..aa43808eb7e7 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -11623,10 +11623,15 @@ static unsigned long task_h_load(struct task_struct *p)
 }
 #endif /* !CONFIG_FAIR_GROUP_SCHED */
 
-static void __sched_balance_update_blocked_averages(struct rq *rq)
+/*
+ * Update blocked PELT averages for RT/DL/IRQ and fair cfs_rqs on @rq.
+ * Caller must hold @rq's lock and have updated @rq's clock.
+ */
+void __sched_balance_update_blocked_averages(struct rq *rq)
 {
 	bool decayed = false, done = true;
 
+	lockdep_assert_rq_held(rq);
 	update_blocked_load_tick(rq);
 
 	decayed |= __update_blocked_others(rq, &done);
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 017ebb5308df..a40e952f816d 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2958,6 +2958,7 @@ extern struct task_struct *pick_task_idle(struct rq *rq, struct rq_flags *rf);
 extern void update_group_capacity(struct sched_domain *sd, int cpu);
 
 extern void sched_balance_trigger(struct rq *rq);
+void __sched_balance_update_blocked_averages(struct rq *rq);
 
 extern int __set_cpus_allowed_ptr(struct task_struct *p, struct affinity_context *ctx);
 extern void set_cpus_allowed_common(struct task_struct *p, struct affinity_context *ctx);

base-commit: b2b011d3d9cd7e01308ba8fa5775dcd1f2f11f70
-- 
2.56.1.839.g22a8290db9-goog

