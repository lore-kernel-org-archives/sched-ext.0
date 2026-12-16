Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400288;
	b=A1UvsyFXhIVFk6S/a9H+KdCs5KinSXayLiGjFiFag5HLeNoPTzDuIc76qRkJcDfyXdaj
	 L3d1hJtbaDOobECA/08R3Y2KyR/FuheuSOuaV2sS5U8BV9d+IIqd62K55Zr4gpQM9bYos
	 CPQKMCdzHOpfbZALagauC+rA/PrT4Odsd4GzpoxWLNoOWqCxViTlyiv5JZegAIoXat1c3
	 rPMZwXd+oesMswTak4zO8GQqk9ucVMZT17tugMjkpijcWGsW5UWNGAb9HMzNnUzUqov0h
	 D5/YVAcAtfRLnM9KVNT/YVnBbZCx5DxspB4U9t9ThQGlIKNA/Qj50GLSXp9nSv18xzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400288;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3UlY1XF5oq6ox3MvfwM+rFI3v+O4bG3ZWbh/SXjZCy8=;
	b=a485Jod+SOzRME5BGd9JSfwGszBYwCy60395yAVY59Xd+ocXXarht/9yLfG+NEx4nQXT
	 fdW4vKt1eMuBP+P5IAaU0f3gxsdLDqpS0worYuBcndefKsEw/U6gVHJa6VcQ3c8LKiIhD
	 jmCABzbVZ+4djflCwyXFcHOZGICI46/B4TozHrrM8AYg6ACKkFXHa+ojKSQMH2QRKlGSH
	 56D1SiZL08SOJcgQAe9qx6uYMmvCDObIp4t7bGKVNa63gTY9ecrxgH/DibxEovOFlDupH
	 4aMDhoDmg9XBvyIE1o2XBgGRO5q+OEr9bVUmVbGlXzGQGdySgcMrDIv8ZL99d+glJMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.53
