Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590729;
	b=nINLwqKKFWlJEUotIy3iZVWviMXoFZ9XO8wyNRFeqfrNM7pu6Stc1ksch+kaB5WQPkZF
	 h8PPuQp4FPhOyka9CIHZZ79OR6fIWPNL133SwCJAVPbiAP8dPB1gRng2HEPAr8kiBwObQ
	 aB8G19L6BBECOwfbxBByYSHN9s0L/PenQUgJhsHQ3jWngp1vGixErziuCay0iMEAUME7z
	 a255Joh+Fs4M/vT39vVwxNRebDa8fczwREBxXXodTSsjZby/qFAdA69KQ0CrZWRN9DXFC
	 WPGEoNUL0ZnHiEasu1Ti1UVP42srogkdSVu0ItEgd8+n2LcgmPgbb1P3lWQwExwb14g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590729;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gX0oYgSd8K47njeHnZNdV2lrFgz4VtSaodfG7LrX80I=;
	b=sHPHhWShCaXcDNs3iEi4FgFSakA6l9aMlumsOs0ulpyvhoxhOHZXGJ8Vc8BDO99DGlf+
	 MEmu81WmeUMD1giHAa1SNBRhTjwUIBeP6L+Gn1unR+jh4Z4e3ypZksa2MiX5YleV2rQ1k
	 vYeobdScjGbkb1C092/KNixS8apWsI9vQFiqFdjr4pwC98Zg1EmN6sna4DLp49l+LU5M2
	 lDybxY8UK15pqvDjG7CNwbSahoTx/CdMHy2GNkKfiMTsjV+LE01uoFNAehRDTGp0cBz9F
	 pPaqIEAsGaffdzaR2bddCeGlfJSUpjjCm4DPNqe0uow96QCQvljcdcG9IctogIqsBpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=bkZ8iVgg;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780C6606A683
	for <sched-ext@lists.linux.dev>; Wed, 30 Dec 2026 00:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780C6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=bkZ8iVgg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=gX0oYgSd8K47njeHnZNdV2lrFgz4VtSaodfG7LrX80I=;
	t=1798590729; x=2113950729; b=bkZ8iVggQHIkiOnJk8XO/+qplAEeASgBCSqB7wP+w4ocghP
	qSoyCYK4PTmPuBSBnHbFZlWshGVVkaGUjbOLhlBppwVH618vyU0AQos46MCrFOTauTFYCxsExEQ3F
	y/gE9SMK1MJ3WBrsaDPX0E2bNKxEhlP7VW5Sq+GSnKU9+5xKB5L13Ft8iCEty597v6/+yGSpjzmo5
	1NAatS4bubARxKcgUT/Zhszaht9HwBFnnU5ey4CuDCIuDTTxQc8K5pUs/x8m+hgRYgdlbVZjprfwi
	GbqK5gxlnOV/K/2KsAmqxMKZof0GW9OBT+Vkn9FdJKU6Qe6l8E6/+ykTF4z6eJsg==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xihbq-0000000BC9V-1Dr0;
	Wed, 30 Dec 2026 01:32:06 +0100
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
Subject: [PATCH v9 2/2] sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
Date: Wed, 30 Dec 2026 09:31:49 +0900
Message-ID: <20261230003149.1272512-3-changwoo@igalia.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230003149.1272512-1-changwoo@igalia.com>
References: <20261230003149.1272512-1-changwoo@igalia.com>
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
when the task switches to qmap, and lookup_task_ctx() takes it with
scx_bpf_task_priv(), falling back to task storage otherwise.

scx_bpf_task_priv() returns 0 for a task that isn't on qmap, e.g. one
that has moved to a sub-sched. So the context lookup_task_ctx() returns
is always qmap's, also without the task's rq lock. As with task storage,
a lockless lookup can still race with qmap_exit_task().

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
---
 tools/sched_ext/scx_qmap.bpf.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/tools/sched_ext/scx_qmap.bpf.c b/tools/sched_ext/scx_qmap.bpf.c
index 3951f1f6e3c6..abd6cec42140 100644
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
@@ -256,12 +257,22 @@ static s32 pick_direct_dispatch_cid(struct task_struct *p, s32 prev_cid,
  */
 #define QMAP_TOUCH_ARENA() do { asm volatile("" :: "r"(&arena)); } while (0)
 
+/*
+ * qmap_init_task() caches @p's task_ctx in p->scx.bpf_priv, so that
+ * lookup_task_ctx() takes a few loads instead of a task storage lookup.
+ * scx_bpf_task_priv() returns 0 unless @p is on this sched, e.g. when @p has
+ * moved to a sub-sched, and the lookup then falls back to task storage.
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
@@ -650,13 +661,12 @@ void BPF_STRUCT_OPS(qmap_dequeue, struct task_struct *p, u64 deq_flags)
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
@@ -857,7 +867,7 @@ void BPF_STRUCT_OPS(qmap_dispatch, s32 cid, struct task_struct *prev)
 			if (taskc->highpri)
 				__sync_fetch_and_sub(&qa.nr_highpri_queued, 1);
 
-			update_core_sched_head_seq(p);
+			update_core_sched_head_seq(p, taskc);
 			__sync_fetch_and_add(&qa.nr_dispatched, 1);
 
 			scx_bpf_dsq_insert(p, SHARED_DSQ, slice_ns, 0);
@@ -1059,6 +1069,7 @@ s32 BPF_STRUCT_OPS_SLEEPABLE(qmap_init_task, struct task_struct *p,
 		return -ENOMEM;
 	}
 	v->taskc = taskc;
+	scx_init_task_args_set_priv(args, (u64)taskc);
 	return 0;
 }
 
@@ -1124,17 +1135,15 @@ void BPF_STRUCT_OPS(qmap_dump_cid, struct scx_dump_ctx *dctx, s32 cid, bool idle
 
 void BPF_STRUCT_OPS(qmap_dump_task, struct scx_dump_ctx *dctx, struct task_struct *p)
 {
-	struct task_ctx_stor_val *v;
 	task_ctx_t *taskc;
 
 	QMAP_TOUCH_ARENA();
 
 	if (suppress_dump)
 		return;
-	v = bpf_task_storage_get(&task_ctx_stor, p, NULL, 0);
-	if (!v || !v->taskc)
+	taskc = lookup_task_ctx(p);
+	if (!taskc)
 		return;
-	taskc = v->taskc;
 
 	scx_bpf_dump("QMAP: force_local=%d core_sched_seq=%llu",
 		     taskc->force_local, taskc->core_sched_seq);
-- 
2.98.0

