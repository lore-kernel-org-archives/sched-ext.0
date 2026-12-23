Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030993;
	b=QKrSH/Et0IvJmWDapFGRwkT8KC/MlbtZ0nwHbuP+9PchzDCh+QkuaPSKI62RAuqXuRqI
	 YPZDmk5yrcXs9NWKmYETsvDBY+TH/4GNfU+zj+8c8eINpXagi7vJ/Rz6wa2ZbzdKrS6fa
	 dfNanTSp378V4juD9Jtlecc1Cz2F7CRViOA4X4Y/kVAeU6mcuuspal8diazyFS6ZIXrUL
	 yzNqw5L0dsa6ZACIfMt4vfmyOmYhTj8UbpAWnvvOBDS2aks3yeMEffjQYROjg+xFhcDox
	 BdPlGezeVhmMli3YmPMJ+76XWdAc6PfhIcID8o5qxQMpnhaWprB2RAkj/c9cd14XWtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030993;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QsLgz/BKvf6ppqrKRe9BO7sTtar06DznPMxy4a0w6EY=;
	b=QyjyKAL8n3ZwxbBcKkKT1yHdxwl/0Qa5RSb0TcHtR703XZ1OiPjgSsOxKWwmXO1crHC3
	 pCMc4ToqBv5ctjO8KCkSeIjwTvYhJlyRVnyUBQMKieXvb8OZ8ZhtBYkEnvUDa6O0upyAn
	 ok6tGxyfloacqAbBR7n3wAMshoIBEHtQy4wWrFqUyz43MT5RowjQQyQlekuKq8uqqJPgz
	 bgS9TfYZRn0QqKWlqi4XuoAdkBYsIXCB7KqJtg77rfUh3RpjvIwWiVSLnICBYyv157fus
	 /SobfsOr3Rtyd2azwqVt4svbAc3FDZ7Z9mgWVRLNPb3MUOA03ACobP9PHcXppg4DThQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ZoDWRY5g;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45204606A31A
	for <sched-ext@lists.linux.dev>; Wed, 23 Dec 2026 13:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45204606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ZoDWRY5g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=QsLgz/BKvf6ppqrKRe9BO7sTtar06DznPMxy4a0w6EY=;
	t=1798030991; x=2113390991; b=ZoDWRY5gHZPQ+rAz9uM7ZyH89S3E2JC2thFEpMcmAXn6CP2
	ZJVUG9igIsbHB3JPJUmiOV/QI6jXWaKH2hX2F1kY/g1RQp2MdGnntPG2ByYmFb/XXdRh9+QLovbHG
	Ly8hUy5yciGo6L3LPIkK5Ni/Aw/0BviUPJAjdhned3HZD8HYm1ePPU37hPZGNBBI83V8plOrqwIXV
	FqQ96EvG/Y5qB6y3lplJBBbJ+Zz1hIAi6AyvZeQzb8JlVHmEbG04tHMtlIitdh8E5ac0im8zDNqz/
	IUu6Tm5HGHt019+KllfqCsw9xRfsKaxCQr3g+eDAOLMEoyQu5e8iSyVb/LTflkIA==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xgLzl-00000009U34-1TA0;
	Wed, 23 Dec 2026 14:03:05 +0100
From: Changwoo Min <changwoo@igalia.com>
To: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com
Cc: david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>,
	kernel-dev@igalia.com,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7] sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
Date: Wed, 23 Dec 2026 22:02:59 +0900
Message-ID: <20261223130259.311038-1-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <e82a9c7e76c6b9a004b4fe8d0773c7e1@kernel.org>
References: <e82a9c7e76c6b9a004b4fe8d0773c7e1@kernel.org>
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

Show how a scheduler uses p->scx.bpf_priv. lookup_task_ctx() runs in most
qmap callbacks and costs a task storage lookup each time. qmap_init_task()
now sets the task_ctx arena pointer in its args, which the kernel installs
when the task switches to qmap, and lookup_task_ctx() takes it with a
single load, falling back to task storage otherwise.

The ops called for a task run only while qmap owns it, so they use the
value as is. qmap_core_sched_before() and qmap_dump_task() can see the
tasks of qmap's sub-scheds. They run with the task's rq locked, so they
check the owner with scx_task_sched_id() first. scan_shared_dsq() reads
the value without the lock, which is fine as the kernel rechecks a task
when it's moved or re-enqueued.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
---
Tejun applied patches 1-4, 6 and 7 of v6 to sched_ext/for-7.6. This
resends patch 5, reworked as he suggested.

ChangeLog v6 -> v7:
 - Store the plain task_ctx pointer and drop the tag (Tejun). This also
   drops the tag collision Sashiko reported on v6.
 - Check the owner in qmap_core_sched_before() and qmap_dump_task()
   (Tejun).
 - Pass the task_ctx the caller already has to
   update_core_sched_head_seq() (Tejun).

v6: https://lore.kernel.org/r/20261221052824.545151-1-changwoo@igalia.com

 tools/sched_ext/scx_qmap.bpf.c | 47 ++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/tools/sched_ext/scx_qmap.bpf.c b/tools/sched_ext/scx_qmap.bpf.c
index 3951f1f6e3c6..80be6d694b08 100644
--- a/tools/sched_ext/scx_qmap.bpf.c
+++ b/tools/sched_ext/scx_qmap.bpf.c
@@ -9,6 +9,7 @@
  * - BPF arena for scheduler state.
  * - Core-sched support.
  * - Hierarchical sub-scheduling: delegating cpus to child cgroup schedulers.
+ * - Caching the per-task context in p->scx.bpf_priv.
  *
  * scx_qmap is often used to exercise sched_ext features as they land. It is
  * coupled with the kernel it ships with and uses its sched_ext interfaces
