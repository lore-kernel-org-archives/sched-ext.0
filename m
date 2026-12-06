Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535463;
	b=ZX0+wZ47oXLeGbwptROJ3YkosbNn1c3oAtl8Y5qe/ikJpNqLcFjEh8kF1L//Tzji3dZW
	 59KjdmTpRjVO6F2Tze7N0Mo5vXIG5IypJaaOmvn1Yh5EsyRgGqmsrydMNrPkR6ALVbJ3Q
	 057R/M2oYSQrljd1tsk51kwyW1jlAzs+KRRovcwY+JjfT8u6zReRfSvJoRWC6YWuGRwTA
	 Vn+qitFQK0D2XzEUssZN4xTIPuou7mQCe6gx/XjPXqdL1jX4TQWcFOM//XPJT628qV2zW
	 KLVi2CzkW+Tz40CRM7DQSf0R2rUubihZ0O4ZT42KY6Vh1IiHar85QqcWLD7sME8AgOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535463;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f8hoAK7n83ixMaXqFQC+E9hQpyme7YxC9UktBJQVsrw=;
	b=fa0lK6IXYZYJBe3VjsmzZyw+RoqCvuLo3p7e17xzklvJOG1Ke5FD61zDHFLqTtsg5OsE
	 jE030AiyFhuRTTtpWUu8OT3BoWTaj2NcLZbXP6CRGVhOFJr+yC0o0kl9qLeSjmZQzC+FW
	 +ta74B6Bc6FyK1Yf+/Vkn5aRL0IHai4JE7UYr/rw3F353Y3isxDN0VFkSdL4HUY39dI19
	 CMPcIoINMW3SqS6xxCeDYA+XdWBlEFtqjukCX35eLWsCm8xpxaN5XNwr8KT0OAlxrurI+
	 7USH5nep9r6R5YcqmMtDAC4WY3rDDWGtKf6VozJwZWIsr5z1m9lgAEa+BK+NwU3/D8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=CYyDCFCE;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75148606A339
	for <sched-ext@lists.linux.dev>; Sun,  6 Dec 2026 05:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75148606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=CYyDCFCE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=f8hoAK7n83ixMaXqFQC+E9hQpyme7YxC9UktBJQVsrw=;
	t=1796535463; x=2111895463; b=CYyDCFCEkmL2xQevSzTO/B8phrycEpUkIPOFdNLXGOugYjd
	nWA4Bx3m0UI6UzPqp7PsdpSHLykto/WCkVfmJFutdtKr5WnvfoLAWHF2wdS6DZw5ZvWqXgVP0RoLm
	VfiMcqIcdCeau2v6aPyc/7EKOmzr61oJ36GTLiWVT4/YdaLJcTjidK/TBog2fmjb0OGAHELxcPzKX
	ameAfOgznwXO+8GmptzIIed+1cEN2IDBoPfNB90bRnq5I4Umj7BmRKwKf2MzFjvV5rErqIPArH6nb
	IOlBSuJG2gNEbOpoRNKY8cstTqZ3vdMsprQCSz4bGfmxhaMkDoC0qYrhbtXsW4Xw==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xa4wO-00000002dMy-0mDr;
	Sun, 06 Dec 2026 06:37:40 +0100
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
Subject: [PATCH v3 1/6] sched_ext: Add scx_bpf_sched_id() and scx_task_sched_id()
Date: Sun,  6 Dec 2026 14:37:23 +0900
Message-ID: <20261206053728.2026272-2-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206053728.2026272-1-changwoo@igalia.com>
References: <20261206053728.2026272-1-changwoo@igalia.com>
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

A BPF scheduler can't tell which scheduler instance it is or which one
owns a task. With sub-schedulers, a task it reaches as a waker, from a
tracing program or by iteration may belong to another scheduler, and a
value that scheduler stored in the task means nothing to it.

Every scx_sched already has an id that starts at 1, increases
monotonically and is never reused. Add the scx_bpf_sched_id() kfunc,
the calling scheduler's id, 0 for none. Only the kernel knows which
scheduler a program belongs to, so it has to be a kfunc.

Add scx_task_sched_id() to compat.bpf.h, the id of the scheduler that
owns a task, 0 for none. It reads p->scx.sched with CO-RE, but only in
INIT, READY or ENABLED, as a scheduler owns a task only after
ops.init_task(). Without CONFIG_EXT_SUB_SCHED, the kernel doesn't set
p->scx.sched, so the helper returns scx_bpf_sched_id(), the root's id.

scx_set_task_state() now publishes the state bits in one store, as the
helper reads them without a lock.

Suggested-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 kernel/sched/ext/ext.c                   | 22 ++++++++-
 tools/sched_ext/include/scx/compat.bpf.h | 61 ++++++++++++++++++++++++
 2 files changed, 81 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 6e1ce8681352..343d82f328ef 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -784,8 +784,9 @@ void scx_set_task_state(struct task_struct *p, u32 state)
 	WARN_ONCE(warn, "sched_ext: Invalid task state transition 0x%x -> 0x%x for %s[%d]",
 		  prev_state, state, p->comm, p->pid);
 
