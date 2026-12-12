Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039880;
	b=Mouzi7nPu2xNfrHWpGwfB7kIiJRbAUknB3OcFu0mrgWDB6B+wqNItCeQsy00mkY7sULo
	 KoHN/QzzOHbPduD/vTGZ6HMbj4mf1kx8qgwSfHa/med8UIv1GIBioK4/ljpH/JJlD3sxm
	 NOky17nsoZUT24zgpIBgl8w0z3Xy9+pv9TpAs+sj+iBQk90BGLIyUodEGz1sLyyLeP65u
	 X4+L4C1UxEj4uNSKbIZWYBfx6V4JJtzkcAynqUuA3ShlOi9Jc9MMWVNh9PYaHEsZkEPrc
	 aLDy37NZTxDW8SHJEMKsjMTdaaDiavFVPMmDyA0a9t0ucIY91vLJb1VFT+dXClBqkdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039880;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tzid1SAk1ZpmlxRZRhuMF5/zgaSt1g20jZEfdT7vKrM=;
	b=LqHUhRyp2KqvF2cnU6V0za1NDT4xuKTUprhD9LIYGLR6Bs1f6LiGUZPC/+wzuQEDGvW/
	 uxulXxj3PhRNISQQpnYj80uJsg1At0YvI105enLN5cEgRgKhJtO+PPWk1tk9n2+shKJwS
	 rEGvaLkk+sih84fxH/E/lHfsj4LIlu/8eIrzItj6mCoq1xQjy3RaCE7MtyJ2jcVxuvUuw
	 fpw4m0qnk4e3Q3bfvfJ8JPz3qgELWeznGIkfOIdJL9ySFG/gDrX5O0cwKd9Wg4iFwBIcy
	 HbfyQfNQLWa8v66Ftfs+xhAqiXrGHtCO/yza8sOMIZ8FsQm17WLoMsO5y5GakMqlFRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=JFY0L7Hq;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569D7606A31A
	for <sched-ext@lists.linux.dev>; Sat, 12 Dec 2026 01:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=JFY0L7Hq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=tzid1SAk1ZpmlxRZRhuMF5/zgaSt1g20jZEfdT7vKrM=;
	t=1797039879; x=2112399879; b=JFY0L7HqUrPI4uxdubQJaqxOY0ABRoW0pquIsgfa1Gt/A3R
	8G9Z3TrWuXXUmxwVcf5k8lgXfwm1nAALifGXg1svBvildpnzDW0goZZmsakv+L/70vL2dgKxFZhTZ
	iWXS1T57hOzvToxh92YZUkOTB5TofVfuSGTpQgaBsv4Gxj7743eadvcSLs9C0oz1odc5pLFEZl5ON
	wFyURoacyH7fQmTfftBzAMY9ghd4Xm0UmIk0PE7a78lXOdmLjU6y+skPZb3D5ynSr3b/Kah31UcWh
	0wRaeC9vANf2Ab/19CzyTPldhMQwVndmFVpTAizQ42cCRScHnGTPTUWjSyoxqLtg==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xcCA7-000000056JK-1xCo;
	Sat, 12 Dec 2026 02:44:36 +0100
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
Subject: [PATCH v5 4/7] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
Date: Sat, 12 Dec 2026 10:44:03 +0900
Message-ID: <20261212014406.2730744-5-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212014406.2730744-1-changwoo@igalia.com>
References: <20261212014406.2730744-1-changwoo@igalia.com>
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

Add p->scx.bpf_priv, an opaque u64 that the task's scheduler sets with
scx_bpf_task_set_priv(), typically to an arena pointer to its context.
Any BPF program reads it with a plain load.

The value belongs to the scheduler that owns @p. Its ops.init_task() can
set it, but @p may still be on another scheduler then, so the value is
staged in p->scx.bpf_priv_oob and installed when p->scx.sched switches
to the scheduler. Only a call from the ops.init_task() program itself is
staged, as the ops run while it sleeps or is preempted see the same
current. The switch also clears the old scheduler's value, so it never
reaches the next one. The value isn't reset with the other task fields
when @p leaves the ext class, as the scheduler still owns @p then.

