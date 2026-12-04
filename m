Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347679;
	b=Pd27iN53TQ1DATNFWg0JfQXp4QTBsydr/lu5uAVehsIbPbWkuJWtzVGS6CihKU/WdMtE
	 Q5u0chifTCI8wkR40uTc9XUryF06/nVhvldVGB/hD4V7mIIJ0dKrB6jGnR8H2gGfhb5qJ
	 zE2ykRHXtftZGpq4qW75YSlbKT2pa4jGYqnop3bBe66R3VTsss6aYTeMS1ZkjavUTMdzA
	 1m8vkvnt2l1AOqCpT02Ln2EyyJA02ScLTjpBAMlQR1LFTkKn6sWZy4cDGOvLv+oq3SXrR
	 lASivkuagNDEC2G93nVxv1IhqxV7/wYwuclKvlPrWO8+/arxcG0NRT3nv1hSTETcaqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AYc0fS2apToF4bz9yFW8iAqaPDhsESzo1LRIcrQ8aUA=;
	b=2Lcab3tQWyPbxCJ6nc4pawceQwXz8Q7QAF7GSOzOhngHBcrDWlXHokgKWCQKQN+19wtZ
	 EYg7dReUr+bFz+0XJt7/5Hj8ACreorhCoiUqRRdmvE85XO3bf4wH8KsGVGdL/ahahmjWO
	 tt7ojqD1wU31VoqnJwGWYMONYwTyIw9wJJW0Q8U5DLx65wccFyWRAYNavScLGaDGyKwtE
	 +hgDyK2DJTIN1C955F9BUiG4ogoMM4WyJ63D4EzugE3bbRxX+l+DkDVw7pVbJESeNPDcr
	 Ptrfc7amCCZbX/XcElKLwuNJYw4nLWXTLJIe+R2do66VczhJTUiFhPmEWhhQra4DaVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYnur3Wc;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C80606A32C
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 01:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C80606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYnur3Wc
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-170135e43c7so885673c88.0
        for <sched-ext@lists.linux.dev>; Thu, 03 Dec 2026 17:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796347679; x=1796952479; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYc0fS2apToF4bz9yFW8iAqaPDhsESzo1LRIcrQ8aUA=;
        b=gYnur3WcvkUlykmZauMyPxRqOxAh5oschyV2HtLEChCGLiahMAK+JLgIk+Y3nI0u1q
         QZWwzvzSmozIJpwHO8ZkwmGW8/RdmLbIMHvugW93mv2vse/J7MUQia30oiufbLWSANi+
         fe2z+sZlSyXSN2+T8jy0nGOqZ66Blr5ilN/qVorDlRj6GKcpvNic3ijkqv0K3/lrIPMA
         tr3YRQ+Gh0XddMwBQx2rJrJeDcu93YZ2XKMVSA8HjVO/0FsPA1WiLlzmlPXx5K1JS9Im
         U/K3BQCQYyIrzj+GqxzE3xdAHPoPAsX62wKWRfHsJ5FKZNzXc9kB5F/2S1Bh0pfjCxDo
         lnug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347679; x=1796952479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AYc0fS2apToF4bz9yFW8iAqaPDhsESzo1LRIcrQ8aUA=;
        b=yMZU8Q9kw9zGMunzJqfN8ewx9yqh0lXadNalsmPLtl+RNATpmWtI1CrR2aVNF7scDK
         B3aoJ+dt1xe/qcR0AbU/UXphuMrOz3ZYnfagroiPSTpRFyi4J9uQJxudo8K3cdI6MCGu
         Js0QRKd2y8fPlo446Omy3kUfRPlJAGjT+2FEMH36LYjiCwJJuoThbkpNfTaTPRVKsawI
         3QJTFQhFuykalo08ywxv8hzdk6fbH4aQKEXdx4TJtcBAa8a4YFXopB5Ul1Z+/jhrQk4+
         7a+/iUPsKZIplhtsnjyFWRvVPsJ/pHx/G+DmK64vwk/iGLXybgOPoIHmb8fCbCR4+zTr
         OZ+Q==
X-Forwarded-Encrypted: i=1; AL+hErFvjXF66jiYuI0f1Cubv8nHZGh16H/sbvqM4NdYlGwzECeOGyZoHR1rhGX9JLZUsv8rgECkN7d8gt8=@lists.linux.dev
X-Gm-Message-State: APuU4Z/1s2zPuPov8FfyYmGJb0o1EF3mSOO4jWX0iSiO3oADGwkUXGCe
	02vK3/qWPln6BwrZCttRFOxN6FmlXYiaZ0If8XkiTY+jdaOXe+br9fZr1Nv8S6w+KdM=