Received: from out28-53.mail.aliyun.com (out28-53.mail.aliyun.com [115.124.28.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525E8606A31D
	for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 05:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 525E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436287|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.0032209-0.00121138-0.995568;FP=9930701301754979013|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=yanghaoming@kaihong.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kP2RIKo_1797400276;
Received: from localhost.localdomain(mailfrom:yanghaoming@kaihong.com fp:SMTPD_---.kP2RIKo_1797400276 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 13:51:16 +0800
From: yanghaoming <yanghaoming@kaihong.com>
To: sched-ext@lists.linux.dev
Cc: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com
Subject: [PATCH] sched_ext: Suppress kick irq_work when !scx_rq_online()
Date: Wed, 16 Dec 2026 13:49:40 +0800
Message-Id: <20261216054940.3383549-1-yanghaoming@kaihong.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under CPU hotplug stress, unloading a legal sched_ext BPF scheduler can
hang in free_kick_syncs(): irq_work_sync(&rq->scx.kick_cpus_irq_work)
busy-waits while IRQ_WORK_BUSY persists on an offline CPU.  Userspace
blocks in close()/bpf_scx_unreg() until CONFIG_HUNG_TASK fires.  Kernel
liveness bug, not BPF API misuse: lawful bpf link destroy, sysfs cpu
offline, and scx_bpf_kick_cpu() can trigger it.

Testing environment:
Host: x86_64, QEMU/KVM (-cpu host), guest SMP=8, RAM 16G.  Guest kernel
baseline: 7.4-rc7 without this patch; pass run uses same tree with this
patch.  CONFIG_SCHED_CLASS_EXT=y.  Out-of-tree scx_chaos + initramfs.
Cmdline: chaos_f7=1 panic=120 hung_task_timeout_secs=60.  Host: 900s
timeout, serial log.

Test workflow (guest init when chaos_f7=1):
(1) Bring up /proc, /sys, /sys/fs/bpf, debugfs as needed.  (2) Run
scx_chaos -d 120 -w 128 -f 16 -k 32 -c 400 -r 4 -7 -v: load legal BPF
scheduler (~120s per session), 128 workers, fork/thread churn, sysfs cpu
online/offline (-7 hotplug, ~400ms scale), four reload loops (-r 4) of
attach, stress, bpf link destroy / close.  (3) Each unload goes through
bpf_scx_unreg() -> scx_flush_disable_work() -> scx_root_disable() ->
free_kick_syncs() on every possible CPU.  (4) init scans dmesg for
CONFIG_HUNG_TASK, KASAN, lockdep; success prints SCX_CHAOS_RC=0.

Test results (same chaos_f7 profile):
Fail: unpatched 7.4-rc7 — cpu hotplug plus unload could hang in
irq_work_sync() within free_kick_syncs() on an offline CPU (orphan
kick_cpus_irq_work with IRQ_WORK_BUSY).
Pass: this change — 900s run, four reload cycles, SCX_CHAOS_RC=0
(chaos_f7 inject=0/diag=0; log last-rq-online-scx_rq_online-test.log).

Root cause (mechanism):
scx_bpf_kick_cpu() ends in scx_kick_cpu(), which irq_work_queue()s
IRQ_WORK_INIT_HARD &this_rq->scx.kick_cpus_irq_work on the caller's rq,
not the kick target CPU.  bpf_scx_unreg() runs free_kick_syncs() and
irq_work_sync() on every possible CPU.  After smpcfd_dying_cpu(), an
offline CPU never irq_work_run()s again; irq_work_sync() then spins while
IRQ_WORK_BUSY remains set.

Missing guard: scx_do_enqueue() uses scx_rq_online() (%SCX_RQ_ONLINE and
cpu_active()); unpatched scx_kick_cpu() did not.  Orphan work on rq_N
requires irq_work_queue() on CPU N.

How scx_bpf_kick_cpu() runs on outgoing CPU N (not ops.dispatch after
sched_cpu_deactivate):

  Scheduling path — __schedule(), before sched_cpu_deactivate(N):
    sysfs cpu offline is asynchronous: SCX tasks on N still run until
    cpuhp reaches CPUHP_AP_ACTIVE teardown.  ops.dispatch/enqueue may
    scx_bpf_kick_cpu() -> irq_work_queue(rq_N) while scx_rq_online(N).

  Cpu-hotplug path — per-CPU hotplug thread on N (not __schedule()):
    sched_cpu_deactivate(N) -> handle_hotplug(false); ops.cpu_offline may
    scx_bpf_kick_cpu(); unpatched scx_kick_cpu() could still queue on rq_N
    after !scx_rq_online().

  cpuhp then runs smpcfd_dying_cpu(N) -> irq_work_run() (last local
  flush).  Late-queued or uncleared IRQ_WORK_BUSY on offline rq_N reaches
  free_kick_syncs().

Unrelated to commit d35a535d3e3e ("sched_ext: Fix CPU hotplug hang when a
dying CPU's tasks sit in the BPF scheduler").  kick_one_cpu() still allows
cpu_online(cpu) || cpu == this_cpu for delivering already-posted kicks;
this patch does not change kick_cpus_irq_workfn().

Summary:
Gate scx_kick_cpu() irq_work_queue() on scx_rq_online(this_rq), matching
scx_do_enqueue().  Prevents new kick_cpus_irq_work on an rq that is no
longer SCX-online/active; avoids irq_work_sync() spinning on offline CPUs
during free_kick_syncs().

Fix:
In scx_kick_cpu(), with the existing scx_bypassing() PM guard, skip
irq_work_queue() when !scx_rq_online(this_rq).

Why this fixes it:
(1) scx_rq_online() is false after handle_hotplug() offline (and earlier
when cpu_active() clears during sched_cpu_deactivate()).  (2) New queues
on N stop before smpcfd_dying_cpu(); work already queued can still retire
in irq_work_run() / kick_cpus_irq_workfn().  (3) dispatch still gates on
%SCX_RQ_ONLINE only (inlines.h); kick producer matches enqueue.  (4)
free_kick_syncs() unchanged; reproducer no longer wedges on offline rq.

Cc: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Changwoo Min <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
Signed-off-by: yanghaoming <yanghaoming@kaihong.com>
---
 kernel/sched/ext/ext.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 2fed78e6928e..91a90916d414 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -10938,8 +10938,14 @@ void scx_kick_cpu(struct scx_sched *sch, s32 cpu, u64 flags)
 	 * While bypassing for PM ops, IRQ handling may not be online which can
 	 * lead to irq_work_queue() malfunction such as infinite busy wait for
 	 * IRQ status update. Suppress kicking.
+	 *
+	 * Also skip irq_work_queue() when !scx_rq_online(this_rq) (same gate as
+	 * scx_do_enqueue(); includes %SCX_RQ_ONLINE and cpu_active()).
+	 * After smpcfd_dying_cpu() the CPU will not irq_work_run() again; new
+	 * HARD work on an offline rq can stay busy and stall free_kick_syncs().
 	 */
-	if (scx_bypassing(sch, cpu_of(this_rq)))
+	if (scx_bypassing(sch, cpu_of(this_rq)) ||
+	    !scx_rq_online(this_rq))
 		goto out;
 
 	/*
-- 
2.34.1

