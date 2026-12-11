Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998303;
	b=08a9C6EW4gJvDp19J+Mmap+IpTpVf7kcMSj3oeDJxAikNsb1OaXVBcbqbcI43OApRwfI
	 qjkkY09zIHKwmbE7HNPKpFWfT9ZR8qUoGZM8aJ5h8cUFUedqEuj6+DGiKZMfiZJmiz9Hl
	 RQwy9YelJWR4WIkH0Ej8Q/4rdTzr/uvqmLFOqDNDFQwEZqBN8ZHTxhh+U+s9mcAgO+WYu
	 7dNWEz3ZHG55KI8z/neiGLQ7WEmNqG+9gVTXt3vqA3+N1boCLYv0Wwxf9rElJe1YZ1N55
	 YNlc/lit1jOODKCJIHhNfRgvMsyiX0jOop/qFggQnjWObLqQPiGUT3Hv/FRctAeWItA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N/UZxVTM5ou9TuvPRBiA2+GZNHmVEwzgKynqavj71Rc=;
	b=f7BaXnxFhY1oCqXttodjWawbyjho/KgBepihLoL20DhY6QNIvwBcSU3ilPTsM5oCGadc
	 CleanHNYHKh6YMjeAt3WQaQu2+/bISTLH7vg363BGLQcCQcKW0NdE9aLEz/IDvMIDfZPU
	 H3l7feA6YeUpnXwwYBadKKwXqkGDFhQ15XTc2ItoiKo2Iqtf+7lgV1Deohe2nMPinY4V1
	 jUFijrsaUL6/986ZEmo2ZrWYpP46Vfkct+STEnbQ4ox2t2IIlNObN3fdaj/4y82LYYWVW
	 Tchy2+ViEMFor+xPcfSVcX1HjqosdHsEddjcHDyWQGyEf1o7c/bDwjIF9JK4hPnX37w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ONa440cK;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9300560A2619
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9300560A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ONa440cK
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5588e01920so110797666b.0
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998301; x=1797603101; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/UZxVTM5ou9TuvPRBiA2+GZNHmVEwzgKynqavj71Rc=;
        b=ONa440cK5hCCu7rM8iGS10nAdYblO4bZNenkM2VP3gOKPK9GADIH1R6iuU+KKMM4T4
         x6YAv+qMawetVroDJdYRd2dleI78rir0z3/bJNunPmYeDEolLFHWEZ7pAiO86xESh+kQ
         V6jwHhQQ7D9CBNCbl99erxWN+f4sY97Xi+n+jHMuyaN98y8l/qIuCygFsQiqhvEL3WMr
         4kIW+aNHECrzONxYJ4w0/E85u10hYQPdT+fVY/XRkgabX8dgfF3Pi0QbvBxVRh796Qcr
         uZgoUzaCHMLXKtfitJqt/rlMg5v/othGMFuXStCuRLDOZQTP4wT7Ko5NUUZw/1NmN4f3
         YJlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998301; x=1797603101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/UZxVTM5ou9TuvPRBiA2+GZNHmVEwzgKynqavj71Rc=;
        b=in0ktHnKOD2SCt5D3hAoKaFLUj2U6E5f2i9YMqM8wVjgYrN0viXS8zKJnlx5NSLD+U
         WXC32OlLIBk3trrFGneitrJnDtXY4WatcDA4jNttieI7LLenxu6JHR8kikcfY1tQ0ifW
         8JnJdO1OMt7SdDNz7qnMrMzpiCAZK4rk3AOawdL86h7bi2fZvyABa5kWLT7ONq4PvJjg
         IX5ehB7pd0HsVvt+fuDJXGoOsTOD4z+kqIudaZf89WNOzAJwUA6sXfwO3SM9lVhbhySC
         Scr8wqj0w999e1Z6DK03oFioTErYPomRiZVqvtlIAYiL4XC5MmYAtyjA2wqMNR1RyVMl
         GwDA==
X-Forwarded-Encrypted: i=1; AL+hErGmLdxyRpjivYbQoZCt6Q7KNDcgV2ipe0QCCCmV24yTebdDeslc+9LHbaUnanRv/SQ9ZGWW2igawW4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHE4IOkfISBW5M0BaNVM1MPL2LpIQYX2OUsQQy2ZaNATSM+GXKB
	itLzDhxtyX1IikEsPAqYoqlwi1W1PJGcVI9ssbwRnPo4oV3xd4LFV2d8TSiuItQ4Hi0=
