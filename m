Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590724;
	b=GleZfKTB9QoS3v0XCDK3VbfgfiYKxWnvSH6tgX8SvDLNoUk/hdxZij1K7usmW6+1U6jC
	 3rpqeVoZhP2HzVQ/DPGUqIyWZrv/8p7wM5FtEecGnGUqj6ywg5nI5gMCyxVJk7NWnzp6j
	 EbGM+W0x+IJvOYUmlBCbcxpXtC922JrXeTDXswc/OViGWmxHB/K1MSmXnr2phAVjRuef5
	 Xdc9EU0wnWkN56VBY58ERHAARbPBf1JaD1KR4vHderCNG25BNygqHcAfQDxGAxavKug5V
	 +ZCwQF6TQrPHOLW29izI/2i31vAmpp8O58+YTVKDH76D4Pk9pzw5UGGc5d728IHcaTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590724;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jWnydhhWLNRWQ9mONrsj3/oZY6cBFKNvE+nfvL3E+U8=;
	b=SeckP+aDCFvs2wuxgxx37mJ/Ts1B1PdzIp157y9xaWcTdgYcoSdx6bMAaKWuRdt9LHNK
	 B+2EnC/v/iP2vakeYKbkPKqIPOBaYRl+gOPKZqY+t/uAC0EAe3H4ACZqQA25B33nubJnU
	 2/9qNzMw2xW3+i+lQqxVvwiqw5FHNGi1pR8aL0Nb95VgAojIl7X9vqavFJke/FqLNJJ89
	 5pelF5MMdlBeqboSSYnxNig5M8kTx8WOul/MkUlIIGGSASQvHTZU++ckIN0UgXiz96maK
	 msqOOOqbp5jHPt/g87FFu3s2qmA1hOc6aEXN3rUnkBgjfzZCINWxeLiQGm2uqPNKuRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QPPAX6JF;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB13606A31F
	for <sched-ext@lists.linux.dev>; Wed, 30 Dec 2026 00:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB13606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QPPAX6JF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=jWnydhhWLNRWQ9mONrsj3/oZY6cBFKNvE+nfvL3E+U8=;
	t=1798590724; x=2113950724; b=QPPAX6JFL1OcJg0xx6mgQO5m5T6ZZibFkDCf4C97gf1Yg6w
	Fwg/RX/nr7vrYwWr+PXbo/CWWswYbxl6vO6Ipvvr81qtCuOk3OA7Z/CHn2A06ZxJLVcSKki1IFBC2
	OE8OBkVDhpc7o4MuVhTocq+XUz3enIIMG85Wv7UXStf4d4XSaVxFsBFuyLocqz5g+PUJXQA8M/AH6
	JKDhEAMJmtQe9uj2uAF7Pk0ZS2O7V0jR+PbR9JW9F1b/UyMaqZ2ZCz1oVvn6gN31pAwnQvzsw/EUr
	84leKKUdWdSZP0ffkrYZD7QHUMgMkfm0jSMgS/LpiEnEjndyJkBAeMTYLwuD+aeA==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xihbk-0000000BC96-3BSE;
	Wed, 30 Dec 2026 01:32:01 +0100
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
Subject: [PATCH v9 1/2] sched_ext: Check the owner of p->scx.bpf_priv in scx_bpf_task_priv()
Date: Wed, 30 Dec 2026 09:31:48 +0900
Message-ID: <20261230003149.1272512-2-changwoo@igalia.com>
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

