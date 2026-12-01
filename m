Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104156;
	b=ve2CpH8G5EcIR6XYBAJFE0OkJ8X/GPDAd7wXxVVMkWZp9s/9pNCIqUoG/YrQzXvW78dg
	 xY/tZ5TeRbb3GKT9fIKIbufN3YlvQlsWf790wEwdmHy3S3RNpwlG6Sz9jjqnvKOUdE8SH
	 i8ba070INRfhxLRwhYBZMeeMXCRfVR9luoeJ1m4xgIZISVR875TOyk8VXKAvaAPKuFFl3
	 S2+dTGiP+MW24rrCiF10a9+U6F4cGgCUDTGaWaxz0Qk3/dbjl5AAiQu4JwPJZx5kpzuQD
	 UpWFQZoj0Wt1x0uEDxBPcDfvgwZW6USic4DGrWbbE9uAsmLEGUtLyn7gMZ2mqEO8B0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104156;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V0kbQ2kZAu/6fDotG5LARv5BcfExZmMxwuCDwXE8jDw=;
	b=lfTUGN1t3F8DCIhwXzwp6giyyQNo2LBo6AZkcr9cjPNBsnATzj1gOb6gh65LfX+dTUb4
	 +lBXtxE+f6aTjjIbiZ/KDBgy8wwSZU2GgKiCIANcqQmkbpo++8A3eL8o2al5wx7WHyuLc
	 yFIaqa9+/vOT9RbQMB3tpo25MetHa1/pUHTyWb+m4hm2T7W1SNA1bZuRIG86pJOn2NGp+
	 WK1Ibl2RVhQYr8NjKkXhfegdYvz6D4BDrmaE6jabGIFGXkGKxcgNSwE6uDq97WZJGX/qf
	 xfSChTAtY2TWBnhhqaSvfL3z8P7vwLLUk7B2KpQ+XSlqETKsws0lQe1gwqP2EY0cMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QeWrToly;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06292606A32F
	for <sched-ext@lists.linux.dev>; Tue,  1 Dec 2026 05:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06292606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QeWrToly
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=V0kbQ2kZAu/6fDotG5LARv5BcfExZmMxwuCDwXE8jDw=;
	t=1796104155; x=2111464155; b=QeWrTolyCOgXETA6HWlVCqmGYIQ0FSQpWjDJblMr5Te2T4A
	0cqPqsgHkePnvDrUARRavQjplLfLcf88ptVQtlStEmyv9/Njsm5TozdyNX0nQS/k2pb66IpQ+9U8L
	2cO+KmgFWjiT+xg0TUqzwqPL0r29bnWNZGlonupoP7ZgRY8AwbS4htPKl7OO9S8IK3IBvlKdypsdy
	RaKIoT1QhAE5ihcZr9vfLd6McINZ7Ax1f9iLRldoQLThQGYM1NjKTKMYi5aZSoDakCGRQ0fqMVrMR
	ozOJnFLVfaY1aoZ2zQlweALfS3YjSMecOPpjeRD1wLi1JxJfqFu/itZ6weYYM8zQ==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1xYGjo-00000000UgI-3g7Y;
	Tue, 01 Dec 2026 06:49:13 +0100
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
Subject: [PATCH 3/5] sched_ext: Add p->scx.bpf_data for O(1) task context lookup
Date: Tue,  1 Dec 2026 14:48:48 +0900
Message-ID: <20261201054850.780664-4-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201054850.780664-1-changwoo@igalia.com>
References: <20261201054850.780664-1-changwoo@igalia.com>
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
an arena allocation reached through it. Each lookup costs a
bpf_task_storage_get() call.

Add an opaque u64, p->scx.bpf_data, that the task's scheduler sets with
scx_bpf_task_set_data(), typically to an arena pointer to its context.
Any BPF program reads it with a plain load. The kernel never dereferences
it.

The value is valid while @p is enabled on the scheduler that set it.
scx_reset_task_fields() clears it after ops.disable(), which covers @p
leaving the ext class, moving to another sub-scheduler and exiting.
ops.enable() runs again whenever @p comes back.

