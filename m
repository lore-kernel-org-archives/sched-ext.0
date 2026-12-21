Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830940;
	b=LmnYMysJn5g7mUum6hsgIeoqVMVXefBNSM1tW/MK73Qrjz+2Wua8yzk+CaXLyXNdwEfR
	 rW66Y2itL+iqE/XYBEWB6QSfcA3XO8bahYCHifTDBSJsOt7DsW+MskZSEAOIO/+j84YJU
	 Sgq/p85WfC1DeIisUm7dZjzIyEI92iR3b3us1yREEevfCuuDjcVo1sc8ZnBYAfL5TAQ34
	 EGGtHH7ojt24DBD/xkur11vcDvP6tJFCgHiOqvwCv8zn6cIe7Z2qcg6wftLf9gc15iXE7
	 cr4CcbKxpIX5OjY6sRfcOZCG5kmm36REyXfc+it6TafZO2Ry6FWFhRIe1mHKMDQ0FLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830940;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P6ISc7ECeaoyvyr7nbmWK0XnkhO9J3c0FOwDh3kBW90=;
	b=UabrqIhBIPaZDISDbb8SY3DlbyZBgnHzUF/Q2EykknpXjrax8VgZPtdtpqYHyglI19HW
	 5rDDg90LrrPUXhgEMOcth9z0wcWuVEBC1LRuStbQvSot+GjpewrKUzZpkDcbm2aW/O1a8
	 S+bzyt/Xcz5/sohab+7jelJq7rL3Aq7BASIq2FFPtWcrRJsfAeHUMVGOkE/0K95LZ12zD
	 Qjjh5BnQ8U1xRVQT1HS+UtbtRN9W+QF717/b99mpsfW0fpvJOb5/bcEdMFnoA8BlRnSTK
	 q6QRRmObDXRIB923nA+8XuizQM7YXSahyZGX0ABZclDgar/ol6OyTFFMAzAKJ+C787g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=e3o9Ng+2;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA929606A31A
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 05:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA929606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=e3o9Ng+2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=P6ISc7ECeaoyvyr7nbmWK0XnkhO9J3c0FOwDh3kBW90=;
	t=1797830939; x=2113190939; b=e3o9Ng+2NC1ybnU2NXFGOlbEUQ1uSqvVEdojvMDx85EzfTf
	Y/fjHBE066Jw5LkdEcYHPVDqa7gaXHp3e3Q0mFbF7Cxm1CDeJg5gXgAi3M65hrXo+FHo3ShgsRIVT
	8yX0Y/4xCdXosOtVXk5CzqoFsq9Ya4DHrLs0qN8jKXQD+b2H5LqFm7tqUHkI2jwOnudnsfTBmZluV
	RIji0L09x4L/+wwgxD8vK0mTvGtupZ/jT3v2VcOTl1/E6TQXokUrJV7sx2xmJdeasMHyQ1o8GzZyd
	0k02p1bz5XLJceV24LyXmYR2NuBlS9UV2bArX8u5y4swwceRaK2P4Ghc11DR3TOA==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xfVxA-00000008ZsN-03As;
	Mon, 21 Dec 2026 06:28:56 +0100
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
Subject: [PATCH v6 4/7] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
Date: Mon, 21 Dec 2026 14:28:21 +0900
Message-ID: <20261221052824.545151-5-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221052824.545151-1-changwoo@igalia.com>
References: <20261221052824.545151-1-changwoo@igalia.com>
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

BPF schedulers keep their per-task context in task local storage, or in
an arena allocation reached through it, and pay a bpf_task_storage_get()
call per lookup.

Add p->scx.bpf_priv, an opaque u64 of the scheduler that owns the task,
typically an arena pointer to its context. Any BPF program reads it with
a plain load.

