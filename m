Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848979;
	b=Wm31fIDjCXJpynzS97dmVS667WIMeUwgxoG4Ps6SL1K/3gveb9IWjJjy06nAn4U3e4JN
	 6h5hDnD8YMXgg3q9vJ32Z2zMZMI7cJRspIHAYoNQlMB0HqhQz/BZ/qhcRhk+HEt87yiZI
	 rSbVB2fV+8Uf31cXwJqtvT6CWF4FsRoCp0mgH5fBAcY8cxPqv/XylBugsZzqusHcvvocM
	 no7PyVp1MQthPuW34VwI5C7Gu6upuniSSSrT27w2Mjkr0A11AmDqGBbWpdFDBfWbHwFWZ
	 oPV3ZrvRmf7Sn9Gxx4MpSMbvh+enY7Eiq5LAA7sfPjMRQSIEmat3RXk0wvRbKY8ycEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848979;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OkqL3rw+y/0KYlx9WdB8+soNbg+v+inaYINS5GaSC0o=;
	b=uuj4q7ZmNsK67pG9jroAHUk9gCmWufX9EJtRiJ0FbsA/hGXNuwBePSAbmccXoVLuwY6H
	 VFxk+cduRzwTMdtQ12G9RuKGIH8sFwp1i/e/ZTOFn04oN9l15GlS3AKKNUA148WZ0bndR
	 KwxdhEAD2DUfBcR1kZWkD8y+f0Pk4FWCJHSq8J70dgSQQauzVOIM0jAjzqEAKOOAxLPzp
	 rHnW1NNystBNSPTNeLlXRdca0fvwL837EsqBKxhdgpA4LLnzuZu1jtBuoXP66ixKKwNmh
	 kxgwXAqg4H3PPPxVL0/52bBDPmxl6xjCwLEZVEH3xVWZWwjz/0hLZTCBDhWAcuAAO+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVylSsHj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DBA606A33D;
	Mon, 21 Dec 2026 10:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVylSsHj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848979;
	b=Nja/IaDKCYtJCCv+CnorSYHp2EnQhyxxhcgS6/5qjcHtRMXMbgFDk5OeMQQlN6i1EIiW
	 RZHplshsL2WFE6zJWksAF73tvJ5TmmkLNzKPOEwx2e8/vN6gl5JYFJQQ/uetqX5Fzu0b2
	 WkAChtbZkGCqQ+pYfB/O+SVXwDrrkZqHZK/QZ+FvytfyyfbviUFCos/i1niTK7IbyxKDm
	 WL9GuWvMeXiC/ki4szncEc7JJ2+ZG/WG4M+06LJV1aCGwMfR/40AqiONqlIm3nYgfPxHw
	 4h2PGnkyd+oKXyw70Y1+qig7WfY8brE2ZzIzMKdaB2NKqNQ6CJKoiWgF1hWjQu1lwDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848979;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OkqL3rw+y/0KYlx9WdB8+soNbg+v+inaYINS5GaSC0o=;
	b=UOzfWPvZhlSv7LdELJGUa4EVcnvDOzkByFNZr39NLchRLZHwdaYJNKcKDHc9ndgNlf7b
	 EA91Jzt2i93vXkmQEuffigRZlZs1KZL0WhLmIjN5euspIMxLON3AGbC/33STmdhkatvDv
	 qf3DzYWFZiKhiMjb3/ZButSDD/A6/XBsJ0Q4XXuhHn/4y40vNFaVwQknJpUsXHfNSyTXp
	 gDHyEovkUfRbM1HzYwqcvbLH1n4afENx2oIPV1NZFx5lBMwR15UC1Rw4oMeb7LhykrtfD
	 QPNPI57luc6X1C5Py1XwucRBqsvyZlHDw5YV13YDOOjWMyi3McwfAyqYypWC4JPC7bA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 91D681F000DB;
	Mon, 21 Dec 2026 10:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848979;
	bh=OkqL3rw+y/0KYlx9WdB8+soNbg+v+inaYINS5GaSC0o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SVylSsHj23QGTojkE9TiZZUo8r4f2V4lIeRLhvieu78ZuVUefp1ps6vpSnrQfMYhk
	 6dFE0ynA+5POVIpEBbCPVmZooAnwwl1rvc2yh28DIULaiyDim6Bpf9yow21282WFC0
	 0IZ7U8g8Q+kmRs/AGwFw5ushRD8Lz24VumyXCuH5nyMbas/eB4Ys6n3RY6JfCzOR4I
	 J3zs09XPQ2QrNVdex+DrbgQDhwbbcyZ1gic6TWi4YQjRXa9XB8QiIt/w4Ac+qj2YT7
	 9OXcDVWBHqlhxuHT3+HxPw7OJUMxXnkM/7/YwJ9uNd3g/qHv7GgnX/MNkiSqq2mq9n
	 nNvYbLA+1YivQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B77E56194;
	Mon, 21 Dec 2026 10:29:38 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:29:34 +0800