scx_bpf_task_set_priv() checks the ownership with @p pinned, so a write
can't race @p's move to another scheduler. From an op called for @p, the
op's lock pins it. With no lock held, the kfunc takes @p's pi_lock,
which is enough, as the owner changes only under both of @p's locks.
Anywhere else it triggers an error, and tracing programs, which may run
under any lock, can't call it. For lockless readers, the value, set or
installed, is published with a release store.

select_cpu_from_kfunc() now shares the rule. The only difference is that
ops.enqueue() can no longer pick a CPU for a task other than the one
being enqueued.

The kfunc exists only on 64-bit kernels, as BPF schedulers and BPF
arena need a 64-bit kernel.

With sub-schedulers, a task that a scheduler reaches as a waker, from a
tracing program or in ops.init_task() may belong to another one. A
reader holding the task's locks compares scx_task_sched_id() with its
scx_bpf_sched_id(). A lockless reader tags the value with its id
instead, since the value always comes from the task's owner.

Reviewed-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 include/linux/sched/ext.h                |  14 +++
 kernel/sched/ext/ext.c                   | 114 ++++++++++++++++++++++-
 kernel/sched/ext/idle.c                  |  28 +-----
 kernel/sched/ext/internal.h              |  28 +++++-
 kernel/sched/ext/sub.h                   |  16 +++-
 kernel/sched/sched.h                     |   1 -
 tools/sched_ext/include/scx/compat.bpf.h |  24 +++++
 7 files changed, 195 insertions(+), 30 deletions(-)

