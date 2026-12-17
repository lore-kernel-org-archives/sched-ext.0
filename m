Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478924;
	b=y8BPsyp/O9l/LMIvXU3NWWsC8anZ3UBgp8Soo5wXQ1F68U32ik4EgRddD8BOnWU6aOSC
	 hrUgHDS/dDLzuxncdY+5BsyZCKZa1Wd9+DTLjxrFWoTAa9+Yi9JxCCm/HpjgRxoV0vdDk
	 8B8ttN4t/XeNNcXzYZW5Nm8GbPuRJAH9SE/eC/mbCURTiZf3J05zI3M8u7tSjEjZAtT+R
	 gqnZOXdjBFLeR0oUlps12HG3ElhtGqySCAXmdMzAghixf04t25NGfTd3lmQHqjB5HVFQU
	 dSzyrQaiQmkgM102f+ajsDRiiKKbmHYFM33EGMhvGshabedjoJ3GiHbb1qEd8Swjdaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=goAE38VM9+3VxLdxWJDaYS1NaUM/AETtbGOUUs0/1+I=;
	b=QkSj5FFRH/hrFJEHzIhFtak1/GGY5F3F8Xbr9gYh8A8mVIXn91D3Vv/dkl78ByOKJsXS
	 sbvSoT7pHF29bNOpblrlZsynAGtBCgeJQoHlQ7ikO+JrFYEFEsRVZYMJI2S3rf/ghS+7W
	 dEm8zmbxqCJEhBIQchf6fM0m5pXJurdylcYY8IR0+1ZnF79U9BUjxSiTOg3Gs95pDBulT
	 E46BXBxqzGV+Fbr476R7i5xbQLgBjQ1FPY7cnnHXc/MJpl5EgeyhSQpLh3cBbHT2QGaxQ
	 fHdmTbYWg/oRENrIZdv016tpr/NCIh+F7lAcPB28LcFwNWj6EDVQKMxAWKnqk24eibg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I+2b5gNK;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EFE606A321
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 03:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22EFE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I+2b5gNK
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so421633eec.1
        for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 19:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478923; x=1798083723; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=goAE38VM9+3VxLdxWJDaYS1NaUM/AETtbGOUUs0/1+I=;
        b=I+2b5gNK9GnGPX/+8d91sZMK7OinjVpZocXHex61i+IR9LL269sc1CTQj1WN/9ki90
         vx4cBg76rjHuQrAdRkOA53S99UvXrscFt7vPTxZfdn+BTDR+FQX63HBzXRz+1AE5fFX9
         Gn+fVtX7OkgFXUMXwu7Q376UX57X2+RksYjmVZSMCABpNzJZE/Zdt3gc7M6HvZER59/i
         yGVeUFhlzQ7B4Ei0HL7GLEv0voaqKj1PDu+F+820Yp68mJL3xf9+OSvLQqzvj+vrrrpz
         O9MktsZ0ieGaLszcbUzcALmGUSMa1yvPMjyXalVp5bUZLptEzvHn+9TGgngA4APDg8zX
         NQnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478923; x=1798083723;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=goAE38VM9+3VxLdxWJDaYS1NaUM/AETtbGOUUs0/1+I=;
        b=trGVMneLRdSTZKGTdSS4EoKIawjbHbgBKRszFYOtOVHR/FDDYDvH4j4QeZXITsbHAC
         3Vjt7gPj3p7LbdtKGXakkThLzNu4vPbRQCjZiQAU4OBhBmWsLCSwjZJAbq1hPyIS8gpI
         58ap5FwkOUw4sxhpKR0ztKtRHYiGW47j+MqeGzCZCZ+P5Fj96po5b69awLZPXUXn0cvp
         E2UC9ga6dGnMPDZVsiJRSV2dCR2ECj3S+PbHPl4CV2Wd6/1lMXXZMfB2YZ/BPl58jvnM
         i4CFISRX7aLOUQmUYZC9osTAK8XoGvOuiHOCCI2BxVMR5mDcUdWz4JCaoao9+7o4siH0
         GJRA==
