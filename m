Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797848979;
	b=UjhnzFzq6gZg0/PapZGKEE5IV4O9hltWgPojBsm9fNi7xVFHXbFqrjn5RIbp+qNF61py
	 mNZaQt9HdpsnBWdi1r9YmqZZke5JZbWOdRGanxQ1CfVyDBZjBQP90Nz/HToOWa1i6zJHJ
	 O0uHlgJEZzEqSvo2zsFEoQsTS0pQSXtpwcTROcFxokyR+RTrX0iXr7c2FdONQXjP4NCU7
	 liCNh93LPirfVkREN+v5U0n2YSqSnxZW4YlftOBtTmgR7sTUJCHep8a+BDSws83usu64D
	 CdOvn0yP3e1PpIvjKdT9F9bW61jx1uDlzB0MXK0bNrwtiILfT5zb+fRDwR25vniQ6kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848979;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DDN2vq/UTM7qq25fAiTgVG6TqP8R7AKhfoULti0YW60=;
	b=1v2w1ZRGTpiQFQpDTYRUIz6UAWiMsCQPoEXEuog0YYTkt8dvj5b5uqAGZXnaNu33sS3k
	 qpaUGMOMVLjT18q35Vz6ayyfC/USShenHBd5eWi5I6/E6hl2j51ciR8Kv2oFXow/6GJgt
	 TguyZRvpns6nLh1HCx2ItjOq5J8dfSP4NEUPFLSn18yPTqek10hUi1FrqS3I50p8h3l7X
	 NnexrB6Ms8ta3FC6V74H2D9neRCIUQDUHBsrGRxEYWU1OPv+raQ9qOn7qlxtETsJjMh6X
	 MLOtDfJsVQmryS+E97MZtDDzFw+7py4etwBM1IA+M06UcNxEgWJ5AZYlx7AivysSDPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zbk14htw;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451C2606A332;
	Mon, 21 Dec 2026 10:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zbk14htw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848979;
	b=I/3pA1T6NhzDr/H05npp85MB1O/KWxjzDucVTLp9U9JfuZO6HtImGbW15jhb2T1NlL1Q
	 U5Ox1/xNRQuI9nt4JwvV0JkWujPcOLE+lDozqoo7/jRsuKgiQlNjVXtAXoZ+oS9nrUvbb
	 tzNCVhIe551YSYtomVL+uK6AXI3+ZdYZAnTK6YkafWWyJxg8GIX01LzPS+3EFLwKvSliL
	 CBIEnPWx59pdHQ90Rir2zddX/QYWKQg1eDFO6OViLK15AgFeOb0ZJsrowPU6tSxzmnzmc
	 tol3jT59ebFoWuvDfgoQbEh/Z38hbuA6HzJqHSKdWaPo3BJm5IfYULx1SO4zn6cd/nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848979;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DDN2vq/UTM7qq25fAiTgVG6TqP8R7AKhfoULti0YW60=;
	b=GvXPzQtkfxLDj3AsEibFApghdhhj8pgjX4P/b5V2VsqeNoVbalXIYG4E1mKyR66JhbuJ
	 6jzNi+Y3hGwsK3lB1PEevloQIujjnOHjBcecyfwxhBUfWljXE3pKcuGAQq2NSRPs2D9xI
	 Y1BYvvrfRjsJ/1KAswOMQkgpDV3w1ptUFJHcubRhcn5aJOCN1sJCQRj/+XvBLuKT6bsW8
	 QW0rsqh6Qo+xDq3Wbv6HMb4uP2MozJy01BAiT1cmm8kWlT0TkhFhx4bDonUvR7aKRJiUD
	 M7HA503zRjJG8o6/ocmKeqoAJeF6Rmcpn0X72DEeGfvzErBJsFVW8WBbaxyh2ltJzBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5377B1F000DA;
	Mon, 21 Dec 2026 10:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848979;
	bh=DDN2vq/UTM7qq25fAiTgVG6TqP8R7AKhfoULti0YW60=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zbk14htwTbNGRhmlmCn+owIVcV3sThLEnueaeKmC1za343ejoh1wsGJo8vRb0dyTB
	 1csrxdY0BqVABhTmgVm800CCI+FoafKCkp5i97/UdpLAaLI9DGJKbobs+be6Xs2ohu
	 diUaBGAQudpYiinjeoLnHcNf0SbzjjPSIKfYPMs7BzyJTp9Sr/QboNWvqx/J+/gL7S
	 kvmhYbwvFhELr8zAnVvH3el9NCpIdDs9BiS7aWJ9yPIGA+7Gh0ShNdC3nXUsUTu4v9
	 tT7ksxBakiLuHxvPrII2Ztr6+xoL4uL1BkmRnaaGSX3Q1xFZ0dFbjrBiIcgOsw2CzA
	 orJZqwIHokQaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D478956186;
	Mon, 21 Dec 2026 10:29:37 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:29:33 +0800
Subject: [PATCH 1/2] sched_ext: Enable __scx_tid_to_task_enabled outside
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
Message-Id: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-1-69cfb2ec7e8f@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848976; l=5306;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=+MuONV2qC8U1RvnhdjNHYKOKy8k1s5jFuzL4W4ymD0E=;
 b=D8ellbad6HI6GYOU0eQxnfLBEJUZPuJQygFf/vMSdwG/aMCa8nIcxR6S8/VFPAYqBBHG4fcCS
 y4yUU+hlmZyAtqFKE2mwZUY+zluFzKpqD9/zUsmmzqLlWAjCq8aAckx
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

