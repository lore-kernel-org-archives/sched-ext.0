Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928853;
	b=hzDyHoAjELEV/4B0Hmt6C1kxLWrDQT2non04XCg7t7JU45Ak+wC9WcMsX0nlxCV+H4wN
	 MXtrap+yFrvdZJhR71kNfeSE9dZYrsYF+zf9mBR82PddEKbVOc9fas/WMI5zsmYbGgDIE
	 FZlXV1Z+UP3nglwqfddHRgPNOaj/a82+gkHrXo46eIVVYIQTPdTPahzzFgq7AD9HUe7cd
	 v8xzEbFhRx/w8HjFMSVlnzRoY2+xV8gZoHR0BZlh1yVRi1NIIooti9f6SBwYa+4/xCvMN
	 7v63xmp5RdLSJ+RiNPq/vHbHuVKjcHNATtCUo871jR1bU2mKdsOiXAklt/sWs+ZASiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928853;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9kkdDEJoYnGAqmYBfZCmd7zHpC92wiSmil6pLwHfr9k=;
	b=uVH3q/la+0rNC8dyRFEhzU2ILfnzU4dK4icb7umDgNrPkIOEmPoqP2Qz0LFdGWBuSvuU
	 a5bA0SWQ/C2B1V94gdWn4je6Rk+/qlWpGJQIwLE2UTjpJ4AekHwth2QfO4hp6KMVWxn/a
	 0iOazWC5G/GK1jyPSPHdAl6/oUgH00JmtEaVUu8pY74l6sbVhG/UD5WBJ4ojvlZDOHKx5
	 H8+hCtkOin2IJw0DsPfcOw6ZzGbrPLOvOiSuI1/FUlIF6R8/GyMxxOwhvfRitlDgFqymc
	 YRvZ5ukrUPSu1CA70t7oKuQxLZDgPSihOPrnf7zawQBgOa/17DQ9bsxg/k0B2YTH1Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.148