ops.init_task() sets the value in scx_init_task_args, and ops.exit_task()
gets it back in scx_exit_task_args. The task may still be on another
scheduler when it's initialized, so the kernel keeps the value in
p->scx.bpf_priv_oob and installs it when the task switches. If the
switch never happens, ops.exit_task() gets the kept value. So each
scheduler gets back exactly what it set, and p->scx.bpf_priv always
holds the owner's value.

A task has at most one pending value, as every non-fork init runs under
cgroup_mutex, or scx_enable_mutex without cgroup support, until the
switch or the cancel, and fork installs the value right away. The kernel
clears the value before ops.exit_task(), so that lockless readers can't
find it once ops.exit_task() frees what it points to, and installs it
with a release store.

With sub-schedulers, a task that a scheduler reaches as a waker, from a
tracing program or in ops.init_task() may belong to another one. A
reader holding the task's locks compares scx_task_sched_id() with its
scx_bpf_sched_id(). A lockless reader tags the value with its id
instead.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 include/linux/sched/ext.h                | 21 ++++++++++
 kernel/sched/ext/ext.c                   | 42 +++++++++++++++++++-
 kernel/sched/ext/internal.h              | 11 ++++++
 kernel/sched/ext/sub.h                   | 15 +++++++-
 tools/sched_ext/include/scx/compat.bpf.h | 49 ++++++++++++++++++++++++
 5 files changed, 136 insertions(+), 2 deletions(-)

diff --git a/include/linux/sched/ext.h b/include/linux/sched/ext.h
index 0605313d268c..185cd0d47394 100644
--- a/include/linux/sched/ext.h
+++ b/include/linux/sched/ext.h
@@ -275,6 +275,27 @@ struct sched_ext_entity {
 	 */
 	atomic64_t		slice_oob;
 
+#ifdef CONFIG_64BIT	/* BPF schedulers and BPF arena need a 64-bit kernel */
+	/*
+	 * Opaque value of the scheduler @p is on, typically an arena pointer
+	 * to its per-task context. The kernel never dereferences it. The
+	 * scheduler's ops.init_task() sets it in scx_init_task_args. It's kept
+	 * in @bpf_priv_oob until @p switches to the scheduler, and handed back
+	 * in scx_exit_task_args, also when @p never switched. Cleared before
+	 * ops.exit_task(). Any BPF program can read it, so a tracing program
+	 * can reach the context of the current task with a single load. A
+	 * lockless reader can race with ops.exit_task() and see a context
+	 * being freed or reused, as with any arena object.
+	 *
+	 * With sub-schedulers, @p may be on another scheduler. A reader
+	 * holding @p's locks compares scx_task_sched_id() with its
+	 * scx_bpf_sched_id(). The value and @p's scheduler change in separate
+	 * stores, so a lockless reader tags the value with its own id instead.
+	 */
+	u64			bpf_priv;
+	u64			bpf_priv_oob;
+#endif
+
 	/*
 	 * Sub-sched cap rejected reenq context, valid only while
 	 * %SCX_TASK_REENQ_CAP is set. @reenq_reason_caps is the SCX_CAP_* bits
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 1af75ea1e12d..b325a732b6f0 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4650,6 +4650,17 @@ int __scx_init_task(struct scx_sched *sch, struct task_struct *p,
 			ret = scx_ops_sanitize_err(sch, "init_task", ret);
 			return ret;
 		}
+
+#ifdef CONFIG_64BIT
+		/*
+		 * @p may still be on another sched, keep the value until @p
+		 * switches to @sch. Only one init is pending at a time, as
+		 * non-fork inits run under cgroup_mutex, or scx_enable_mutex
+		 * without cgroup support, and fork installs the value right
+		 * away.
+		 */
+		p->scx.bpf_priv_oob = args.bpf_priv;
+#endif
 	}
 
 	if (p->scx.disallow) {
@@ -4824,6 +4835,15 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
 		return;
 	}
 
