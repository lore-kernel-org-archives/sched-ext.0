Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476454;
	b=a7VYj1oaW73yQTZQ+DJsN3A6Zxs0G1wv/ng56mXUG7OHmR2xM9w/48II+ys2zHZHUnbw
	 uk+xO2YrG9ceyobkAFiG7q5+CLNsmsriO/hEHVDILg20bjrRYixp+og+B6TzJHBaeNqvO
	 gNzwF5PbQiUO4DKIEySROwOqyNTeyITWtSi16vJQnRTGSGF01snJt1EXbvP7y1YxqY+KM
	 yKWfVVVEga2sDCIry/RTBpB4WkBID5/bsEke16yib64La9beG8DwtCwiFYDjazf0T+wIe
	 mu5ksDZWIcZPtwiVtl3xT2rV3f//FMCKpwT+p5mySXlQb3HPPnVoWX7/SBhuioDhj7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476454;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=niRcV3dzxIGnfnEL55vwgb1DXC1/XIA1sjYYUsoaRgY=;
	b=LTjqakC7v9lF0XB9dyxNGkxT5YyLCIKHtsdzR1BFZsbJ4py2QZtM2O0e4phqIDV+nnLb
	 +NasiPckiGohawejHl8oN6pA8BTCIc03Jbh1bwW00BNEkkfT6cM4ddDkCxdbNW2MGNZGI
	 QQsom1Ut/2VUd1XgZw6zUB0S8sk/7PyVOwqlwC2n0KFcJDrYZ+Na7XZcJlPOJhpvMvCXa
	 4IaE022CbyQLxvhkmIaygzdTZItmZQCmDWBNfsmkPHiyGuHjodEikC1rNQ29juWkAlhdU
	 zUgo70f4DnGCbPGKveDFTdxQ3FH1BVzUdg2S0W8GIwl8V9dQDSZ7UVpfDG+suXNNi3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rlfEdgzD;
	arc=none smtp.remote-ip=91.218.175.196