Commit b07817f20c61 ("sched_ext: Add p->scx.bpf_priv for O(1) task
context lookup") leaves it to the scheduler to check that the value is
its own. With sub-schedulers, a task can move to another scheduler
whenever its rq lock isn't held, even in the middle of an op that drops
the lock. This is too easy to get wrong.

Record the owner's id and a sequence count next to the value, updated
under the task's rq lock as with a seqcount. scx_bpf_task_priv() returns
the value only if the count is even and stable and the id is the
caller's. The count catches a task that moves away and back. Like
p->scx.slice_oob, keep only the low 32 bits of the id, so the three
fields are compact and, where the layout allows, are read from a single
cacheline.

Mark scx_bpf_sched_id() KF_SPINLOCK_SAFE. The reader calls it, and
without the flag the verifier rejects a lookup inside a BPF spin lock.
The kfunc only reads the id under RCU.

The reader orders its loads with read barriers. The verifier rejects
load_acquire on a task pointer that is trusted on one path and RCU on
another, as in a subprogram called with both.

The reader caches the caller's id in a global, read on every lookup. Add
__scx_read_mostly, which puts such a global in a section of its own, so
that a write to another global doesn't bounce its cacheline.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 include/linux/sched/ext.h                | 22 ++++---
 kernel/sched/ext/ext.c                   |  4 +-
 kernel/sched/ext/sub.h                   | 26 ++++++++-
 tools/sched_ext/include/scx/common.bpf.h |  6 ++
 tools/sched_ext/include/scx/compat.bpf.h | 73 ++++++++++++++++++++++--
 5 files changed, 112 insertions(+), 19 deletions(-)

diff --git a/include/linux/sched/ext.h b/include/linux/sched/ext.h
index 185cd0d47394..ecedab84059c 100644
--- a/include/linux/sched/ext.h
+++ b/include/linux/sched/ext.h
@@ -282,17 +282,23 @@ struct sched_ext_entity {
 	 * scheduler's ops.init_task() sets it in scx_init_task_args. It's kept
 	 * in @bpf_priv_oob until @p switches to the scheduler, and handed back
 	 * in scx_exit_task_args, also when @p never switched. Cleared before
-	 * ops.exit_task(). Any BPF program can read it, so a tracing program
-	 * can reach the context of the current task with a single load. A
-	 * lockless reader can race with ops.exit_task() and see a context
-	 * being freed or reused, as with any arena object.
+	 * ops.exit_task().
 	 *
-	 * With sub-schedulers, @p may be on another scheduler. A reader
-	 * holding @p's locks compares scx_task_sched_id() with its
-	 * scx_bpf_sched_id(). The value and @p's scheduler change in separate
-	 * stores, so a lockless reader tags the value with its own id instead.
+	 * @bpf_priv_sched_id is the low 32 bits of the id of the scheduler
+	 * @bpf_priv belongs to, see scx_bpf_sched_id(). As with @slice_oob,
+	 * the id is truncated to keep the fields compact. @bpf_priv_seq counts
+	 * their updates and is odd while one is in progress, as with a
+	 * seqcount. Any BPF program can read the three. @p may move to another
+	 * scheduler whenever its rq lock isn't held, so a reader checks that
+	 * @bpf_priv_seq is even and stays the same across the reads, and that
+	 * @bpf_priv_sched_id is its own, as scx_bpf_task_priv() in
+	 * compat.bpf.h does. A lockless reader can still race with
+	 * ops.exit_task() and see a context being freed or reused, as with any
+	 * arena object.
 	 */
 	u64			bpf_priv;
+	u32			bpf_priv_seq;
+	u32			bpf_priv_sched_id;
 	u64			bpf_priv_oob;
 #endif
 
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index d690cca8dec8..8ae245c3b5aa 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4852,7 +4852,7 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
 	 * readers can't find it once ops.exit_task() frees what it points to.
 	 */
 	args.bpf_priv = p->scx.bpf_priv;
-	WRITE_ONCE(p->scx.bpf_priv, 0);
+	scx_set_task_bpf_priv(p, 0, 0);
 #endif
 
 	if (SCX_HAS_OP(sch, exit_task))
@@ -12366,7 +12366,7 @@ BTF_ID_FLAGS(func, scx_bpf_get_online_cpumask, KF_ACQUIRE)
 BTF_ID_FLAGS(func, scx_bpf_put_cpumask, KF_RELEASE)
 BTF_ID_FLAGS(func, scx_bpf_task_running, KF_RCU)
 BTF_ID_FLAGS(func, scx_bpf_task_cpu, KF_RCU)
-BTF_ID_FLAGS(func, scx_bpf_sched_id, KF_IMPLICIT_ARGS)
+BTF_ID_FLAGS(func, scx_bpf_sched_id, KF_IMPLICIT_ARGS | KF_SPINLOCK_SAFE)
 BTF_ID_FLAGS(func, scx_bpf_task_cid, KF_RCU)
 BTF_ID_FLAGS(func, scx_bpf_locked_rq, KF_IMPLICIT_ARGS | KF_RET_NULL)
 BTF_ID_FLAGS(func, scx_bpf_cpu_curr, KF_IMPLICIT_ARGS | KF_RET_NULL | KF_RCU_PROTECTED)
diff --git a/kernel/sched/ext/sub.h b/kernel/sched/ext/sub.h
index 8de707c41626..b79e24e2ce1a 100644
--- a/kernel/sched/ext/sub.h
+++ b/kernel/sched/ext/sub.h
@@ -12,6 +12,27 @@
 
 #include "internal.h"
 
+/*
+ * Follows the seqcount write protocol. Writers hold @p's rq lock, or @p isn't
+ * visible yet. See sched_ext_entity's @bpf_priv for the read side.
+ */
+static inline void scx_set_task_bpf_priv(struct task_struct *p, u64 priv,
+					 u64 sched_id)
+{
+#ifdef CONFIG_64BIT
+	u32 seq = p->scx.bpf_priv_seq;
+
+	WRITE_ONCE(p->scx.bpf_priv_seq, seq + 1);
+	/* Also orders what ops.init_task() stored to what @priv points to */
+	smp_wmb();
+	WRITE_ONCE(p->scx.bpf_priv, priv);
+	WRITE_ONCE(p->scx.bpf_priv_sched_id, (u32)sched_id);
+	/* Readers that see the even count see the new value and id */
+	smp_wmb();
+	WRITE_ONCE(p->scx.bpf_priv_seq, seq + 2);
+#endif
+}
+
 /*
  * Also without sub-scheds, as BPF's scx_task_sched_id() reads it. @p's value
  * for its old sched never reaches @sch, which gets what its ops.init_task()
@@ -21,11 +42,10 @@ static inline void scx_set_task_sched(struct task_struct *p, struct scx_sched *s
 {
 #ifdef CONFIG_64BIT	/* only set from ops.init_task(), see there */
 	if (sch) {
-		/* Lockless readers may dereference the value */
-		smp_store_release(&p->scx.bpf_priv, p->scx.bpf_priv_oob);
+		scx_set_task_bpf_priv(p, p->scx.bpf_priv_oob, sch->id);
 		p->scx.bpf_priv_oob = 0;
 	} else {
-		WRITE_ONCE(p->scx.bpf_priv, 0);
+		scx_set_task_bpf_priv(p, 0, 0);
 	}
 #endif
 	rcu_assign_pointer(p->scx.sched, sch);
diff --git a/tools/sched_ext/include/scx/common.bpf.h b/tools/sched_ext/include/scx/common.bpf.h
index 05d33c320c5a..b547425161cf 100644
--- a/tools/sched_ext/include/scx/common.bpf.h
+++ b/tools/sched_ext/include/scx/common.bpf.h
@@ -387,6 +387,12 @@ BPF_PROG(name, ##args)
 #define __contains(name, node) __attribute__((btf_decl_tag("contains:" #name ":" #node)))
 #define private(name) SEC(".data." #name) __hidden __attribute__((aligned(8)))
 
+/*
+ * Keeps a rarely changing global out of the cachelines of frequently updated
+ * ones, by putting it in a section, and so a map, of its own.
+ */
+#define __scx_read_mostly SEC(".data.scx_read_mostly")
+
 void *bpf_obj_new_impl(__u64 local_type_id, void *meta) __ksym;
 void bpf_obj_drop_impl(void *kptr, void *meta) __ksym;
 
diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/include/scx/compat.bpf.h
index 83d37e51572e..7b0d26cd65c4 100644
--- a/tools/sched_ext/include/scx/compat.bpf.h
+++ b/tools/sched_ext/include/scx/compat.bpf.h
@@ -524,24 +524,85 @@ scx_exit_task_args_priv(const struct scx_exit_task_args *args)
 
 struct sched_ext_entity___bpf_priv {
 	u64 bpf_priv;
+	u32 bpf_priv_seq;
+	u32 bpf_priv_sched_id;
 } __attribute__((preserve_access_index));
 
-/* p->scx.bpf_priv, or 0 on kernels without it */
+u64 scx_bpf_sched_id___new(void) __ksym __weak;
+
+/*
+ * Orders the loads before it against those after it. x86 and s390 don't
+ * reorder loads. Elsewhere a fetching atomic, which BPF JITs emit fully
+ * ordered, does.
+ * load_acquire can't be used, as the verifier rejects it on a task pointer
+ * that is trusted on one path and RCU on another.
+ */
+static __always_inline void __scx_smp_rmb(void)
+{
+#if defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_s390)
+	barrier();
+#else
+	volatile u64 v = 0;
+	u64 r;
+
+	/* Use the result, or clang may emit the unordered non-fetching add */
+	r = __sync_fetch_and_add(&v, 0);
+	asm volatile("" :: "r"(r));
+#endif
+}
+
+/*
+ * p->scx.bpf_priv if it belongs to the calling scheduler, 0 otherwise or on
+ * kernels without it. The kernel updates the value, the low 32 bits of its
+ * owner's id and a sequence count together. Read them all with the count even
+ * and unchanged.
+ *
+ * The caller's id is cached in a static shared by all programs in the BPF
+ * object, so the object must not attach more than one scheduler at a time.
+ * Like scx_bpf_sched_id(), only programs that can call scx kfuncs may use it.
+ */
 static __always_inline u64 scx_bpf_task_priv(const struct task_struct *p)
 {
 	struct sched_ext_entity___bpf_priv *scx = (void *)&p->scx;
+	static u64 own_id __scx_read_mostly;
+	u32 seq, id;
+	u64 priv;
 
-	if (bpf_core_field_exists(scx->bpf_priv))
-		return READ_ONCE(scx->bpf_priv);
-	return 0;
+	if (!bpf_core_field_exists(scx->bpf_priv_seq) ||
+	    !bpf_ksym_exists(scx_bpf_sched_id___new))
+		return 0;
+
+	seq = READ_ONCE(scx->bpf_priv_seq);
+	if (seq & 1)
+		return 0;
+	__scx_smp_rmb();
+	id = READ_ONCE(scx->bpf_priv_sched_id);
+	if (unlikely(id != (u32)own_id)) {
+		u64 cur;
+
+		if (!id)
+			return 0;
+		/*
+		 * Unset on first use, stale if this object is detached and
+		 * attached again
+		 */
+		cur = scx_bpf_sched_id___new();
+		if (cur != own_id)
+			own_id = cur;
+		if (id != (u32)cur)
+			return 0;
+	}
+	priv = READ_ONCE(scx->bpf_priv);
+	__scx_smp_rmb();
+	if (READ_ONCE(scx->bpf_priv_seq) != seq)
+		return 0;
+	return priv;
 }
 
 /*
  * v7.5: Add scx_bpf_sched_id(). Ids start at 1, increase monotonically and are
  * never reused. 0 means no scheduler, including on kernels without the kfunc.
  */
-u64 scx_bpf_sched_id___new(void) __ksym __weak;
-
 static inline u64 scx_bpf_sched_id(void)
 {
 	if (bpf_ksym_exists(scx_bpf_sched_id___new))
-- 
2.98.0