+#ifdef CONFIG_64BIT
+	/*
+	 * Hand @sch its value back and clear it first, so that lockless
+	 * readers can't find it once ops.exit_task() frees what it points to.
+	 */
+	args.bpf_priv = p->scx.bpf_priv;
+	WRITE_ONCE(p->scx.bpf_priv, 0);
+#endif
+
 	if (SCX_HAS_OP(sch, exit_task))
 		SCX_CALL_OP_TASK(sch, exit_task, task_rq(p), p, &args);
 
@@ -4846,6 +4866,15 @@ void scx_sub_init_cancel_task(struct scx_sched *sch, struct task_struct *p)
 	lockdep_assert_held(&p->pi_lock);
 	lockdep_assert_rq_held(task_rq(p));
 
+#ifdef CONFIG_64BIT
+	/*
+	 * @p won't switch to @sch. Hand @sch the value its ops.init_task() set.
+	 * p->scx.bpf_priv belongs to the sched @p is on.
+	 */
+	args.bpf_priv = p->scx.bpf_priv_oob;
+	p->scx.bpf_priv_oob = 0;
+#endif
+
 	/* @p was never associated with @sch, dispatch on the explicit @sch */
 	if (SCX_HAS_OP(sch, exit_task))
 		__SCX_CALL_OP_TASK(sch, ops, exit_task, task_rq(p), p, &args);
@@ -9211,6 +9240,9 @@ static s32 scx_enable(struct scx_enable_cmd *cmd, struct bpf_link *link)
 #include <linux/btf.h>
 
 static const struct btf_type *task_struct_type;