X-Gm-Gg: AZFdTZc1LJbfOoQZ+JfYgkwrG1sr3EksFY/aIKPogaZWId7UeiLWbCrV0y4YsuZhg7i
	AyFXLQyeihxErLwxHzjesd/cUMbortk7NPGGtV5vprUIHqiixQN7elyWDyYYk8KPqvehBFtSs3r
	FdK5nHyv3Q96UfCsXW/XblZD039DMWrGDzFSlWeHYSUerYD0IzdvjdlGUI9hocN8zzqTBTW8xRW
	N6X+pIV1kev6SuiBkBQ1krbGDoiRKEgp3TI+ylurj9O7FwIFcDonte6HwaeqD2JKL701EEr0XF8
	tUQacH0IzJ/UsHy2Mo6bNE0+ZyIaIBkDJ0hGqHAgn5F+qkfecKvUWnSuTs++upZ5G56EQrJslDb
	S97UcwLMIWB9XIK4cu588Oebzm9365mF9cB3mEuS1I2D4ZYkJl4apVbw3zKva1cAd33xA8RKmXq
	qvYmNwiVV9fDEC1uKFiYvKhsGK10yFjDtFdCjSpHe9Qe0YG1UpbDrUAv1DwnEEMQQ4qD1h20drz
	Mn0Uj/9b7Z47dbe8AYkf4GNKukn1neGyBW8P1mx1YcEk4S1fl6NaE1brK9wNM8LZamRubOYZBkP
	K2z3kDiLmcV8yBzicQouA3pU7usWXX0h9G4CD6gmDKSa96iwYr/EIDDjgVDo0Wk3Pg==
X-Received: by 2002:a05:701b:270d:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5d710bb33mr680818c88.30.1796347678543;
        Thu, 03 Dec 2026 17:27:58 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm2376547c88.8.2026.12.03.17.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 17:27:58 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Cheng-Yang Chou <yphbchou0911@gmail.com>,
	Barret Rhoden <brho@google.com>,
	Josh Don <joshdon@google.com>,
	Hao Luo <haoluo@google.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH sched_ext/for-7.4-fixes 1/2] sched_ext: Don't enable or disable a task being forked on class changes
Date: Fri,  4 Dec 2026 01:27:43 +0000
Message-ID: <20261204012744.195571-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204012744.195571-1-hang.zhengyang1010@gmail.com>
References: <20261204012744.195571-1-hang.zhengyang1010@gmail.com>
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

A new task is visible by PID before scx_post_fork() runs and stays in
SCX_TASK_INIT until then. If another task moves it to or off the ext
class with sched_setscheduler() in that window, switching_to_scx()
enables it or switched_from_scx() disables it, and scx_post_fork() then
makes its own transition. ops.enable() runs twice, or ops.disable() runs
for a task that was never enabled, and the state check warns:

  [    8.241338] sched_ext: Invalid task state transition 0x4000000 -> 0x8000000 for scxfk[266]

Leave such a task to scx_post_fork() in both callbacks, and make
scx_post_fork() set READY and check the class under the rq lock that
the callbacks hold.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 kernel/sched/ext/ext.c | 32 +++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 4139b90d37fb..95149321b18f 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4959,6 +4959,11 @@ int scx_fork(struct task_struct *p, struct kernel_clone_args *kargs)
 void scx_post_fork(struct task_struct *p)
 {
 	if (scx_init_task_enabled) {
+		struct rq_flags rf;
+		struct rq *rq;
+
+		/* synchronize against switching_to_scx() and switched_from_scx() */
+		rq = task_rq_lock(p, &rf);
 		scx_set_task_state(p, SCX_TASK_READY);
 
 		/*
@@ -4966,14 +4971,9 @@ void scx_post_fork(struct task_struct *p)
 		 * Otherwise, it'll be enabled in switching_to_scx() if and
 		 * when it's ever configured to run with a SCHED_EXT policy.
 		 */
-		if (p->sched_class == &ext_sched_class) {
-			struct rq_flags rf;
-			struct rq *rq;
-
-			rq = task_rq_lock(p, &rf);
+		if (p->sched_class == &ext_sched_class)
 			scx_enable_task(scx_task_sched(p), p);
-			task_rq_unlock(rq, p, &rf);
-		}
+		task_rq_unlock(rq, p, &rf);
 	}
 
 	scoped_guard(raw_spinlock_irq, &scx_tasks_lock) {
@@ -5107,7 +5107,13 @@ static void switching_to_scx(struct rq *rq, struct task_struct *p)
 	if (task_dead_and_done(p))
 		return;
 
-	scx_enable_task(sch, p);
+	/*
+	 * Only a task being forked can be %INIT here. Enabling the root and
+	 * re-homing take a task from %INIT to %READY under the rq lock held
+	 * here. scx_post_fork() enables a task being forked.
+	 */
+	if (scx_get_task_state(p) != SCX_TASK_INIT)
+		scx_enable_task(sch, p);
 
 	/*
 	 * set_cpus_allowed_scx() is not called while @p is associated with a
@@ -5137,10 +5143,14 @@ static void switched_from_scx(struct rq *rq, struct task_struct *p)
 	 * scx_disable_task() would WARN on the non-%ENABLED state and trigger a
 	 * NONE -> READY validation failure.
 	 *
-	 * Either way, reset @p after ops.disable() has seen the final values. A
-	 * %NONE @p can still be a rescuee under the parent.
+	 * %INIT means @p is being forked and hasn't been enabled yet.
+	 * scx_post_fork() leaves it %READY if it is no longer on the ext class.
+	 *
+	 * In all cases, reset @p after ops.disable() has seen the final values.
+	 * A %NONE @p can still be a rescuee under the parent.
 	 */
-	if (scx_get_task_state(p) != SCX_TASK_NONE)
+	if (scx_get_task_state(p) != SCX_TASK_NONE &&
+	    scx_get_task_state(p) != SCX_TASK_INIT)
 		scx_disable_task(scx_task_sched(p), p);
 	scx_reset_task_fields(rq, p);
 }
-- 
2.53.0