X-Forwarded-Encrypted: i=1; AL+hErFwQAbR2T6D3eedXg1iW6brAJXIiswIikOQiTgtFgirS3VzTzofZU711ZSiFlwLgD+95mGflOTfJnY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHOYtNBoYCntMQdIsXjUF91/693i7grm8D3Al8ok2jfxm2gEpch
	c08vqa80UzGBCDrweZZIuvr/Bgee3rTiA7uOO1CeCYiLqScrR5JdP1G5HXyodDvCfIortJi++tG
	lrhrzRIEDh52cRV8Xgg==
X-Received: from dybcr40.prod.google.com ([2002:a05:7300:aca8:b0:386:a9a2:8031])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:691e:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38a725f02ccmr635897eec.20.1797478922908;
 Wed, 16 Dec 2026 19:42:02 -0800 (PST)
Date: Wed, 16 Dec 2026 19:41:59 -0800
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
Message-ID: <751621ad76de0774f2876bf86058cb4399757387.1797477291.git.penghuang@google.com>
Subject: [PATCH v2 3/3] sched_ext: Block proxy donor on all class switches to SCX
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

Commit be8be8acb268 ("sched_ext: Block proxy donors before taking
control") blocks retained proxy donors before entering sched_ext so a
blocked task is not carried across scheduling classes without sched_ext
admission. Two class-switch paths into ext_sched_class still miss this:

1. rt_mutex_setprio() does not block a retained RT/DL proxy donor when
   PI deboost returns it to ext_sched_class.
2. __sched_setscheduler() calls scx_prepare_setscheduler(), which checks
   policy == SCHED_EXT instead of next_class == &ext_sched_class. Under
   scx_switched_all(), switching a blocked RT/DL donor to SCHED_NORMAL,
   SCHED_BATCH, or SCHED_IDLE enters ext_sched_class without blocking
   it; conversely, setting policy to SCHED_EXT on a PI-boosted RT/DL
   donor blocks it even though next_class stays RT/DL.

Replace scx_prepare_setscheduler() with scx_prepare_class_switch(),
which calls sched_proxy_block_class_switch() and returns any extra
DEQUEUE_* flags for sched_change_begin(). Invoke it when
prev_class != next_class in rt_mutex_setprio() and when
!(attr->sched_flags & SCHED_FLAG_KEEP_PARAMS) && prev_class !=
next_class in __sched_setscheduler() so SCHED_FLAG_KEEP_PARAMS does not
trigger DEQUEUE_CLASS or donor blocking without changing sched_class.

Fixes: be8be8acb268 ("sched_ext: Block proxy donors before taking control")
Signed-off-by: Peng Huang <penghuang@google.com>
---
 kernel/sched/core.c     |  4 +++-
 kernel/sched/ext/ext.c  | 14 --------------
 kernel/sched/ext/ext.h  | 24 ++++++++++++++++++++++--
 kernel/sched/syscalls.c |  7 ++++---
 4 files changed, 29 insertions(+), 20 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 42597102e3e3..d175afa94979 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7847,8 +7847,10 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 	prev_class = p->sched_class;
 	next_class = __setscheduler_class(p->policy, prio);
 
-	if (prev_class != next_class)
+	if (prev_class != next_class) {
+		queue_flag |= scx_prepare_class_switch(rq, p, next_class);
 		queue_flag |= DEQUEUE_CLASS;
+	}
 
 	scoped_guard (sched_change, p, queue_flag) {
 		/*
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 2fed78e6928e..3ea45de12032 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -5184,20 +5184,6 @@ int scx_check_setscheduler(struct task_struct *p, int policy)
 	return 0;
 }
 
-/*
- * Don't carry a donor retained by another class into sched_ext. The caller
- * has updated the rq clock and invokes this immediately before
- * sched_change_begin() records the task's queued state.
- */
-void scx_prepare_setscheduler(struct task_struct *p, int policy)
-{
-	lockdep_assert_held(&p->pi_lock);
-	lockdep_assert_rq_held(task_rq(p));
-
-	if (scx_enabled() && p->policy != policy && policy == SCHED_EXT)
-		scx_block_proxy_donor(task_rq(p), p);
-}
-
 static void process_ddsp_deferred_locals(struct rq *rq)
 {
 	struct task_struct *p;
diff --git a/kernel/sched/ext/ext.h b/kernel/sched/ext/ext.h
index d32bc01071b0..65095cb0e6b0 100644
--- a/kernel/sched/ext/ext.h
+++ b/kernel/sched/ext/ext.h
@@ -18,7 +18,6 @@ bool scx_can_stop_tick(struct rq *rq);
 void scx_rq_activate(struct rq *rq);
 void scx_rq_deactivate(struct rq *rq);
 int scx_check_setscheduler(struct task_struct *p, int policy);
-void scx_prepare_setscheduler(struct task_struct *p, int policy);
 bool task_should_scx(int policy);
 bool scx_allow_ttwu_queue(const struct task_struct *p);
 bool __scx_allow_proxy_exec(const struct task_struct *p);
@@ -54,6 +53,22 @@ static inline bool task_on_scx(const struct task_struct *p)
 	return scx_enabled() && p->sched_class == &ext_sched_class;
 }
 
+/*
+ * Don't carry a donor retained by another class into sched_ext. Caller
+ * holds @p->pi_lock and @rq's lock, has updated @rq's clock, and
+ * invokes this immediately before sched_change_begin() with
+ * DEQUEUE_CLASS set. Returns extra DEQUEUE_* flags for
+ * sched_change_begin().
+ */
+static inline unsigned int
+scx_prepare_class_switch(struct rq *rq, struct task_struct *p,
+			 const struct sched_class *next_class)
+{
+	if (scx_enabled() && next_class == &ext_sched_class)
+		return sched_proxy_block_class_switch(rq, p);
+	return 0;
+}
+
 #ifdef CONFIG_SCHED_CORE
 bool scx_prio_less(const struct task_struct *a, const struct task_struct *b,
 		   bool in_fi);
@@ -71,8 +86,13 @@ static inline bool scx_can_stop_tick(struct rq *rq) { return true; }
 static inline void scx_rq_activate(struct rq *rq) {}
 static inline void scx_rq_deactivate(struct rq *rq) {}
 static inline int scx_check_setscheduler(struct task_struct *p, int policy) { return 0; }
-static inline void scx_prepare_setscheduler(struct task_struct *p, int policy) {}
 static inline bool task_on_scx(const struct task_struct *p) { return false; }
+static inline unsigned int
+scx_prepare_class_switch(struct rq *rq, struct task_struct *p,
+			 const struct sched_class *next_class)
+{
+	return 0;
+}
 static inline bool scx_allow_ttwu_queue(const struct task_struct *p) { return true; }
 static inline bool scx_allow_proxy_exec(const struct task_struct *p) { return true; }
 static inline void scx_proxy_donor_start(struct rq *rq) {}
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 45a127deeadd..092e3813168b 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -675,10 +675,11 @@ int __sched_setscheduler(struct task_struct *p,
 	prev_class = p->sched_class;
 	next_class = __setscheduler_class(policy, newprio);
 
-	if (prev_class != next_class)
+	if (!(attr->sched_flags & SCHED_FLAG_KEEP_PARAMS) &&
+	    prev_class != next_class) {
+		queue_flags |= scx_prepare_class_switch(rq, p, next_class);
 		queue_flags |= DEQUEUE_CLASS;
-
-	scx_prepare_setscheduler(p, policy);
+	}
 
 	scoped_guard (sched_change, p, queue_flags) {
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