X-Gm-Gg: AZFdTZeluiXJ03MHtxL3JCIMC10jEUtD+OsvIOkwzUE8fRTiFeyztckc0r4gvVUGp2G
	aagoW3+Fekl6X6PIFfw1wX4V5XQjm4FVW53JViZypy57yZ3DqOE843khx25qmW9vyAe1Svxw/Kb
	OrbNxyHRT+ANT9mL5XC9v1eU06qcUa2psipgzhyEgYCO2mhxurnUDcVVIR0yL7qhmVQ3IDQ3IdM
	IqqsOjrpta+EAPqirRfJoCQJZO1xDymt7WmXZjgn5eeEGghpobYFN7ip4krcf2aNc7AbAwPyxso
	hQVnux2cWCEWdNygoSE1VsDcDWCxN/0eFkVcs558LLcpsS6PT4ZaPkq4DHO/35BI3vPab3+hFLA
	6raTIIPuKLN0tJUrNjnq2a0SwUFwt/s82tgAyRN9nuhuao3X622cZsw2jj4gG6QY97/yMbb6K26
	uoT9HKfQrLwRMHLEzRKOTUrgbXJoB3me6XTRRYHrXG9o+5CGckJxLnohiREkS9ttkfRFT4IqgLg
	3DEMTXL74uR75iSpL2iz0gfKLhpzke/PGGdyB59ywSgK9SHYtpFn4cDL4lKbmqzCrcl60F4IhA5
	XNB7sh5A6eaVtQUT6IJPJFxW6nbWhQOCHJVzAppsZM5eoA==
X-Received: by 2002:a17:907:c20:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c55d7090115mr142497766b.26.1796998300848;
        Fri, 11 Dec 2026 06:11:40 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:39 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Date: Fri, 11 Dec 2026 15:11:09 +0100
Message-ID: <20261211141119.1442608-12-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

Add a push task mechanism that enables fair scheduler to push runnable
tasks on a better CPU instead of waiting for a CPU to periodically check
the system load balance and pull some tasks. Because the Push mechanism
applies to the task instead of the CPU, it allows us to account for task
specificities.

Also EAS relies on wakeup events to efficiently place tasks on the system,
but there are cases where a task no longer has wakeup events or at too
low a pace. In such situations, we can take advantage of the task being
put back in the enqueued list to check if it should be pushed to another
CPU.

EAS will be one user but other features like short slice task migration or
filling idle CPUs can also take advantage of it.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/core.c     |   4 +-
 kernel/sched/fair.c     | 129 ++++++++++++++++++++++++++++++++++++++++
 kernel/sched/features.h |   5 ++
 kernel/sched/sched.h    |   3 +
 4 files changed, 139 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4277091f62e0..17f53d4a377d 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -2617,8 +2617,8 @@ static inline bool is_cpu_allowed(struct task_struct *p, int cpu)
  *
  * Returns (locked) new rq. Old rq's lock is released.
  */
-static struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
-				   struct task_struct *p, int new_cpu)
+struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
+			    struct task_struct *p, int new_cpu)
 	__must_hold(__rq_lockp(rq))
 {
 	lockdep_assert_rq_held(rq);
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 00cc24580325..3705712312dc 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10137,6 +10137,130 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 	return target;
 }
 
