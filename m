Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831106;
	b=TOa6f++Mkj+K+SxpiIAUnLA+lJuKfVWm6ZDyPy8fPZGcQSdKV64hPg/tRB8bQDUvdIQG
	 3O7PnW+XFo70TlUfDBmkdPgDWm8kHbHepDF3gmGvwc87udZBdDFvsXtrwLGUNLTIYgvEx
	 2ooC9XZfIwRMNbViKBTRaTpYqkogHmWD9cvCyLGoSS8+jTdUmE7rL9/mtFy92dvXJeOaO
	 mw4y4yKLOqeaTQQltIF4y2UXDfWZOgJqWYMYMGM1QDkigLdMZKFZjDOUyRbt4eoJwT8ws
	 MiaHsfbUcdy7dgWqsZN7BpKZLXIQ4BGVVuk3QCr0ZswbUINszQFPMfN14AO9+zYQDNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831106;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ny2YkYeN16delwNZW4ZG/sSt0Tn8a5qTCiXBA6xcJpU=;
	b=elk1WMSoGhMj2v3maQLATkTq+i2e/uzKlsWNRuT8Z39w5JkXrwMs0g7yOl91VmYS82EG
	 ON3vv3A9PXaF2962hhS60m6yfkNBGZKNJT+X57Cl1j0pdLuD/DD6jtM38/8e49FcHve/u
	 pghoadfrvheNytF75d/CoxK5liP1C3/J7lxYWC7yZCkvRQCqZjWgvzEefnkQT4Po9D+sV
	 KD88sdkctQgypYmJmG3WT/BHrSxIQ74MeFK5/K2oxhOhEpOZ651ypHqZLIDH5n+bupmtF
	 hX6tfDvkrI3aBHho5C2ncRW8y8Mbx1P4EFkvpsZV7ktFa/ZrYEublwBQ+eakOrSxcNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=IoXs5TzN;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A257606A31D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 15:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A257606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=IoXs5TzN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=Ny2YkYeN16delwNZW4ZG/sSt0Tn8a5qTCiXBA6xcJpU=;
	t=1796831105; x=2112191105; b=IoXs5TzNh56phnEoRl0wcrj86dVfliVgcVTY7Pw+YZnLVtw
	3cROJjQ3vjJLyykskGp6FkHYGfUOBe14bNabbPX9j9BrMU0VaZQQ9rEe28EHSO0FnGKseoNElPVqx
	HsaZsz4VhJnttHhugIs4rWRsTMOfGfHoD8kVXzgxnqIjazCDCqpsmTojYBx3hAkb9tqAWF94EGKvM
	DZk1uaUMBz+4TH/o0RvXqfQbi8BNauAlou0q1onDItcriJ1XnSKYVFYWRAH4mxGDARsqMSRfv/Wd5
	eQ38Z/IO5/9+ap0uUq4Nb9q/PljoongpfABaHRAouHxmX0XBtOEUAnVp9aWCpjEQ==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJqo-00000003zO0-26AW;
	Wed, 09 Dec 2026 16:45:03 +0100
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
Subject: [PATCH v4 1/7] sched_ext: Add scx_bpf_sched_id() and scx_task_sched_id()
Date: Thu, 10 Dec 2026 00:44:44 +0900
Message-ID: <20261209154450.1281432-2-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209154450.1281432-1-changwoo@igalia.com>
References: <20261209154450.1281432-1-changwoo@igalia.com>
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
owns a task, 0 for none. It reads p->scx.sched with CO-RE, a single
load under RCU. The kernel sets the pointer after ops.init_task() and
clears it when the task leaves the scheduler.

p->scx.sched was maintained only with CONFIG_EXT_SUB_SCHED. Maintain it
always, so that the helper reads the owner the same way without
sub-schedulers.

Suggested-by: Andrea Righi <arighi@nvidia.com>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 include/linux/sched/ext.h                |  2 --
 kernel/sched/ext/ext.c                   | 17 +++++++++
 kernel/sched/ext/sub.c                   |  5 ---
 kernel/sched/ext/sub.h                   |  8 +++--
 tools/sched_ext/include/scx/compat.bpf.h | 44 ++++++++++++++++++++++++
 5 files changed, 67 insertions(+), 9 deletions(-)