Subject: [PATCH 2/2] sched_ext: Order scx_cgroup_lock() before
 scx_fork_rwsem
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-2-69cfb2ec7e8f@gmail.com>
References: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
In-Reply-To: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
 Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Cheng-Yang Chou <yphbchou0911@gmail.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, 
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, linux-mm@kvack.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848976; l=13364;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=8xXl7VyfAf+HT+JFQSvtWNVnQi0SWXDiCDLTBdvvJA4=;
 b=ixqr0+9yOwXzQgf3GlDBqCP07m9NP4neGoLImpYavho5c5Qz0hzyG1NvPiByd9n8drlKVmQyz
 E8c/jd58QBuAR+mSYncgGHL9Uw9rGjMWGTjMFC9/fZk+BULST4hEpBu
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

scx_root_enable_workfn(), scx_root_disable(), scx_sub_enable_workfn(),
and scx_sub_disable() acquire scx_cgroup_lock() (which takes
cgroup_mutex whenever CONFIG_EXT_GROUP_SCHED or CONFIG_EXT_SUB_SCHED is
enabled) while holding scx_fork_rwsem for write. This forms a
lockdep-invisible 4-thread deadlock with cgroup operations and CPU
hotplug:

  SCX writer          cgroup.procs       _cpu_up()        kthreadd
  ----------          ------------       ---------        --------
  down_write(fork)    cgroup_lock()      cpus_write_lock()
  scx_cgroup_lock()   cgroup_attach_lock kthread_create()
    cgroup_lock()       cpus_read_lock()   wait_completion scx_pre_fork()
    [blocks]            [blocks]                           down_read(fork)
                                                           [blocks]

Because _cpu_up() waits on kthreadd through a completion, lockdep does
not detect this cycle.

Moving scx_cgroup_lock() outside scx_fork_rwsem on the write side alone
would invert the lock order against CLONE_INTO_CGROUP, which previously
acquired scx_fork_rwsem in sched_fork() before cgroup_can_fork() took
cgroup_mutex.

Defer scx_pre_fork() from sched_fork() to sched_cgroup_fork(), after
cgroup_can_fork() has acquired cgroup_mutex (for CLONE_INTO_CGROUP) and
cgroup_threadgroup_rwsem:

- Move sched_ext class selection out of sched_fork() and re-evaluate
  p->sched_class with __setscheduler_class() inside sched_cgroup_fork()
  under CONFIG_SCHED_CLASS_EXT, scx_fork_rwsem, and p->pi_lock before
  __set_task_cpu() and task_fork(); call scx_cancel_fork() if scx_fork()
  fails.
- Update copy_process() error paths to call sched_cancel_fork() only
  after sched_cgroup_fork() succeeds, before cgroup_cancel_fork() and
  exit_files().
- Reorder all four sched_ext writer paths (root/sub enable and disable)
  to acquire scx_cgroup_lock() before percpu_down_write(&scx_fork_rwsem)
  and release them in reverse order. In scx_root_disable(), acquire
  scx_fork_rwsem before scx_cgroup_exit() so an in-flight fork cannot
  call ops.init_task() after ops.cgroup_exit().

This establishes the consistent lock order scx_enable_mutex ->
cgroup_mutex -> cpu_hotplug_lock -> cgroup_threadgroup_rwsem /
scx_cgroup_ops_rwsem -> scx_fork_rwsem, ensuring sched_ext writers never
wait on cgroup_mutex while holding scx_fork_rwsem for write.