+static const struct btf_type *init_task_args_type;
+
+BTF_ID_LIST_SINGLE(scx_init_task_args_btf_ids, struct, scx_init_task_args)
 
 static bool bpf_scx_is_valid_access(int off, int size,
 				    enum bpf_access_type type,
@@ -9227,7 +9259,7 @@ static bool bpf_scx_is_valid_access(int off, int size,
 	return btf_ctx_access(off, size, type, prog, info);
 }
 
-/* common to both forms: only scx.disallow is writable */
+/* common to both forms: scx.disallow and ops.init_task()'s bpf_priv */
 static int bpf_scx_btf_struct_access_common(const struct bpf_reg_state *reg,
 					    int off, int size)
 {
@@ -9239,6 +9271,13 @@ static int bpf_scx_btf_struct_access_common(const struct bpf_reg_state *reg,
 	    off + size <= offsetofend(struct task_struct, scx.disallow))
 		return SCALAR_VALUE;
 
+#ifdef CONFIG_64BIT
+	if (t == init_task_args_type &&
+	    off >= offsetof(struct scx_init_task_args, bpf_priv) &&
+	    off + size <= offsetofend(struct scx_init_task_args, bpf_priv))
+		return SCALAR_VALUE;
+#endif
+
 	return -EACCES;
 }
 
@@ -9483,6 +9522,7 @@ static void bpf_scx_unreg(void *kdata, struct bpf_link *link)
 static int bpf_scx_init(struct btf *btf)
 {
 	task_struct_type = btf_type_by_id(btf, btf_tracing_ids[BTF_TRACING_TYPE_TASK]);
+	init_task_args_type = btf_type_by_id(btf, scx_init_task_args_btf_ids[0]);
 
 	return 0;
 }
diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index 5087a8bf0cfb..90e45e6167be 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -275,12 +275,23 @@ struct scx_init_task_args {
 	/* the cgroup the task is joining */
 	struct cgroup		*cgroup;
 #endif
+#ifdef CONFIG_64BIT	/* BPF schedulers and BPF arena need a 64-bit kernel */
+	/*
+	 * Out: the value for p->scx.bpf_priv, installed when the task switches
+	 * to the scheduler and handed back to its ops.exit_task().
+	 */
+	u64			bpf_priv;
+#endif
 };
 
 /* argument container for ops.exit_task() */
 struct scx_exit_task_args {
 	/* Whether the task exited before running on sched_ext. */
 	bool cancelled;
+#ifdef CONFIG_64BIT
+	/* What the scheduler's ops.init_task() set in its bpf_priv */
+	u64 bpf_priv;
+#endif
 };
 
 /**
diff --git a/kernel/sched/ext/sub.h b/kernel/sched/ext/sub.h
index db95df9226a6..8de707c41626 100644
--- a/kernel/sched/ext/sub.h
+++ b/kernel/sched/ext/sub.h
@@ -12,9 +12,22 @@
 
 #include "internal.h"
 
-/* Also without sub-scheds, as BPF's scx_task_sched_id() reads it */
+/*
+ * Also without sub-scheds, as BPF's scx_task_sched_id() reads it. @p's value
+ * for its old sched never reaches @sch, which gets what its ops.init_task()
+ * set.
+ */
 static inline void scx_set_task_sched(struct task_struct *p, struct scx_sched *sch)
 {
+#ifdef CONFIG_64BIT	/* only set from ops.init_task(), see there */
+	if (sch) {
+		/* Lockless readers may dereference the value */
+		smp_store_release(&p->scx.bpf_priv, p->scx.bpf_priv_oob);
+		p->scx.bpf_priv_oob = 0;
+	} else {
+		WRITE_ONCE(p->scx.bpf_priv, 0);
+	}
+#endif
 	rcu_assign_pointer(p->scx.sched, sch);
 }
 
diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/include/scx/compat.bpf.h
index 0ed9727abc27..83d37e51572e 100644
--- a/tools/sched_ext/include/scx/compat.bpf.h
+++ b/tools/sched_ext/include/scx/compat.bpf.h
@@ -487,6 +487,55 @@ static inline void scx_bpf_task_set_lazy_resched(struct task_struct *p, bool laz
 		scx_bpf_task_set_lazy_resched___new(p, lazy);
 }
 
+/*
+ * v7.5: Add p->scx.bpf_priv. ops.init_task() sets the value in its args, and
+ * ops.exit_task() gets it back in its args.
+ */
+struct scx_init_task_args___bpf_priv {
+	u64 bpf_priv;
+} __attribute__((preserve_access_index));
+
+struct scx_exit_task_args___bpf_priv {
+	u64 bpf_priv;
+} __attribute__((preserve_access_index));
+
+/* From ops.init_task(), %false on kernels without p->scx.bpf_priv */
+static __always_inline bool
+scx_init_task_args_set_priv(struct scx_init_task_args *args, u64 priv)
+{
+	struct scx_init_task_args___bpf_priv *a = (void *)args;
+
+	if (!bpf_core_field_exists(a->bpf_priv))
+		return false;
+	a->bpf_priv = priv;
+	return true;
+}
+
+/* From ops.exit_task(), 0 on kernels without p->scx.bpf_priv */
+static __always_inline u64
+scx_exit_task_args_priv(const struct scx_exit_task_args *args)
+{
+	const struct scx_exit_task_args___bpf_priv *a = (const void *)args;
+
+	if (bpf_core_field_exists(a->bpf_priv))
+		return a->bpf_priv;
+	return 0;
+}
+
+struct sched_ext_entity___bpf_priv {
+	u64 bpf_priv;
+} __attribute__((preserve_access_index));
+
+/* p->scx.bpf_priv, or 0 on kernels without it */
+static __always_inline u64 scx_bpf_task_priv(const struct task_struct *p)
+{
+	struct sched_ext_entity___bpf_priv *scx = (void *)&p->scx;
+
+	if (bpf_core_field_exists(scx->bpf_priv))
+		return READ_ONCE(scx->bpf_priv);
+	return 0;
+}
+
 /*
  * v7.5: Add scx_bpf_sched_id(). Ids start at 1, increase monotonically and are
  * never reused. 0 means no scheduler, including on kernels without the kfunc.
-- 
2.56.1