diff --git a/include/linux/sched/ext.h b/include/linux/sched/ext.h
index f3564581c317..0605313d268c 100644
--- a/include/linux/sched/ext.h
+++ b/include/linux/sched/ext.h
@@ -201,13 +201,11 @@ struct scx_sched;
  * for a task to be scheduled by SCX.
  */
 struct sched_ext_entity {
-#ifdef CONFIG_CGROUPS
 	/*
 	 * Associated scx_sched. Updated either during fork or while holding
 	 * both p->pi_lock and rq lock.
 	 */
 	struct scx_sched __rcu	*sched;
-#endif
 	struct scx_dispatch_q	*dsq;
 	atomic_long_t		ops_state;
 	u64			ddsp_dsq_id;
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 6e1ce8681352..dacdbe1900c8 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -11958,6 +11958,22 @@ __bpf_kfunc s32 scx_bpf_task_cpu(const struct task_struct *p)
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
@@ -12280,6 +12296,7 @@ BTF_ID_FLAGS(func, scx_bpf_get_online_cpumask, KF_ACQUIRE)
 BTF_ID_FLAGS(func, scx_bpf_put_cpumask, KF_RELEASE)
 BTF_ID_FLAGS(func, scx_bpf_task_running, KF_RCU)
 BTF_ID_FLAGS(func, scx_bpf_task_cpu, KF_RCU)
+BTF_ID_FLAGS(func, scx_bpf_sched_id, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_task_cid, KF_RCU)
 BTF_ID_FLAGS(func, scx_bpf_locked_rq, KF_IMPLICIT_ARGS | KF_RET_NULL)
 BTF_ID_FLAGS(func, scx_bpf_cpu_curr, KF_IMPLICIT_ARGS | KF_RET_NULL | KF_RCU_PROTECTED)
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 8850894ce9b2..47a75ef4f653 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -287,11 +287,6 @@ static struct scx_sched *scx_find_sub_sched(u64 cgroup_id)
 				 scx_sched_hash_params);
 }
 
-void scx_set_task_sched(struct task_struct *p, struct scx_sched *sch)
-{
-	rcu_assign_pointer(p->scx.sched, sch);
-}
-
 struct cgroup *sch_cgroup(struct scx_sched *sch)
 {
 	return sch->cgrp;
diff --git a/kernel/sched/ext/sub.h b/kernel/sched/ext/sub.h
index 9d8e0624c54c..db95df9226a6 100644
--- a/kernel/sched/ext/sub.h
+++ b/kernel/sched/ext/sub.h
@@ -12,6 +12,12 @@
 
 #include "internal.h"
 
+/* Also without sub-scheds, as BPF's scx_task_sched_id() reads it */
+static inline void scx_set_task_sched(struct task_struct *p, struct scx_sched *sch)
+{
+	rcu_assign_pointer(p->scx.sched, sch);
+}
+
 #ifdef CONFIG_EXT_SUB_SCHED
 
 extern s32 scx_rescue_bw_1024;
@@ -21,7 +27,6 @@ struct scx_sched *scx_next_descendant_pre(struct scx_sched *pos, struct scx_sche
 void scx_cid_sched_update(struct rq *rq, struct scx_sched *sch);
 void scx_ops_cid_sched_updated_enable(struct scx_sched *sch);
 void scx_ops_cid_sched_updated_disable(struct scx_sched *sch);
-void scx_set_task_sched(struct task_struct *p, struct scx_sched *sch);
 struct cgroup *sch_cgroup(struct scx_sched *sch);
 void set_cgroup_sched(struct cgroup *cgrp, struct scx_sched *sch);
 void scx_pstack_recursion_on_dispatch(struct bpf_prog *prog);
@@ -111,7 +116,6 @@ static inline struct scx_sched *scx_skip_subtree_pre(struct scx_sched *pos, stru
 static inline void scx_cid_sched_update(struct rq *rq, struct scx_sched *sch) {}
 static inline void scx_ops_cid_sched_updated_enable(struct scx_sched *sch) {}
 static inline void scx_ops_cid_sched_updated_disable(struct scx_sched *sch) {}
-static inline void scx_set_task_sched(struct task_struct *p, struct scx_sched *sch) {}
 static inline struct cgroup *sch_cgroup(struct scx_sched *sch) { return NULL; }
 static inline const char *sch_cgrp_path(struct scx_sched *sch) { return "/"; }
 static inline void set_cgroup_sched(struct cgroup *cgrp, struct scx_sched *sch) {}
diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/include/scx/compat.bpf.h
index 3520a749f8ce..0ed9727abc27 100644
--- a/tools/sched_ext/include/scx/compat.bpf.h
+++ b/tools/sched_ext/include/scx/compat.bpf.h
@@ -487,6 +487,50 @@ static inline void scx_bpf_task_set_lazy_resched(struct task_struct *p, bool laz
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
+} __attribute__((preserve_access_index));
+
+struct sched_ext_entity___task_id {
+	struct scx_sched___task_id *sched;
+} __attribute__((preserve_access_index));
+
+/*
+ * Id of the scheduler that owns @p, see scx_bpf_sched_id(), 0 if none. A
+ * scheduler owns @p from after its ops.init_task() until @p leaves it, whether
+ * or not @p is in the ext class. Unless @p's rq lock or pi_lock is held, @p may
+ * move to another scheduler right after.
+ */
+static __always_inline u64 scx_task_sched_id(const struct task_struct *p)
+{
+	struct sched_ext_entity___task_id *scx = (void *)&p->scx;
+	struct scx_sched___task_id *sch;
+	u64 id;
+
+	if (!bpf_ksym_exists(scx_bpf_sched_id___new))
+		return 0;
+
+	/* Sleepable programs aren't in an RCU read section */
+	bpf_rcu_read_lock();
+	sch = READ_ONCE(scx->sched);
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