scx_root_enable_workfn() calls
static_branch_enable(&__scx_tid_to_task_enabled) while holding
scx_fork_rwsem for write. With CONFIG_JUMP_LABEL enabled,
static_branch_enable() acquires cpu_hotplug_lock for read, which
deadlocks against CPU hotplug creating per-CPU kthreads via kthreadd:

  scx_root_enable_workfn()  _cpu_up()                 kthreadd
  ------------------------  ---------                 --------
  down_write(fork_rwsem)    cpus_write_lock()
  static_branch_enable()    smpboot_create_threads()
    cpus_read_lock()          kthread_create_on_cpu()
      [blocks on hotplug]       wait_for_completion() scx_pre_fork()
                                                        down_read(fork)
                                                          [blocks]

Because _cpu_up() waits on kthreadd through a completion, lockdep does
not detect this cycle.

Move static_branch_enable(&__scx_tid_to_task_enabled) before
percpu_down_write(&scx_fork_rwsem) under scx_enable_mutex alone, keeping
the zero-overhead static key on fork, exit, and scx_bpf_tid_to_task().
rhashtable_init(&scx_tid_hash) has already completed, and static-key
patching synchronizes visibility before any CPU enters the enabled
branch.

Between static_branch_enable() and percpu_down_write(&scx_fork_rwsem), a
concurrent scx_post_fork() may already insert a newly forked task into
scx_tid_hash. Because p->scx.tid is globally unique and monotonic,
rhashtable_lookup_insert_fast() returning -EEXIST during the initial
enable task walk can only mean scx_post_fork() already inserted that
task (and leaves the existing hash node untouched). Teach
scx_tid_hash_insert() to allow -EEXIST only for the enable iterator. If
a task inserted by scx_post_fork() exits before or during
ops.init_task(), sched_ext_dead() removes it from both scx_tasks and
scx_tid_hash under scx_tasks_lock and the !list_empty() check prevents
re-insertion; if a fork misses the static-key flip,
percpu_down_write(&scx_fork_rwsem) drains it before the enable walk
inserts it.

Fixes: 41e3312861ea ("sched_ext: add p->scx.tid and SCX_OPS_TID_TO_TASK lookup")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 kernel/sched/ext/ext.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 6e1ce8681352..49a4ef6ab6b2 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4901,7 +4901,7 @@ static u64 scx_alloc_tid(void)
 	return ta->next++;
 }
 
-static void scx_tid_hash_insert(struct task_struct *p)
+static void scx_tid_hash_insert(struct task_struct *p, bool allow_exist)
 {
 	int ret;
 
@@ -4910,7 +4910,7 @@ static void scx_tid_hash_insert(struct task_struct *p)
 	ret = rhashtable_lookup_insert_fast(&scx_tid_hash,
 					    &p->scx.tid_hash_node,
 					    scx_tid_hash_params);
-	WARN_ON_ONCE(ret);
+	WARN_ON_ONCE(ret && !(allow_exist && ret == -EEXIST));
 }
 
 void scx_pre_fork(struct task_struct *p)
@@ -4976,7 +4976,7 @@ void scx_post_fork(struct task_struct *p)
 	scoped_guard(raw_spinlock_irq, &scx_tasks_lock) {
 		list_add_tail(&p->scx.tasks_node, &scx_tasks);
 		if (scx_tid_to_task_enabled())
-			scx_tid_hash_insert(p);
+			scx_tid_hash_insert(p, false);
 	}
 
 	percpu_up_read(&scx_fork_rwsem);
@@ -8951,6 +8951,16 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	if (sch->ops.cpu_acquire || sch->ops.cpu_release)
 		sch->ops.flags |= SCX_OPS_HAS_CPU_PREEMPT;
 
+	/*
+	 * Enable the tid hash static key before taking scx_fork_rwsem so
+	 * static_branch_enable() -> cpus_read_lock() cannot deadlock against
+	 * CPU hotplug creating kthreads via kthreadd -> scx_pre_fork().
+	 * Concurrent scx_post_fork() inserts before scx_fork_rwsem are handled
+	 * by tolerating -EEXIST in the enable task walk below.
+	 */
+	if (ops->flags & SCX_OPS_TID_TO_TASK)
+		static_branch_enable(&__scx_tid_to_task_enabled);
+
 	/*
 	 * Lock out forks, cgroup on/offlining and moves before opening the
 	 * floodgate so that they don't wander into the operations prematurely.
@@ -8960,10 +8970,6 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 	WARN_ON_ONCE(scx_init_task_enabled);
 	scx_init_task_enabled = true;
 
-	/* flip under fork_rwsem; the iter below covers existing tasks */
-	if (ops->flags & SCX_OPS_TID_TO_TASK)
-		static_branch_enable(&__scx_tid_to_task_enabled);
-
 	/*
 	 * Enable ops for every task. Fork is excluded by scx_fork_rwsem
 	 * preventing new tasks from being added. No need to exclude tasks
@@ -9039,10 +9045,12 @@ static void scx_root_enable_workfn(struct kthread_work *work)
 		/*
 		 * Insert into the tid hash. scx_tasks_lock is held by the iter;
 		 * list_empty() guards against sched_ext_dead() having taken @p
-		 * off the list while init ran unlocked.
+		 * off the list while init ran unlocked. A concurrent
+		 * scx_post_fork() may already have inserted @p before
+		 * scx_fork_rwsem was acquired, so allow -EEXIST here.
 		 */
 		if (scx_tid_to_task_enabled() && !list_empty(&p->scx.tasks_node))
-			scx_tid_hash_insert(p);
+			scx_tid_hash_insert(p, true);
 
 		put_task_struct(p);
 	}

-- 
Git-157)