-	p->scx.flags &= ~SCX_TASK_STATE_MASK;
-	p->scx.flags |= state;
+	/* One store, as BPF's scx_task_sched_id() reads it locklessly */
+	WRITE_ONCE(p->scx.flags,
+		   (p->scx.flags & ~SCX_TASK_STATE_MASK) | state);
 }
 
 /**
@@ -11958,6 +11959,22 @@ __bpf_kfunc s32 scx_bpf_task_cpu(const struct task_struct *p)
 	return task_cpu(p);
 }
 
+/**
+ * scx_bpf_sched_id - Id of the calling scheduler
+ * @aux: implicit BPF argument to access bpf_prog_aux hidden from BPF progs
+ *
+ * Return the calling scheduler's instance id, 0 if there is none. Ids start at
+ * 1, increase monotonically and are never reused.
+ */
+__bpf_kfunc u64 scx_bpf_sched_id(const struct bpf_prog_aux *aux)
+{
+	struct scx_sched *sch;
+
+	guard(rcu)();
+	sch = scx_prog_sched(aux);
+	return sch ? sch->id : 0;
+}
+
 /**
  * scx_bpf_task_cid - cid a task is currently associated with
  * @p: task of interest
@@ -12280,6 +12297,7 @@ BTF_ID_FLAGS(func, scx_bpf_get_online_cpumask, KF_ACQUIRE)
 BTF_ID_FLAGS(func, scx_bpf_put_cpumask, KF_RELEASE)
 BTF_ID_FLAGS(func, scx_bpf_task_running, KF_RCU)
 BTF_ID_FLAGS(func, scx_bpf_task_cpu, KF_RCU)
+BTF_ID_FLAGS(func, scx_bpf_sched_id, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_task_cid, KF_RCU)
 BTF_ID_FLAGS(func, scx_bpf_locked_rq, KF_IMPLICIT_ARGS | KF_RET_NULL)
 BTF_ID_FLAGS(func, scx_bpf_cpu_curr, KF_IMPLICIT_ARGS | KF_RET_NULL | KF_RCU_PROTECTED)
diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/include/scx/compat.bpf.h
index 3520a749f8ce..4d2298bd7ac5 100644
--- a/tools/sched_ext/include/scx/compat.bpf.h
+++ b/tools/sched_ext/include/scx/compat.bpf.h
@@ -487,6 +487,67 @@ static inline void scx_bpf_task_set_lazy_resched(struct task_struct *p, bool laz
 		scx_bpf_task_set_lazy_resched___new(p, lazy);
 }
 
+/*
+ * v7.5: Add scx_bpf_sched_id(). Ids start at 1, increase monotonically and are
+ * never reused. 0 means no scheduler, including on kernels without the kfunc.
+ */
+u64 scx_bpf_sched_id___new(void) __ksym __weak;
+
+static inline u64 scx_bpf_sched_id(void)
+{
+	if (bpf_ksym_exists(scx_bpf_sched_id___new))
+		return scx_bpf_sched_id___new();
+	return 0;
+}
+
+struct scx_sched___task_id {
+	u64 id;
+	struct cgroup *cgrp;
+} __attribute__((preserve_access_index));
+
+struct sched_ext_entity___task_id {
+	struct scx_sched___task_id *sched;
+	u32 flags;
+} __attribute__((preserve_access_index));
+
+/*
+ * Id of the scheduler @p is on, see scx_bpf_sched_id(), 0 if @p is not on any.
+ * Unless @p's rq lock or pi_lock is held, @p may move to another scheduler
+ * right after.
+ */
+static __always_inline u64 scx_task_sched_id(const struct task_struct *p)
+{
+	struct sched_ext_entity___task_id *scx = (void *)&p->scx;
+	struct scx_sched___task_id *sch;
+	u32 state;
+	u64 id;
+
+	if (!bpf_ksym_exists(scx_bpf_sched_id___new))
+		return 0;
+
+	/* A sched owns @p only after ops.init_task() */
+	state = READ_ONCE(scx->flags) &
+		bpf_core_enum_value(enum scx_ent_flags, SCX_TASK_STATE_MASK);
+	if (state == bpf_core_enum_value(enum scx_ent_flags, SCX_TASK_NONE) ||
+	    state == bpf_core_enum_value(enum scx_ent_flags, SCX_TASK_INIT_BEGIN) ||
+	    state == bpf_core_enum_value(enum scx_ent_flags, SCX_TASK_DEAD))
+		return 0;
+
+	/*
+	 * Without CONFIG_EXT_SUB_SCHED, which @cgrp comes with, the kernel
+	 * doesn't set p->scx.sched, and the root is the only scheduler.
+	 */
+	if (!bpf_core_field_exists(struct scx_sched___task_id, cgrp))
+		return scx_bpf_sched_id();
+
+	/* Sleepable programs aren't in an RCU read section */
+	bpf_rcu_read_lock();
+	sch = scx->sched;
+	id = sch ? sch->id : 0;
+	bpf_rcu_read_unlock();
+	return id;
+}
+
 /*
  * v7.1: New scx_bpf_dsq_reenq() that allows re-enqueues on more DSQs. This
  * will eventually deprecate scx_bpf_reenqueue_local().
-- 
2.56.1