Fixes: a5bd6ba30b33 ("sched_ext: Use cgroup_lock/unlock() to synchronize against cgroup operations")
Fixes: ebeca1f930ea ("sched_ext: Introduce cgroup sub-sched support")
Cc: stable@vger.kernel.org # v6.18+
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 kernel/fork.c          | 14 +++++++++-----
 kernel/sched/core.c    | 27 +++++++++++++++++----------
 kernel/sched/ext/ext.c | 47 ++++++++++++++++++++++++++---------------------
 kernel/sched/ext/sub.c | 10 +++++-----
 kernel/sched/ext/sub.h |  2 +-
 5 files changed, 58 insertions(+), 42 deletions(-)

diff --git a/kernel/fork.c b/kernel/fork.c
index 18b6dd851642..7282c6c57211 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2291,7 +2291,7 @@ __latent_entropy struct task_struct *copy_process(
 
 	retval = perf_event_init_task(p, clone_flags);
 	if (retval)
-		goto bad_fork_sched_cancel_fork;
+		goto bad_fork_cleanup_policy;
 	retval = audit_alloc(p);
 	if (retval)
 		goto bad_fork_cleanup_perf;
@@ -2442,7 +2442,7 @@ __latent_entropy struct task_struct *copy_process(
 	if (need_futex_hash_allocate_default(clone_flags)) {
 		retval = futex_hash_allocate_default();
 		if (retval)
-			goto bad_fork_cancel_cgroup;
+			goto bad_fork_cancel_sched;
 		/*
 		 * If we fail beyond this point we don't free the allocated
 		 * futex hash map. We assume that another thread will be created
@@ -2594,6 +2594,9 @@ __latent_entropy struct task_struct *copy_process(
 	sched_core_free(p);
 	spin_unlock(&current->sighand->siglock);
 	write_unlock_irq(&tasklist_lock);
+bad_fork_cancel_sched:
+	/* Drop scx_fork_rwsem before cgroup_cancel_fork() and exit_files(). */
+	sched_cancel_fork(p);
 bad_fork_cancel_cgroup:
 	cgroup_cancel_fork(p, args);
 bad_fork_put_pidfd:
@@ -2632,9 +2635,10 @@ __latent_entropy struct task_struct *copy_process(
 	audit_free(p);
 bad_fork_cleanup_perf:
 	perf_event_free_task(p);
-bad_fork_sched_cancel_fork:
-	sched_cancel_fork(p);
-	/* ->release() of a file may need scx_fork_rwsem for write. */
+	/*
+	 * ->release() of a file may need cgroup_mutex and scx_fork_rwsem for
+	 * write, so exit_files() must run after sched/cgroup_cancel_fork().
+	 */
 	exit_files(p); /* blocking */
 bad_fork_cleanup_policy:
 	lockdep_free_task(p);
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index f7a452123ef5..0f53c93a7a29 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4917,17 +4917,10 @@ int sched_fork(u64 clone_flags, struct task_struct *p)
 	if (dl_prio(p->prio))
 		return -EAGAIN;
 
-	scx_pre_fork(p);
-
-	if (rt_prio(p->prio)) {
+	if (rt_prio(p->prio))
 		p->sched_class = &rt_sched_class;
-#ifdef CONFIG_SCHED_CLASS_EXT
-	} else if (task_should_scx(p->policy)) {
-		p->sched_class = &ext_sched_class;
-#endif
-	} else {
+	else
 		p->sched_class = &fair_sched_class;
-	}
 
 	init_entity_runnable_average(&p->se);
 
@@ -4947,12 +4940,22 @@ int sched_fork(u64 clone_flags, struct task_struct *p)
 int sched_cgroup_fork(struct task_struct *p, struct kernel_clone_args *kargs)
 {
 	unsigned long flags;
+	int ret;
+
+	scx_pre_fork(p);
 
 	/*
 	 * Because we're not yet on the pid-hash, p->pi_lock isn't strictly
 	 * required yet, but lockdep gets upset if rules are violated.
 	 */
 	raw_spin_lock_irqsave(&p->pi_lock, flags);
+#ifdef CONFIG_SCHED_CLASS_EXT
+	/*
+	 * Now that scx_fork_rwsem is held, re-evaluate p->sched_class under
+	 * p->pi_lock before __set_task_cpu() and task_fork() run.
+	 */
+	p->sched_class = __setscheduler_class(p->policy, p->prio);
+#endif
 #ifdef CONFIG_CGROUP_SCHED
 	if (1) {
 		struct task_group *tg;
@@ -4971,7 +4974,11 @@ int sched_cgroup_fork(struct task_struct *p, struct kernel_clone_args *kargs)
 		p->sched_class->task_fork(p);
 	raw_spin_unlock_irqrestore(&p->pi_lock, flags);
 
-	return scx_fork(p, kargs);
+	ret = scx_fork(p, kargs);
+	if (ret)
+		scx_cancel_fork(p);
+
+	return ret;
 }
 
 void sched_cancel_fork(struct task_struct *p)
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 49a4ef6ab6b2..900baf412d43 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -6548,8 +6548,8 @@ static const struct kset_uevent_ops scx_uevent_ops = {
 };
 
 /*
- * Used by sched_fork() and __setscheduler_class() to pick the matching
- * sched_class. dl/rt are already handled.
+ * Used by __setscheduler_class() to pick the matching sched_class. dl/rt are
+ * already handled.
  */
 bool task_should_scx(int policy)
 {
@@ -7657,19 +7657,22 @@ static void scx_root_disable(struct scx_sched *sch)
 
 	/*
 	 * Shut down cgroup support before tasks so that the cgroup attach and
-	 * migration paths don't race against scx_disable_and_exit_task().
+	 * migration paths don't race against scx_disable_and_exit_task(). Keep
+	 * scx_cgroup_lock() outside scx_fork_rwsem so we never wait on
+	 * cgroup_mutex while holding scx_fork_rwsem for write, and take
+	 * scx_fork_rwsem before scx_cgroup_exit() so an in-flight fork cannot
+	 * call ops.init_task() after ops.cgroup_exit().
 	 */
 	scx_cgroup_lock();
+	percpu_down_write(&scx_fork_rwsem);
+
 	scx_cgroup_enabled = false;
 	scx_cgroup_exit(sch);
-	scx_cgroup_unlock();
 
 	/*
 	 * The BPF scheduler is going away. All tasks including %TASK_DEAD ones
 	 * must be switched out and exited synchronously.
 	 */
-	percpu_down_write(&scx_fork_rwsem);
-
 	scx_init_task_enabled = false;
 
 	scx_task_iter_start(&sti, NULL);
@@ -7693,11 +7696,10 @@ static void scx_root_disable(struct scx_sched *sch)
 
 	scx_disable_dump(sch);
 
-	scx_cgroup_lock();
 	set_cgroup_sched(sch_cgroup(sch), NULL);
-	scx_cgroup_unlock();
 
 	percpu_up_write(&scx_fork_rwsem);
+	scx_cgroup_unlock();
 
 	/*
 	 * Re-balance the dl_server bandwidth reservations: detach ext_server
@@ -8952,19 +8954,23 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 		sch->ops.flags |= SCX_OPS_HAS_CPU_PREEMPT;
 
 	/*
-	 * Enable the tid hash static key before taking scx_fork_rwsem so
-	 * static_branch_enable() -> cpus_read_lock() cannot deadlock against
-	 * CPU hotplug creating kthreads via kthreadd -> scx_pre_fork().
-	 * Concurrent scx_post_fork() inserts before scx_fork_rwsem are handled
-	 * by tolerating -EEXIST in the enable task walk below.
+	 * Enable the tid hash static key before taking scx_cgroup_lock() and
+	 * scx_fork_rwsem so static_branch_enable() -> cpus_read_lock() cannot
+	 * deadlock against CPU hotplug creating kthreads via kthreadd ->
+	 * scx_pre_fork(). Concurrent scx_post_fork() inserts before
+	 * scx_fork_rwsem are handled by tolerating -EEXIST in the enable task
+	 * walk below.
 	 */
 	if (ops->flags & SCX_OPS_TID_TO_TASK)
 		static_branch_enable(&__scx_tid_to_task_enabled);
 
 	/*
-	 * Lock out forks, cgroup on/offlining and moves before opening the
-	 * floodgate so that they don't wander into the operations prematurely.
+	 * Lock out cgroup on/offlining, task migrations and forks before
+	 * opening the floodgate so that they don't wander into the operations
+	 * prematurely. scx_cgroup_lock() must nest outside scx_fork_rwsem so
+	 * we never wait on cgroup_mutex while holding scx_fork_rwsem for write.
 	 */
+	scx_cgroup_lock();
 	percpu_down_write(&scx_fork_rwsem);
 
 	WARN_ON_ONCE(scx_init_task_enabled);
@@ -8979,11 +8985,10 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	 *
 	 * All cgroups should be initialized before scx_init_task() so that the
 	 * BPF scheduler can reliably track each task's cgroup membership from
-	 * scx_init_task(). Lock out cgroup on/offlining and task migrations
-	 * while tasks are being initialized so that scx_cgroup_can_attach()
-	 * never sees uninitialized tasks.
+	 * scx_init_task(). Cgroup on/offlining and task migrations are already
+	 * locked out above so scx_cgroup_can_attach() never sees uninitialized
+	 * tasks.
 	 */
-	scx_cgroup_lock();
 	set_cgroup_sched(sch_cgroup(sch), sch);
 	ret = scx_cgroup_init(sch);
 	if (ret)
@@ -9055,8 +9060,8 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 		put_task_struct(p);
 	}
 	scx_task_iter_stop(&sti);
-	scx_cgroup_unlock();
 	percpu_up_write(&scx_fork_rwsem);
+	scx_cgroup_unlock();
 
 	/*
 	 * All tasks are READY. Finish patching all scx_enabled() sites before
@@ -9149,8 +9154,8 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	return;
 
 err_disable_unlock_all:
-	scx_cgroup_unlock();
 	percpu_up_write(&scx_fork_rwsem);
+	scx_cgroup_unlock();
 	/* we'll soon enter disable path, keep bypass on */
 err_disable:
 	mutex_unlock(&scx_enable_mutex);
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 8850894ce9b2..2da08baa18b8 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -2052,8 +2052,8 @@ void scx_sub_disable(struct scx_sched *sch)
 		ecaps_report(sch);
 	cpus_read_unlock();
 
-	percpu_down_write(&scx_fork_rwsem);
 	scx_cgroup_lock();
+	percpu_down_write(&scx_fork_rwsem);
 
 	/*
 	 * An enable that failed before scx_link_sched() succeeded never owned a
@@ -2142,8 +2142,8 @@ void scx_sub_disable(struct scx_sched *sch)
 dump:
 	scx_disable_dump(sch);
 
-	scx_cgroup_unlock();
 	percpu_up_write(&scx_fork_rwsem);
+	scx_cgroup_unlock();
 
 	scx_ops_cid_sched_updated_disable(sch);
 
@@ -2390,8 +2390,8 @@ void scx_sub_enable_workfn(struct kthread_work *work)
 
 	scx_ops_cid_sched_updated_enable(sch);
 
-	percpu_down_write(&scx_fork_rwsem);
 	scx_cgroup_lock();
+	percpu_down_write(&scx_fork_rwsem);
 
 	/*
 	 * Set cgroup->scx_sched's and check CSS_ONLINE. Either we see
@@ -2522,8 +2522,8 @@ void scx_sub_enable_workfn(struct kthread_work *work)
 
 	scx_enabling_sub_sched = NULL;
 
-	scx_cgroup_unlock();
 	percpu_up_write(&scx_fork_rwsem);
+	scx_cgroup_unlock();
 
 	/*
 	 * Report the caps granted from ops.sub_attach() before bypass lifts and
@@ -2570,8 +2570,8 @@ void scx_sub_enable_workfn(struct kthread_work *work)
 	scx_enabling_sub_sched = NULL;
 err_unlock_and_disable:
 	/* we'll soon enter disable path, keep bypass on */
-	scx_cgroup_unlock();
 	percpu_up_write(&scx_fork_rwsem);
+	scx_cgroup_unlock();
 err_disable:
 	mutex_unlock(&scx_enable_mutex);
 	/*
diff --git a/kernel/sched/ext/sub.h b/kernel/sched/ext/sub.h
index 9d8e0624c54c..b1086e34dc7c 100644
--- a/kernel/sched/ext/sub.h
+++ b/kernel/sched/ext/sub.h
@@ -61,7 +61,7 @@ static inline bool scx_rescue_enabled(void)
 
 /*
  * cgrp->scx_sched is written by root/sub enable/disable under all of
- * scx_enable_mutex, scx_fork_rwsem and cgroup_mutex. A new cgroup inherits the
+ * scx_enable_mutex, cgroup_mutex and scx_fork_rwsem. A new cgroup inherits the
  * parent's sched under just cgroup_mutex but is not yet reachable by the other
  * two lock holders. Any one of the three locks stabilizes the association.
  */

-- 
Git-157)