Received: from out28-148.mail.aliyun.com (out28-148.mail.aliyun.com [115.124.28.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1890606A31A
	for <sched-ext@lists.linux.dev>; Tue, 22 Dec 2026 08:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1890606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436286|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.032594-0.00833758-0.959068;FP=10059264843503749872|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=yanghaoming@kaihong.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kTRRXds_1797928849;
Received: from localhost.localdomain(mailfrom:yanghaoming@kaihong.com fp:SMTPD_---.kTRRXds_1797928849 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 16:40:50 +0800
From: yanghaoming <yanghaoming@kaihong.com>
To: sched-ext@lists.linux.dev,
	tj@kernel.org
Cc: void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] sched_ext: Avoid queueing kick irq_work after CPU offline
Date: Tue, 22 Dec 2026 16:40:26 +0800
Message-Id: <20261222084026.40129-1-yanghaoming@kaihong.com>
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
Content-Transfer-Encoding: 8bit

Under CPU hotplug stress, unloading a sched_ext BPF scheduler can hang in
bpf_scx_unreg().  The unpatched kernel blocks in bpf_scx_unreg() while
scx_flush_disable_work() waits for sch->disable_work to finish.  The
disable path reaches scx_root_disable() -> free_kick_syncs(), where
irq_work_sync() waits for a kick_cpus_irq_work that has become orphaned on
an outgoing CPU.

scx_kick_cpu() is a valid helper for sched_ext callbacks, including
ops.update_idle().  It queues kick_cpus_irq_work on the calling CPU, not on
the CPU selected by the kick argument.  During CPU teardown, cpu_online is
cleared in __cpu_disable() before smpcfd_dying_cpu() performs the final
local irq_work_run():

    take_cpu_down()
        __cpu_disable()
            set_cpu_online(cpu, false)
        smpcfd_dying_cpu()
            irq_work_run()

Work queued before this point is flushed by that callback.  However, a
sched_ext callback or BPF program that executes after the final flush can
still call scx_bpf_kick_cpu() and queue kick_cpus_irq_work on the outgoing
CPU.  No local irq_work consumer remains after smpcfd_dying_cpu(), leaving
the work permanently busy and causing free_kick_syncs() to wait forever in
irq_work_sync().

Suppress new kick irq_work queueing once cpu_online() is cleared for the
calling CPU.  Existing queued work remains covered by the final local
irq_work_run(); this only prevents a later queue from creating work that
has no consumer.

cpu_active() and scx_rq_online() cannot be used for this lifetime check.
Commit d35a535d3e3e ("sched_ext: Fix CPU hotplug hang when a dying CPU's
tasks sit in the BPF scheduler") deliberately keeps ops.dispatch() running
while !cpu_active() && SCX_RQ_ONLINE so the dying CPU can drain its tasks
and complete the RCU grace period.  Gating on either cpu_active() or
scx_rq_online() would drop kicks needed in that drain window.  cpu_online
remains set throughout that drain and is cleared only in __cpu_disable(),
so it preserves the legitimate hotplug paths while closing the post-final-
flush window.

Testing (Linux 7.4 tree, patched and unpatched images built from the same
tree, CONFIG_SCHED_CLASS_EXT + KASAN): QEMU/KVM SMP=8.

Chaos (scx_chaos chaos_f7 harness with -7 teardown: -d 120 -w 128 -f 16 -k
32 -c 400 -r 8, 1800s host timeout, hung_task_timeout_secs=45; no separate
kernel inject/diag modules on this tree): without this patch, one run hung
during reload 3/8 in bpf_scx_unreg() while waiting for sch->disable_work.
The corresponding disable path reaches free_kick_syncs(), where it waits
in irq_work_sync() for an orphaned kick_cpus_irq_work.  This was
probabilistic: other unpatched runs of the same profile passed.  With this
patch, eight reload loops completed (CHAOS_RESULT=PASS, SCX_CHAOS_RC=0; no
hung-task or irq_work_sync in dmesg).  Earlier 7.4-rc7 lab runs hit the
same class of wait in free_kick_syncs() on offline CPUs.

sched_ext kselftest (tools/sched_ext/runner in the same QEMU initramfs, on
the patched image): 38 passed, 2 skipped (enq_blocked, nohz_tick), 1 failed
(enable_cmask BPF load -EACCES from verifier arena/cmask policy; unrelated
to the kick irq_work path).  hotplug, kick_immediate/lazy/coalesce/tick/
invalid, reload_loop, and cyclic_kick_wait passed.

Fixes: 8b75c71f23e5 ("sched_ext: Make the kick machinery per-sched")
Cc: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Changwoo Min <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
Signed-off-by: yanghaoming <yanghaoming@kaihong.com>
---
Changes in v2:
- Gate new kick irq_work queueing on !cpu_online(cpu_of(this_rq)),
  preserving legitimate kicks while a dying CPU is draining tasks, as
  required by d35a535d3e3e.
- Describe the post-final-flush orphan path accurately and remove the
  incorrect scx_do_enqueue() comparison.
- Add a Fixes tag for the per-sched kick machinery which added the
  free_kick_syncs() flush.
- Avoid an unlocked read of rq->scx.flags by using cpu_online(), which also
  avoids the KCSAN concern in the earlier approach.

v1:
https://lore.kernel.org/all/20261216054940.3383549-1-yanghaoming@kaihong.com/
review:
https://lore.kernel.org/all/sashiko-outbox-272263@kernel.org/
---
 kernel/sched/ext/ext.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 2fed78e6928e..29285940913b 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -10938,8 +10938,14 @@ void scx_kick_cpu(struct scx_sched *sch, s32 cpu, u64 flags)
 	 * While bypassing for PM ops, IRQ handling may not be online which can
 	 * lead to irq_work_queue() malfunction such as infinite busy wait for
 	 * IRQ status update. Suppress kicking.
+	 *
+	 * scx_kick_cpu() queues kick_cpus_irq_work on the calling CPU. Once
+	 * cpu_online is cleared in __cpu_disable(), the final local
+	 * irq_work_run() in smpcfd_dying_cpu() may no longer consume a newly
+	 * queued kick. Do not queue another one after that point.
 	 */
-	if (scx_bypassing(sch, cpu_of(this_rq)))
+	if (scx_bypassing(sch, cpu_of(this_rq)) ||
+	    unlikely(!cpu_online(cpu_of(this_rq))))
 		goto out;
 
 	/*
-- 
2.34.1