@@ -256,18 +257,38 @@ static s32 pick_direct_dispatch_cid(struct task_struct *p, s32 prev_cid,
  */
 #define QMAP_TOUCH_ARENA() do { asm volatile("" :: "r"(&arena)); } while (0)
 
+/*
+ * qmap_init_task() caches @p's task_ctx in p->scx.bpf_priv, so that
+ * lookup_task_ctx() takes a load instead of a task storage lookup. The kernel
+ * installs the value when @p switches to this sched and clears it before
+ * qmap_exit_task(). The field holds the value of the sched owning @p, and the
+ * ops called for @p run only while this sched owns it. Where qmap can see the
+ * tasks of its sub-scheds, use lookup_own_task_ctx().
+ */
 static task_ctx_t *lookup_task_ctx(struct task_struct *p)
 {
 	struct task_ctx_stor_val *v;
+	u64 priv = scx_bpf_task_priv(p);
 
 	QMAP_TOUCH_ARENA();
 
+	if (priv)
+		return (task_ctx_t *)priv;
+
 	v = bpf_task_storage_get(&task_ctx_stor, p, 0, 0);
 	if (!v || !v->taskc)
 		return NULL;
 	return v->taskc;
 }
 
+/* For a task that may belong to a sub-sched, with its rq locked */
+static task_ctx_t *lookup_own_task_ctx(struct task_struct *p)
+{
+	if (scx_task_sched_id(p) != scx_bpf_sched_id())
+		return NULL;
+	return lookup_task_ctx(p);
+}
+
 /* Append @taskc to the tail of @fifo. Must not already be queued. */
 static void qmap_fifo_enqueue(struct qmap_fifo __arena *fifo, task_ctx_t *taskc)
 {
@@ -650,13 +671,12 @@ void BPF_STRUCT_OPS(qmap_dequeue, struct task_struct *p, u64 deq_flags)
 	}
 }
 
-static void update_core_sched_head_seq(struct task_struct *p)
+static void update_core_sched_head_seq(struct task_struct *p,
+				       task_ctx_t *taskc)
 {
 	int idx = weight_to_idx(p->scx.weight);
-	task_ctx_t *taskc;
 
-	if ((taskc = lookup_task_ctx(p)))
-		qa.core_sched_head_seqs[idx] = taskc->core_sched_seq;
+	qa.core_sched_head_seqs[idx] = taskc->core_sched_seq;
 }
 
 /*
@@ -706,6 +726,12 @@ static bool scan_shared_dsq(bool from_timer)
 	s32 this_cid = scx_bpf_this_cid();
 	u32 nr_cids = scx_bpf_nr_cids();
 
+	/*
+	 * Without @p's rq lock, @p may have just moved to a sub-sched, and
+	 * lookup_task_ctx() then reads that sched's value. That's fine, as the
+	 * kernel rechecks @p when it's moved or re-enqueued.
+	 */
+
 	/* rescue strands and move highpri tasks to HIGHPRI_DSQ */
 	bpf_for_each(scx_dsq, p, SHARED_DSQ, 0) {
 		static u64 highpri_seq;
@@ -857,7 +883,7 @@ void BPF_STRUCT_OPS(qmap_dispatch, s32 cid, struct task_struct *prev)
 			if (taskc->highpri)
 				__sync_fetch_and_sub(&qa.nr_highpri_queued, 1);
 
-			update_core_sched_head_seq(p);
+			update_core_sched_head_seq(p, taskc);
 			__sync_fetch_and_add(&qa.nr_dispatched, 1);
 
 			scx_bpf_dsq_insert(p, SHARED_DSQ, slice_ns, 0);
@@ -988,8 +1014,8 @@ static s64 task_qdist(struct task_struct *p, task_ctx_t *taskc)
 bool BPF_STRUCT_OPS(qmap_core_sched_before,
 		    struct task_struct *a, struct task_struct *b)
 {
-	task_ctx_t *taskc_a = lookup_task_ctx(a);
-	task_ctx_t *taskc_b = lookup_task_ctx(b);
+	task_ctx_t *taskc_a = lookup_own_task_ctx(a);
+	task_ctx_t *taskc_b = lookup_own_task_ctx(b);
 
 	/*
 	 * A task delegated to a sub-scheduler has no task_ctx here. Order such
@@ -1059,6 +1085,7 @@ s32 BPF_STRUCT_OPS_SLEEPABLE(qmap_init_task, struct task_struct *p,
 		return -ENOMEM;
 	}
 	v->taskc = taskc;
+	scx_init_task_args_set_priv(args, (u64)taskc);
 	return 0;
 }
 
@@ -1124,17 +1151,15 @@ void BPF_STRUCT_OPS(qmap_dump_cid, struct scx_dump_ctx *dctx, s32 cid, bool idle
 
 void BPF_STRUCT_OPS(qmap_dump_task, struct scx_dump_ctx *dctx, struct task_struct *p)
 {
-	struct task_ctx_stor_val *v;
 	task_ctx_t *taskc;
 
 	QMAP_TOUCH_ARENA();
 
 	if (suppress_dump)
 		return;
-	v = bpf_task_storage_get(&task_ctx_stor, p, NULL, 0);
-	if (!v || !v->taskc)
+	taskc = lookup_own_task_ctx(p);
+	if (!taskc)
 		return;
-	taskc = v->taskc;
 
 	scx_bpf_dump("QMAP: force_local=%d core_sched_seq=%llu",
 		     taskc->force_local, taskc->core_sched_seq);

base-commit: 298e37d8456a8b5c4900ac63472973f4fa27166e
-- 
2.56.1