+static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct *p)
+{
+	if (!task_is_runnable(p))
+		return false;
+
+	if (p->nr_cpus_allowed <= 1)
+		return false;
+
+	if (is_migration_disabled(p))
+		return false;
+
+	if (task_is_blocked(p))
+		return false;
+
+	if (task_is_throttled(p))
+		return false;
+
+	if (task_current_donor(rq, p))
+		return false;
+
+	if (task_current(rq, p))
+		return false;
+
+	return true;
+}
+
+static bool fair_check_pushable_task(struct rq *rq, struct task_struct *p)
+{
+	return false;
+}
+
+static inline int has_pushable_tasks(struct rq *rq)
+{
+	struct cfs_rq *cfs_rq = &rq->cfs;
+
+	return (cfs_rq->h_nr_runnable > 1);
+}
+
+static int
+select_task_rq_fair(struct task_struct *p, int prev_cpu, int wake_flags);
+
+/*
+ * See if the non running fair tasks on this rq can be sent on other CPUs
+ * that fits better with their profile.
+ */
+static void fair_push_task(struct rq *rq, struct task_struct *next_task)
+	__must_hold(__rq_lockp(rq))
+{
+	int prev_cpu, new_cpu;
+	struct rq_flags rf;
+	struct rq *cur_rq;
+
+	/* We might release rq lock */
+	get_task_struct(next_task);
+
+	prev_cpu = rq->cpu;
+
+	/*
+	 * We need to release rq lock and take both task and rq w/o
+	 * triggering a deadlock.
+	 */
+	raw_spin_rq_unlock(rq);
+
+	cur_rq = task_rq_lock(next_task, &rf);
+
+	/* Task already migrated */
+	if (cur_rq->cpu != prev_cpu)
+		goto skip_push;
+
+	new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
+
+	/* Task doesn't need to migrate */
+	if (new_cpu == prev_cpu)
+		goto skip_push;
+
+	update_rq_clock(cur_rq);
+	cur_rq = move_queued_task(cur_rq, &rf, next_task, new_cpu);
+
+skip_push:
+	task_rq_unlock(cur_rq, next_task, &rf);
+
+	/* Restore rq state */
+	raw_spin_rq_lock(rq);
+	put_task_struct(next_task);
+}
+
+#define SCHED_NR_PUSH_BREAK 8
+
+static void fair_push_tasks(struct rq *rq)
+{
+	struct list_head *tasks = &rq->cfs_tasks;
+	struct sched_entity *se;
+	struct task_struct *p;
+	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);
+
+	while (!list_empty(tasks)) {
+		if (--max_loop <= 0)
+			return;
+
+		p = list_first_entry(tasks, struct task_struct, se.group_node);
+
+		se = &p->se;
+		list_move_tail(&se->group_node, tasks);
+
+		if (!__check_pushable_fair_task(rq, p))
+			continue;
+
+		if (!fair_check_pushable_task(rq, p))
+			continue;
+
+		fair_push_task(rq, p);
+	}
+}
+
+static DEFINE_PER_CPU(struct balance_callback, fair_push_head);
+
+static inline void fair_queue_push_tasks(struct rq *rq)
+{
+	if (!sched_feat(PUSH_FAIR) || !has_pushable_tasks(rq))
+		return;
+
+	queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push_tasks);
+}
+
 /*
  * select_task_rq_fair: Select a target runqueue for the task.
  * There are 2 ways to select the target runqueue:
@@ -10618,6 +10742,9 @@ static void put_prev_task_fair(struct rq *rq, struct task_struct *prev, struct t
 	cfs_rq->curr = NULL;
 	if (se->on_rq)
 		__enqueue_entity(cfs_rq, se);
+
+	if (next && next->sched_class != &fair_sched_class)
+		fair_queue_push_tasks(rq);
 }
 
 /*
@@ -15829,6 +15956,8 @@ static void set_next_task_fair(struct rq *rq, struct task_struct *p, enum snt_e
 	sched_fair_update_stop_tick(rq, p);
 
 repick:
+	fair_queue_push_tasks(rq);
+
 	/*
 	 * A same-task repick skips put_prev_task_fair(), but
 	 * pick_task_fair() refreshed the entity hrtick_start_fair() reads
diff --git a/kernel/sched/features.h b/kernel/sched/features.h
index 8f0dee8fc475..70d64a1d4da2 100644
--- a/kernel/sched/features.h
+++ b/kernel/sched/features.h
@@ -23,6 +23,11 @@ SCHED_FEAT(RUN_TO_PARITY, true)
  * current.
  */
 SCHED_FEAT(PREEMPT_SHORT, true)
+/*
+ * Allow fair scheduler to push tasks instead of waiting for the periodic pull
+ * algorithm.
+ */
+SCHED_FEAT(PUSH_FAIR, true)
 
 /*
  * Prefer to schedule the task we woke last (assuming it failed
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 9258443864de..a4b03fb2a57c 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -4331,6 +4331,9 @@ void move_queued_task_locked(struct rq *src_rq, struct rq *dst_rq, struct task_s
 	wakeup_preempt(dst_rq, task, 0);
 }
 
+struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
+			    struct task_struct *p, int new_cpu);
+
 static inline
 bool task_is_pushable(struct rq *rq, struct task_struct *p, int cpu)
 {
-- 
2.53.0