diff --git a/include/linux/sched/ext.h b/include/linux/sched/ext.h
index 0605313d268c..ff13d45cfb8d 100644
--- a/include/linux/sched/ext.h
+++ b/include/linux/sched/ext.h
@@ -235,6 +235,7 @@ struct sched_ext_entity {
 	s32			runnable_cpu;	/* cpu @p is runnable on, -1 if not */
 	u32			ops_qseq;	/* protected by rq lock */
 	struct task_struct	*kf_tasks[2];	/* see SCX_CALL_OP_TASK() */
+	struct task_struct	*kf_init_task;	/* see __scx_init_task() */
 
 	struct list_head	runnable_node;	/* rq->scx.runnable_list */
 	unsigned long		runnable_at;
@@ -275,6 +276,19 @@ struct sched_ext_entity {
 	 */
 	atomic64_t		slice_oob;
 
+	/*
+	 * Opaque value owned by the task's scheduler, typically an arena
+	 * pointer to its per-task context. The kernel never dereferences it.
+	 * Set only on 64-bit kernels, with scx_bpf_task_set_priv() by the
+	 * scheduler @p is on. From the scheduler's ops.init_task(), it's
+	 * staged in @bpf_priv_oob and installed when @p switches to the
+	 * scheduler. Cleared when @p leaves the scheduler. Any BPF program
+	 * can read it, so a tracing program can reach the context of the
+	 * current task with a single load.
+	 */
+	u64			bpf_priv;
+	u64			bpf_priv_oob;
+
 	/*
 	 * Sub-sched cap rejected reenq context, valid only while
 	 * %SCX_TASK_REENQ_CAP is set. @reenq_reason_caps is the SCX_CAP_* bits
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index dacdbe1900c8..e5c91ffeb94f 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4290,11 +4290,9 @@ static int select_task_rq_scx(struct task_struct *p, int prev_cpu, int wake_flag
 		WARN_ON_ONCE(*ddsp_taskp);
 		*ddsp_taskp = p;
 
-		this_rq()->scx.in_select_cpu = true;
 		cpu = SCX_CALL_OP_TASK_RET(sch, select_cpu, NULL, p,
 					   scx_cpu_arg(prev_cpu), wake_flags);
 		cpu = scx_cpu_ret(sch, cpu);
-		this_rq()->scx.in_select_cpu = false;
 		p->scx.selected_cpu = cpu;
 		*ddsp_taskp = NULL;
 		if (scx_cpu_valid(sch, cpu, "from ops.select_cpu()"))
@@ -4645,8 +4643,11 @@ int __scx_init_task(struct scx_sched *sch, struct task_struct *p,
 			.fork = fork,
 		};
 
+		current->scx.kf_init_task = p;
 		ret = SCX_CALL_OP_RET(sch, init_task, NULL, p, &args);
+		current->scx.kf_init_task = NULL;
 		if (unlikely(ret)) {
+			p->scx.bpf_priv_oob = 0;
 			ret = scx_ops_sanitize_err(sch, "init_task", ret);
 			return ret;
 		}
@@ -4846,6 +4847,9 @@ void scx_sub_init_cancel_task(struct scx_sched *sch, struct task_struct *p)
 	lockdep_assert_held(&p->pi_lock);
 	lockdep_assert_rq_held(task_rq(p));
 
+	/* @p won't switch to @sch, drop what its ops.init_task() staged */
+	p->scx.bpf_priv_oob = 0;
+
 	/* @p was never associated with @sch, dispatch on the explicit @sch */
 	if (SCX_HAS_OP(sch, exit_task))
 		__SCX_CALL_OP_TASK(sch, ops, exit_task, task_rq(p), p, &args);
@@ -10911,6 +10915,95 @@ __bpf_kfunc bool scx_bpf_task_set_lazy_resched(struct task_struct *p, bool lazy,
 	return true;
 }
 
+/* BPF schedulers and BPF arena need a 64-bit kernel */
+#ifdef CONFIG_64BIT
+/* Whether the program of @aux implements ops.init_task() */
+static bool scx_prog_is_init_task(const struct bpf_prog_aux *aux)
+{
+	/* The cid form shares the offset, see scx_init() */
+	static_assert(offsetof(struct sched_ext_ops, init_task) ==
+		      offsetof(struct sched_ext_ops_cid, init_task));
+
+	return aux->st_ops &&
+	       aux->attach_st_ops_member_off ==
+	       offsetof(struct sched_ext_ops, init_task);
+}
+
+/**
+ * scx_bpf_task_set_priv - Set the BPF scheduler's private value of a task
+ * @p: task of interest
+ * @priv: opaque value to store in @p->scx.bpf_priv
+ * @aux: implicit BPF argument to access bpf_prog_aux hidden from BPF progs
+ *
+ * Store @priv in @p->scx.bpf_priv, where any BPF program can read it with a
+ * plain load. The calling scheduler can set it while @p is on it. From its
+ * ops.init_task() for @p, @priv is staged and installed when @p switches to the
+ * scheduler. The kernel clears it when @p leaves the scheduler.
+ *
+ * @p may be on another scheduler, e.g. as a waker, in a tracing program or
+ * in ops.init_task(), and the value is then that scheduler's. So check the
+ * owner before using it. With @p's rq lock or pi_lock held, compare
+ * scx_task_sched_id() of @p, in compat.bpf.h, with scx_bpf_sched_id().
+ * Without them, @p may move in between, so tag the value with
+ * scx_bpf_sched_id() and check the tag.
+ *
+ * Can be called from ops.init_task() or another op called for @p, or with no
+ * rq lock held, e.g. from an unlocked op, a BPF timer or a syscall program, in
+ * which case @p's pi_lock is taken. Triggers an error from any other op, such
+ * as one called for another task. Tracing programs and ops.sub_caps_updated()
+ * can't call it.
+ *
+ * Only on 64-bit kernels, which BPF schedulers and BPF arena need.
+ *
+ * Return %true if @priv was stored or staged, %false otherwise.
+ */
+__bpf_kfunc bool scx_bpf_task_set_priv(struct task_struct *p, u64 priv,
+				       const struct bpf_prog_aux *aux)
+{
+	struct scx_sched *sch;
+	unsigned long irq_flags;
+	bool pi_locked, ret = false;
+
+	guard(rcu)();
+	sch = scx_prog_sched(aux);
+	if (unlikely(!sch || !scx_kf_allowed_ctx(sch)))
+		return false;
+
+	/*
+	 * From @sch's ops.init_task() for @p, installed when @p switches to @sch.
+	 * ops.init_task() may sleep or be preempted, and the ops run in between
+	 * see the same current, so check the calling op itself. A timer callback
+	 * of the program runs in softirq with the same aux, so also require task
+	 * context.
+	 */
+	if (current->scx.kf_init_task == p && in_task() &&
+	    scx_prog_is_init_task(aux)) {
+		p->scx.bpf_priv_oob = priv;
+		return true;
+	}
+
+	if (!scx_kf_pin_task(p, &irq_flags, &pi_locked)) {
+		scx_error(sch, "%s() called cross-task on %s[%d]",
+			  __func__, p->comm, p->pid);
+		return false;
+	}
+
+	/*
+	 * p->scx.sched itself means @sch owns @p, as it's set only after
+	 * ops.init_task() and switched when @p leaves @sch.
+	 */
+	if (rcu_access_pointer(p->scx.sched) == sch) {
+		/* Lockless readers may dereference @priv */
+		smp_store_release(&p->scx.bpf_priv, priv);
+		ret = true;
+	}
+
+	if (pi_locked)
+		raw_spin_unlock_irqrestore(&p->pi_lock, irq_flags);
+	return ret;
+}
+#endif
+
 void scx_kick_cpu(struct scx_sched *sch, s32 cpu, u64 flags)
 {
 	struct scx_sched_pcpu *pcpu;
@@ -12266,6 +12359,10 @@ BTF_KFUNCS_START(scx_kfunc_ids_any)
 BTF_ID_FLAGS(func, scx_bpf_task_set_slice, KF_IMPLICIT_ARGS | KF_RCU);
 BTF_ID_FLAGS(func, scx_bpf_task_set_dsq_vtime, KF_IMPLICIT_ARGS | KF_RCU);
 BTF_ID_FLAGS(func, scx_bpf_task_set_lazy_resched, KF_IMPLICIT_ARGS | KF_RCU);
+/* BPF schedulers and BPF arena need a 64-bit kernel */
+#ifdef CONFIG_64BIT
+BTF_ID_FLAGS(func, scx_bpf_task_set_priv, KF_IMPLICIT_ARGS | KF_RCU);
+#endif
 BTF_ID_FLAGS(func, scx_bpf_kick_cpu, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_kick_cid, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_dsq_nr_queued, KF_IMPLICIT_ARGS)
@@ -12329,6 +12426,10 @@ static const struct btf_kfunc_id_set scx_kfunc_set_any = {
  * when scx_locked_rq() returns NULL. Taking it while the context already holds
  * an rq lock, the same one or another cpu's, can deadlock.
  *
+ * scx_bpf_task_set_priv() takes the task's pi_lock outside an op called for
+ * the task. A tracing program can run with that lock already held, e.g. inside
+ * try_to_wake_up(), or with an rq lock held, which nests inside pi_lock.
+ *
  * scx_bpf_destroy_dsq() takes a user DSQ lock. So do
  * bpf_iter_scx_dsq_next() and bpf_iter_scx_dsq_destroy(), the latter only
  * after a successful next() has linked the cursor. A tracing program can
@@ -12346,6 +12447,9 @@ static const struct btf_kfunc_id_set scx_kfunc_set_any = {
 BTF_KFUNCS_START(scx_kfunc_ids_no_tracing)
 BTF_ID_FLAGS(func, scx_bpf_cpuperf_set, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_cidperf_set, KF_IMPLICIT_ARGS)
+#ifdef CONFIG_64BIT
+BTF_ID_FLAGS(func, scx_bpf_task_set_priv, KF_IMPLICIT_ARGS | KF_RCU)
+#endif
 BTF_ID_FLAGS(func, scx_bpf_sub_grant, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_sub_revoke, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_destroy_dsq, KF_IMPLICIT_ARGS)
@@ -12367,6 +12471,9 @@ BTF_KFUNCS_END(scx_kfunc_ids_no_tracing)
  *   (scx_bpf_cpuperf_set() is already rejected because ops.sub_caps_updated()
  *   only attaches on cid-form schedulers, where scx_kfunc_ids_cpu_only forbids
  *   it.)
+ * - scx_bpf_task_set_priv() consults scx_locked_rq() and the parent's op
+ *   tasks, triggering an error or taking @p's pi_lock depending on what the
+ *   parent holds.
  * - scx_bpf_locked_rq() aborts when unlocked and exposes the parent's rq when
  *   locked.
  * - scx_bpf_dsq_nr_queued(), scx_bpf_dsq_reenq(),
@@ -12386,6 +12493,9 @@ BTF_ID_FLAGS(func, scx_bpf_reenqueue_local___v2, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, bpf_iter_scx_dsq_destroy, KF_ITER_DESTROY)
 BTF_ID_FLAGS(func, scx_bpf_dump_bstr, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_cidperf_set, KF_IMPLICIT_ARGS)
+#ifdef CONFIG_64BIT
+BTF_ID_FLAGS(func, scx_bpf_task_set_priv, KF_IMPLICIT_ARGS | KF_RCU)
+#endif
 BTF_ID_FLAGS(func, scx_bpf_locked_rq, KF_IMPLICIT_ARGS | KF_RET_NULL)
 BTF_KFUNCS_END(scx_kfunc_ids_no_sub_caps)
 
diff --git a/kernel/sched/ext/idle.c b/kernel/sched/ext/idle.c
index 1e7b26869e8d..ca7fad0b611e 100644
--- a/kernel/sched/ext/idle.c
+++ b/kernel/sched/ext/idle.c
@@ -1007,31 +1007,9 @@ static s32 select_cpu_from_kfunc(struct scx_sched *sch, struct task_struct *p,
 	if (!check_builtin_idle_enabled(sch))
 		return -EBUSY;
 
-	/*
-	 * Accessing p->cpus_ptr / p->nr_cpus_allowed needs either @p's rq
-	 * lock or @p's pi_lock. Three cases:
-	 *
-	 *  - inside ops.select_cpu(): try_to_wake_up() holds the wake-up
-	 *    task's pi_lock; the wake-up task is recorded in kf_tasks[0]
-	 *    by SCX_CALL_OP_TASK_RET().
-	 *  - other rq-locked SCX op: scx_locked_rq() points at the held rq.
-	 *  - truly unlocked (UNLOCKED ops, SYSCALL, non-SCX struct_ops):
-	 *    nothing held, take pi_lock ourselves.
-	 *
-	 * In the first two cases, BPF schedulers may pass an arbitrary task
-	 * that the held lock doesn't cover. Refuse those.
-	 */
-	if (this_rq()->scx.in_select_cpu) {
-		if (!scx_kf_arg_task_ok(sch, p))
-			return -EINVAL;
-		lockdep_assert_held(&p->pi_lock);
-	} else if (scx_locked_rq()) {
-		if (task_rq(p) != scx_locked_rq())
-			goto cross_task;
-	} else {
-		raw_spin_lock_irqsave(&p->pi_lock, irq_flags);
-		we_locked = true;
-	}
+	/* p->cpus_ptr and p->nr_cpus_allowed need @p's rq lock or pi_lock */
+	if (!scx_kf_pin_task(p, &irq_flags, &we_locked))
+		goto cross_task;
 
 	/*
 	 * This may also be called from ops.enqueue(), so we need to handle
diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index a265c1d30b1b..40a94d210edf 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -2563,7 +2563,7 @@ do {										\
  *
  * Every SCX_CALL_OP_TASK*() call site invokes its op with @p's rq lock held -
  * either via the @locked_rq argument here, or (for ops.select_cpu()) via @p's
- * pi_lock held by try_to_wake_up() with rq tracking via scx_rq.in_select_cpu.
+ * pi_lock held by try_to_wake_up().
  * So if kf_tasks[] is set, @p's scheduler-protected fields are stable.
  *
  * kf_tasks[] can not stack, so task-based SCX ops must not nest. The
@@ -2632,6 +2632,32 @@ static __always_inline bool scx_kf_arg_task_ok(struct scx_sched *sch,
 	return true;
 }
 
+/*
+ * Pin @p's owner and cpumask for a kfunc. From an op called for @p, the lock
+ * the op holds covers @p. With no lock held, take @p's pi_lock and set
+ * *@pi_locked. Return %false anywhere else, where the held lock may not cover
+ * @p and taking @p's lock could deadlock.
+ */
+static inline bool scx_kf_pin_task(struct task_struct *p,
+				   unsigned long *irq_flags, bool *pi_locked)
+{
+	*pi_locked = false;
+
+	if (p == current->scx.kf_tasks[0] || p == current->scx.kf_tasks[1]) {
+		lockdep_assert(lockdep_is_held(&p->pi_lock) ||
+			       lockdep_is_held(__rq_lockp(task_rq(p))));
+		return true;
+	}
+
+	if (!scx_locked_rq() && !current->scx.kf_tasks[0]) {
+		raw_spin_lock_irqsave(&p->pi_lock, *irq_flags);
+		*pi_locked = true;
+		return true;
+	}
+
+	return false;
+}
+
 static inline bool scx_bypassing(struct scx_sched *sch, s32 cpu)
 {
 	return unlikely(per_cpu_ptr(sch->pcpu, cpu)->flags &
diff --git a/kernel/sched/ext/sub.h b/kernel/sched/ext/sub.h
index db95df9226a6..c209b367fbd9 100644
--- a/kernel/sched/ext/sub.h
+++ b/kernel/sched/ext/sub.h
@@ -12,9 +12,23 @@
 
 #include "internal.h"
 
-/* Also without sub-scheds, as BPF's scx_task_sched_id() reads it */
+/*
+ * Also without sub-scheds, as BPF's scx_task_sched_id() reads it. @p's value
+ * for its old sched never reaches @sch, which gets what its ops.init_task()
+ * staged.
+ */
 static inline void scx_set_task_sched(struct task_struct *p, struct scx_sched *sch)
 {
+#ifdef CONFIG_64BIT	/* only set by scx_bpf_task_set_priv(), see there */
+	if (sch) {
+		/* Lockless readers may dereference the staged value */
+		smp_store_release(&p->scx.bpf_priv, p->scx.bpf_priv_oob);
+		p->scx.bpf_priv_oob = 0;
+	} else {
+		/* A re-home switches to NULL first, keep the staged value */
+		WRITE_ONCE(p->scx.bpf_priv, 0);
+	}
+#endif
 	rcu_assign_pointer(p->scx.sched, sch);
 }
 
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 017ebb5308df..034cdaa3371f 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -835,7 +835,6 @@ struct scx_rq {
 	struct scx_sched	*remote_activate_sch;
 	u32			nr_running;
 	u32			cpuperf_target;		/* [0, SCHED_CAPACITY_SCALE] */
-	bool			in_select_cpu;
 	bool			cpu_released;
 	u32			flags;
 	u32			nr_immed;		/* ENQ_IMMED tasks on local_dsq */
diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/include/scx/compat.bpf.h
index 0ed9727abc27..322f1e59709c 100644
--- a/tools/sched_ext/include/scx/compat.bpf.h
+++ b/tools/sched_ext/include/scx/compat.bpf.h
@@ -487,6 +487,30 @@ static inline void scx_bpf_task_set_lazy_resched(struct task_struct *p, bool laz
 		scx_bpf_task_set_lazy_resched___new(p, lazy);
 }
 
+/* v7.5: Add p->scx.bpf_priv and scx_bpf_task_set_priv(). */
+bool scx_bpf_task_set_priv___new(struct task_struct *p, u64 priv) __ksym __weak;
+
+static inline bool scx_bpf_task_set_priv(struct task_struct *p, u64 priv)
+{
+	if (bpf_ksym_exists(scx_bpf_task_set_priv___new))
+		return scx_bpf_task_set_priv___new(p, priv);
+	return false;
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