Received: from out-196.mta0.migadu.com (out-196.mta0.migadu.com [91.218.175.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81C5606A6B1
	for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 16:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81C5606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rlfEdgzD
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=zTdEehRC3vm/WpX1HA5W9YvD2T4WfqozST3GjfYImEU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798476450; v=1; x=1799081250;
 b=rlfEdgzDRxRvbsclhOLjJxMMj9xLnLYsH4sueDgj/2yjRlshpEqJcuZrKWKKCblhFkvRdLMz
 OI3fZMb9I7QVhQFawmbHxM7b71BlfZXmoUDKo7EXNPPzlNq0T3EdKf/K5p3bcZAIAjG9vmJ0i86
 +jJXdTE5S7JixPKq2nZMrgEQ=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c79602e22ffa180d;
	Mon, 28 Dec 2026 16:47:30 +0000
X-Mizu-Trace-ID: c79602e22ffa180d
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH sched_ext/for-7.6] sched_ext: Avoid self-IPI for kicks in wakeups
Date: Tue, 29 Dec 2026 00:46:34 +0800
Message-ID: <20261228164716.15516-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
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

scx_bpf_kick_cpu() delivers kicks through an irq_work on the calling CPU
to avoid nesting rq locks. That is a self-IPI, which costs one or two
extra exits in a VM. scx_bpfland kicks from ops.enqueue() and sends
about one per wakeup when all CPUs are busy.

These kicks nearly always target the CPU that the task is enqueued on,
whose rq is already locked. Kick it directly in that case. If the CPU is
in dispatch, keep using the irq_work, as need_resched is cleared after
the pick and the kick would be lost.

scx_bpfland with one CPU hog and one thread waking up every ms per CPU,
in an arm64 VM and a nested x86 VM with 8 vCPUs each, and on a Raspberry
Pi 5 without a VM, average of 4 tests:

                         arm64 VM       x86 VM         rpi5
  self-IPIs per wakeup   1.03 -> 0.01   1.02 -> 0.00   1.02 -> 0.00
  VM exits per wakeup    4.67 -> 3.63   9.30 -> 7.12   -
  wakeup p50 (us)        20.6 -> 14.4   54.8 -> 35.8   5.59 -> 5.06
  wakeup p99 (us)        33.5 -> 25.7    119 -> 86.2   7.10 -> 6.46

The p99 change on rpi5 is within the noise.

Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
The arm64 host is a ThunderX2 and the x86 VM is nested.

In scx_bpfland, scx_lavd, scx_cosmos and scx_eevdf, 98 to 100% of the
wakeup kicks target the locked rq.

This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

 kernel/sched/ext/ext.c | 55 +++++++++++++++++++++++++++++-------------
 1 file changed, 38 insertions(+), 17 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index d690cca8dec8..0c148e49b833 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -9803,13 +9803,13 @@ static bool kick_one_cpu(s32 cpu, struct scx_sched_pcpu *pcpu, struct rq *this_r
 {
 	struct rq *rq = cpu_rq(cpu);
 	struct scx_rq *this_scx = &this_rq->scx;
-	struct rq_flags rf;
 	const struct sched_class *cur_class;
 	bool should_wait = false;
 	bool kickable;
 	bool preempt, preempt_lazy, wait, immediate;
 
-	rq_lock_irqsave(rq, &rf);
+	lockdep_assert_rq_held(rq);
+
 	cur_class = rq->donor->sched_class;
 	preempt = cpumask_test_cpu(cpu, pcpu->cpus_to_preempt);
 	preempt_lazy = cpumask_test_cpu(cpu, pcpu->cpus_to_preempt_lazy);
@@ -9850,7 +9850,8 @@ static bool kick_one_cpu(s32 cpu, struct scx_sched_pcpu *pcpu, struct rq *this_r
 		}
 
 		if (wait) {
-			if (cur_class == &ext_sched_class) {
+			/* a direct kick can't wait and has no @ksyncs */
+			if (cur_class == &ext_sched_class && ksyncs) {
 				cpumask_set_cpu(cpu, this_scx->cpus_to_sync);
 				ksyncs[cpu] = rq->scx.kick_sync;
 				should_wait = true;
@@ -9871,9 +9872,6 @@ static bool kick_one_cpu(s32 cpu, struct scx_sched_pcpu *pcpu, struct rq *this_r
 		cpumask_clear_cpu(cpu, pcpu->cpus_to_wait);
 	}
 
-	scx_rq_lock_drop(rq);
-	rq_unlock_irqrestore(rq, &rf);
-
 	return should_wait;
 }
 
@@ -9881,9 +9879,8 @@ static void kick_one_cpu_if_idle(s32 cpu, struct scx_sched_pcpu *pcpu,
 				 struct rq *this_rq)
 {
 	struct rq *rq = cpu_rq(cpu);
-	unsigned long flags;
 
-	raw_spin_rq_lock_irqsave(rq, flags);
+	lockdep_assert_rq_held(rq);
 
 	/* idle kicks need baseline access too, see kick_one_cpu() */
 	if (!can_skip_idle_kick(rq) &&
@@ -9893,9 +9890,6 @@ static void kick_one_cpu_if_idle(s32 cpu, struct scx_sched_pcpu *pcpu,
 		else
 			__scx_add_event(pcpu->sch, SCX_EV_SUB_KICK_DENIED, 1);
 	}
-
-	scx_rq_lock_drop(rq);
-	raw_spin_rq_unlock_irqrestore(rq, flags);
 }
 
 static void kick_cpus_irq_workfn(struct irq_work *irq_work)
@@ -9923,14 +9917,18 @@ static void kick_cpus_irq_workfn(struct irq_work *irq_work)
 		list_del_init(&pcpu->to_kick_node);
 
 		for_each_cpu_or(cpu, pcpu->cpus_to_kick, pcpu->cpus_to_preempt_lazy) {
+			guard(rq_lock)(cpu_rq(cpu));
 			should_wait |= kick_one_cpu(cpu, pcpu, this_rq, ksyncs);
 			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick);
 			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick_if_idle);
+			scx_rq_lock_drop(cpu_rq(cpu));
 		}
 
 		for_each_cpu(cpu, pcpu->cpus_to_kick_if_idle) {
+			guard(raw_spin_rq_lock_irqsave)(cpu_rq(cpu));
 			kick_one_cpu_if_idle(cpu, pcpu, this_rq);
 			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick_if_idle);
+			scx_rq_lock_drop(cpu_rq(cpu));
 		}
 	}
 
@@ -9947,6 +9945,18 @@ static void kick_cpus_irq_workfn(struct irq_work *irq_work)
 	}
 }
 