scx_bpf_task_set_data() follows the rules of scx_bpf_task_set_dsq_vtime().
It accepts any caller and refuses a task that is not enabled on the calling
scheduler, except in ops.enable(), where @p is still SCX_TASK_READY. A
write can race @p leaving and outlive the clear, and synchronizing such
writes is left to the scheduler, as for dsq_vtime.

The value means something only to the scheduler that set it. With
sub-schedulers, a task a scheduler reaches as a waker or from a tracing
program may belong to another one. A scheduler can tag the value with
its scx_bpf_sched_id() to recognize its own.

Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 include/linux/sched/ext.h                | 12 ++++++
 kernel/sched/ext/ext.c                   | 54 ++++++++++++++++++++++--
 tools/sched_ext/include/scx/compat.bpf.h | 24 +++++++++++
 3 files changed, 86 insertions(+), 4 deletions(-)

diff --git a/include/linux/sched/ext.h b/include/linux/sched/ext.h
index f3564581c317..2c2ce144601d 100644
--- a/include/linux/sched/ext.h
+++ b/include/linux/sched/ext.h
@@ -277,6 +277,18 @@ struct sched_ext_entity {
 	 */
 	atomic64_t		slice_oob;
 
+	/*
+	 * Opaque value owned by the task's scheduler, typically an arena
+	 * pointer to its per-task context. The kernel never dereferences it.
+	 * Set with scx_bpf_task_set_data() while @p is enabled on the
+	 * scheduler, from ops.enable() on, and cleared when @p leaves the
+	 * scheduler's control, after ops.disable(). Any BPF program can read
+	 * it, so a tracing program can reach the context of the current task
+	 * with a single load. A write from outside @p's own ops can outlive
+	 * the clear, see scx_bpf_task_set_data().
+	 */
+	u64			bpf_data;
+
 	/*
 	 * Sub-sched cap rejected reenq context, valid only while
 	 * %SCX_TASK_REENQ_CAP is set. @reenq_reason_caps is the SCX_CAP_* bits
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index cdceeffbcc65..bca27ced9d8d 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4749,16 +4749,17 @@ void scx_enable_task(struct scx_sched *sch, struct task_struct *p)
  * @rq: @p's rq, locked
  * @p: task leaving its sched's control
  *
- * The vtime, the slice and what rides on it, the reenqueue count and the
- * watchdog wait belong to the sched while it controls @p. The control ends when
- * @p is taken off the sched or leaves the ext class while staying on the sched.
- * Reset them so that @p starts clean wherever it goes.
+ * The vtime, the slice and what rides on it, the reenqueue count, the BPF data
+ * and the watchdog wait belong to the sched while it controls @p. The control
+ * ends when @p is taken off the sched or leaves the ext class while staying on
+ * the sched. Reset them so that @p starts clean wherever it goes.
  */
 static void scx_reset_task_fields(struct rq *rq, struct task_struct *p)
 {
 	lockdep_assert_rq_held(rq);
 
 	p->scx.dsq_vtime = 0;
+	p->scx.bpf_data = 0;
 	scx_task_slice_ended(rq, p);
 	scx_set_task_slice(p, 0);
 	p->scx.reenq_cnt = 0;
@@ -10886,6 +10887,50 @@ __bpf_kfunc bool scx_bpf_task_set_lazy_resched(struct task_struct *p, bool lazy,
 	return true;
 }
 
+/**
+ * scx_bpf_task_set_data - Set the BPF data of a task
+ * @p: task of interest
+ * @data: opaque value to store in @p->scx.bpf_data
+ * @aux: implicit BPF argument to access bpf_prog_aux hidden from BPF progs
+ *
+ * Store @data in @p->scx.bpf_data, where any BPF program can read it with a
+ * plain load. The value is valid while @p is enabled on the calling scheduler.
+ * The kernel clears it when @p leaves the scheduler's control, after
+ * ops.disable(), and ops.enable() runs again when @p comes back.
+ *
+ * From @p's own ops, ops.enable() included, @p can't leave the scheduler
+ * concurrently. Elsewhere, e.g. from a timer or a tracing program, the write
+ * can race @p leaving and outlive the clear, as with
+ * scx_bpf_task_set_dsq_vtime(). Synchronizing such writes is the BPF
+ * scheduler's responsibility.
+ *
+ * Return %true if @data was stored, %false if @p is not on the calling
+ * scheduler or is neither enabled on it nor being enabled by ops.enable().
+ */
+__bpf_kfunc bool scx_bpf_task_set_data(struct task_struct *p, u64 data,
+				       const struct bpf_prog_aux *aux)
+{
+	struct scx_sched *sch;
+	u32 state;
+
+	guard(rcu)();
+	sch = scx_prog_sched(aux);
+	if (unlikely(!sch || !scx_task_on_sched(sch, p)))
+		return false;
+
+	/*
+	 * ops.enable() runs while @p is still %SCX_TASK_READY but already on the
+	 * ext class. A %SCX_TASK_READY @p on another class is not enabled.
+	 */
+	state = scx_get_task_state(p);
+	if (state != SCX_TASK_ENABLED &&
+	    (state != SCX_TASK_READY || p->sched_class != &ext_sched_class))
+		return false;
+
+	p->scx.bpf_data = data;
+	return true;
+}
+
 void scx_kick_cpu(struct scx_sched *sch, s32 cpu, u64 flags)
 {
 	struct scx_sched_pcpu *pcpu;
@@ -12258,6 +12303,7 @@ BTF_KFUNCS_START(scx_kfunc_ids_any)
 BTF_ID_FLAGS(func, scx_bpf_task_set_slice, KF_IMPLICIT_ARGS | KF_RCU);
 BTF_ID_FLAGS(func, scx_bpf_task_set_dsq_vtime, KF_IMPLICIT_ARGS | KF_RCU);
 BTF_ID_FLAGS(func, scx_bpf_task_set_lazy_resched, KF_IMPLICIT_ARGS | KF_RCU);
+BTF_ID_FLAGS(func, scx_bpf_task_set_data, KF_IMPLICIT_ARGS | KF_RCU);
 BTF_ID_FLAGS(func, scx_bpf_kick_cpu, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_kick_cid, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_dsq_nr_queued, KF_IMPLICIT_ARGS)
diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/include/scx/compat.bpf.h
index 41882c6497ac..a67f0e18a783 100644
--- a/tools/sched_ext/include/scx/compat.bpf.h
+++ b/tools/sched_ext/include/scx/compat.bpf.h
@@ -487,6 +487,30 @@ static inline void scx_bpf_task_set_lazy_resched(struct task_struct *p, bool laz
 		scx_bpf_task_set_lazy_resched___new(p, lazy);
 }
 
+/* v7.x: Add p->scx.bpf_data and scx_bpf_task_set_data(). */
+bool scx_bpf_task_set_data___new(struct task_struct *p, u64 data) __ksym __weak;
+
+static inline bool scx_bpf_task_set_data(struct task_struct *p, u64 data)
+{
+	if (bpf_ksym_exists(scx_bpf_task_set_data___new))
+		return scx_bpf_task_set_data___new(p, data);
+	return false;
+}
+
+struct sched_ext_entity___bpf_data {
+	u64 bpf_data;
+} __attribute__((preserve_access_index));
+
+/* p->scx.bpf_data, or 0 on kernels without it */
+static __always_inline u64 scx_bpf_task_data(struct task_struct *p)
+{
+	struct sched_ext_entity___bpf_data *scx = (void *)&p->scx;
+
+	if (bpf_core_field_exists(scx->bpf_data))
+		return READ_ONCE(scx->bpf_data);
+	return 0;
+}
+
 /*
  * v7.x: Add scx_bpf_sched_id() and scx_bpf_task_sched_id(). Ids start at 1,
  * increase monotonically and are never reused. 0 means no scheduler, including
-- 
2.56.1