+/*
+ * A wakeup can kick the rq it holds without an irq_work. The CPU can't act on
+ * the kick before the enqueue is done and the rq is unlocked. If the CPU is in
+ * dispatch, the kick would be lost as need_resched is cleared after the pick.
+ */
+static bool can_kick_locked_rq(struct rq *rq, u64 flags)
+{
+	return rq == scx_locked_rq() && !(flags & SCX_KICK_WAIT) &&
+	       (rq->scx.flags & SCX_RQ_IN_WAKEUP) &&
+	       !(rq->scx.flags & SCX_RQ_IN_DISPATCH);
+}
+
 /**
  * print_scx_info - print out sched_ext scheduler state
  * @log_lvl: the log level to use when printing
@@ -11008,9 +11018,10 @@ void scx_kick_cpu(struct scx_sched *sch, s32 cpu, u64 flags)
 		goto out;
 
 	/*
-	 * Actual kicking is bounced to kick_cpus_irq_workfn() to avoid nesting
-	 * rq locks. We can probably be smarter and avoid bouncing if called
-	 * from ops which don't hold a rq lock.
+	 * Unless a wakeup kicks the rq it holds, actual kicking is bounced to
+	 * kick_cpus_irq_workfn() to avoid nesting rq locks. We can probably be
+	 * smarter and avoid bouncing if called from ops which don't hold a rq
+	 * lock.
 	 *
 	 * The kick masks are owned by @sch->pcpu, so that a preempt kick can be
 	 * attributed to @sch.
@@ -11046,8 +11057,18 @@ void scx_kick_cpu(struct scx_sched *sch, s32 cpu, u64 flags)
 			cpumask_set_cpu(cpu, pcpu->cpus_to_kick);
 	}
 
-	if (list_empty(&pcpu->to_kick_node))
+	if (list_empty(&pcpu->to_kick_node)) {
+		if (can_kick_locked_rq(cpu_rq(cpu), flags)) {
+			if (flags & SCX_KICK_IDLE)
+				kick_one_cpu_if_idle(cpu, pcpu, this_rq);
+			else
+				kick_one_cpu(cpu, pcpu, this_rq, NULL);
+			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick);
+			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick_if_idle);
+			goto out;
+		}
 		list_add_tail(&pcpu->to_kick_node, &this_rq->scx.sched_pcpus_to_kick);
+	}
 	irq_work_queue(&this_rq->scx.kick_cpus_irq_work);
 out:
 	local_irq_restore(irq_flags);
@@ -11061,8 +11082,8 @@ void scx_kick_cpu(struct scx_sched *sch, s32 cpu, u64 flags)
  *
  * Kick @cpu into rescheduling. This can be used to wake up an idle CPU or
  * trigger rescheduling on a busy CPU. This can be called from any online
- * scx_ops operation and the actual kicking is performed asynchronously through
- * an irq work.
+ * scx_ops operation and the actual kicking may be performed asynchronously
+ * through an irq work.
  */
 __bpf_kfunc void scx_bpf_kick_cpu(s32 cpu, u64 flags, const struct bpf_prog_aux *aux)
 {
-- 
2.56.1

