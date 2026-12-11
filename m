Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016174;
	b=332wISKKy1jPX438eMn8IED0gFhPkQHXH6nz1VoAsTQitIUcpwyCS4Wwb03RCKCFlLp8
	 a+WLGqk/88dQo1RG2UWAOU/sE4tE7/xFT15yueP+dhd3+Jr88WEvxDJAweh7yLBam6U2k
	 aD1FH7wPRk9G09Pfxh6doaCCiEsBHTQ6yps7Aj5W6lWrytlcmdbzqMYHyltNsH2DMjSwI
	 aXkg19CuAllMW1nywyf2O9xtN6k3YUm98vXR70l96HQAQGxfjFHwkdjnhOI8GJ0HDMGb1
	 M28R/3REDs4UwdUNPHLMOpAxY6hGwjm7wpp/49xX8MrBLXQx2LlDLvzIE75nZelRN9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=N18BQRw2xdYaYLdwMwhE1LtO661n5Oas/O78sCAD2f8=;
	b=Loeq81w2esqVweTUKOGLtCLuEhq81M6+gK+vFuWMMU+xkIbDCPDuQW4zNNb5P7r909be
	 pvSaQwHVQBOrDWRIYkDYSx/xxaDWTDUxfRmAualLgqe111FWxbTR1neSj+Gpc+1oybfro
	 F/kvs3juB45oy/s+xtHCyF0DGR0+hm4sqanJlu9OUrY+MP3GZrpruRyawRze97ocW6eA7
	 WDx+8injPRbRn0pfHcFJOOECGs+MdQPFcadrgiq9e3AZoHCOORmM7buLWaAYPsuL3aCYp
	 3sGmL9JvDKpjFZIEolgkkeGnqx3csP2HVes/NVhO/yimuVB/l+RBJ2hSv66cHK38NpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DDS3WOjG;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606E4606A697
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 19:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 606E4606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DDS3WOjG
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0fc747a7so893092f8f.1
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 11:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016172; x=1797620972; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N18BQRw2xdYaYLdwMwhE1LtO661n5Oas/O78sCAD2f8=;
        b=DDS3WOjGMb8GHnXCKl1S3cj4vNa2ezqWoKd4c9wBxc7xz8rJezEYe56d77KLGX73EO
         kwb0IQvS7R3PlWuLS4mWTy9mW3J0xb1CFA/VA6Fm7DIihGZ4VKuy3dmi7Ll3R+dH12Zv
         HaCm5rm2h/YZkWQ68T+JMVRu/ShNt0MkWnedM2ttbs3286GN7yzlB4eC1nITp+a9SXkG
         wj4FPKr08H7zpl5oDoyBIFvjI7dJHRq+dpkiLcOSl55+MI1HMcjvEua1H7WPaSSEvFi9
         mfDVVY2n7ZdMvmxzNOCrWVaYdnNDJdvvBJYMqNtUr3ZubK4Z1NIJV9Db5IP58vKxXlBV
         JsTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016172; x=1797620972;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N18BQRw2xdYaYLdwMwhE1LtO661n5Oas/O78sCAD2f8=;
        b=pXL0eSksSgZAToZ747psXra9eSWks+OFao9JFlOfeLfWpL4QvvLTp9/l+DbGuxjRDq
         n62UrwUcv/tcPE9xe7lkSgbEdww4o5XCF+YQDBW5wrfwQzJY+Bl0ERVmvOtnjvBkQs89
         EIavpJtdLc3tcVQ+SL4W/J0vJSxAWFdhXRZwOkqH6NSteqAWt00I0jjZsOA9t6wKDJ1h
         VTYOU0ypyYVJ3rV/ExSahCUmdyzYYSmVnyj0hP7lWeSEE6G/aAopmNMfJ1BwqfJRmrxl
         LIxNin3zIdQpKmGr3N1R7zCXghUhCQThgmOhgYi04haUC2rYSlvhfvtci9gyzxiTzUfj
         yYiQ==
X-Forwarded-Encrypted: i=1; AL+hErEVsnOUn1lpueVlpDHHZh9mveopq/b3KnoqJF1OpG8AImo0GjM2kcg2BkkZ7FM9/ink/goVpTJjk64=@lists.linux.dev
X-Gm-Message-State: APuU4Z+9Sd/EMZYc5/uzZDhwZS1v6bGCUY0NAkyFkg8DC0S6D4kd+bBg
	h20h1MNE5+fDlJM7Q+zgN14+T5S7q8UVla05UGf5CnrLKZ4zi6dbCmUYxU0W5fuscF77PojOX6L
	rMjTetktGY5dXRQ==
X-Received: from wmbdv12.prod.google.com ([2002:a05:600c:620c:b0:4bc:da5:8092])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:15:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bc27a30da0mr71061015e9.26.1797016171670;
 Fri, 11 Dec 2026 11:09:31 -0800 (PST)
Date: Fri, 11 Dec 2026 19:09:27 +0000
In-Reply-To: <20261211190756.2674089-1-jpiecuch@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211190756.2674089-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211190756.2674089-5-jpiecuch@google.com>
Subject: [PATCH 4/4] selftests/sched_ext: Add dispatch_kick test for kicks
 during dispatch_one()
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add a deterministic selftest that exercises kicks arriving while the
target CPU has dropped its rq lock inside dispatch_one().

The test queues a pull task on a remote CPU, holds that remote CPU's rq
lock in ops.dequeue(), and kicks the target CPU via a SEC("syscall")
program into ops.dispatch() to pull from that remote CPU via
scx_bpf_dsq_move_to_local(). While the target CPU has dropped its rq
lock, the test delivers a kick to the target CPU and then releases the
remote rq lock.

The test covers four scenarios:

- SCX_KICK_IDLE: the target CPU is idle and dispatch_one() would return
  SCX_DSP_NONE. Verify that the victim runs instead of staying stranded.
- SCX_KICK_PREEMPT (keep-last): the target CPU runs a spinner that
  keep-last would otherwise retain. Verify that the target CPU preempts
  the spinner rather than refilling its slice.
- SCX_KICK_PREEMPT (refill): ops.dispatch() refills the spinner's slice
  via scx_bpf_task_set_slice() after the failed remote pull so
  __dispatch_one() returns SCX_DSP_PREV. Verify that dispatch_one()
  clears the stale refill and preempts the spinner.
- SCX_KICK_WAIT: ops.dispatch() refills the spinner's slice to 500 ms
  and a non-preempting SCX_KICK_WAIT arrives during the lock drop.
  Verify that the waiter unblocks promptly without stalling and that the
  spinner's slice is left intact.

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/dispatch_kick.bpf.c   | 295 +++++++++
 .../selftests/sched_ext/dispatch_kick.c       | 601 ++++++++++++++++++
 3 files changed, 897 insertions(+)
 create mode 100644 tools/testing/selftests/sched_ext/dispatch_kick.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/dispatch_kick.c

diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/selftests/sched_ext/Makefile
index 9a776a8a36ff..c55260c2e79e 100644
--- a/tools/testing/selftests/sched_ext/Makefile
+++ b/tools/testing/selftests/sched_ext/Makefile
@@ -173,6 +173,7 @@ auto-test-targets :=			\
 	enq_last_no_enq_fails		\
 	ddsp_bogus_dsq_fail		\
 	ddsp_vtimelocal_fail		\
+	dispatch_kick			\
 	dsp_local_on			\
 	enable_cmask			\
 	enq_select_cpu			\
diff --git a/tools/testing/selftests/sched_ext/dispatch_kick.bpf.c b/tools/testing/selftests/sched_ext/dispatch_kick.bpf.c
new file mode 100644
index 000000000000..8e469aad3f9f
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/dispatch_kick.bpf.c
@@ -0,0 +1,295 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2026 Google LLC.
+ */
+#include <scx/common.bpf.h>
+
+char _license[] SEC("license") = "GPL";
+
+enum {
+	DSQ_PULL	= 0,
+	DSQ_VICTIM	= 1,
+	DSQ_SPINNER	= 2,
+};
+
+enum {
+	MODE_IDLE		= 0,
+	MODE_PREEMPT_KEEP_LAST	= 1,
+	MODE_PREEMPT_REFILL	= 2,
+	MODE_WAIT		= 3,
+};
+
+s32 target_cpu;
+s32 pull_cpu;
+s32 kick_cpu;
+
+s32 pull_pid;
+s32 victim_pid;
+s32 spinner_pid;
+u32 mode;
+
+u32 trial_seq;
+u32 arm_victim;
+u32 pull_enqueued;
+u32 deq_holding_rq;
+u32 deq_released_by_ctrl;
+u32 target_in_pull;
+u32 victim_enqueued;
+u32 wait_kicking;
+u32 release_deq;
+u32 spinner_running;
+u32 victim_sleeping;
+u32 pull_sleeping;
+u32 victim_ran;
+u32 spinner_refilled_ticks;
+u32 wait_extra_dispatch;
+
+UEI_DEFINE(uei);
+
+s32 BPF_STRUCT_OPS(dispatch_kick_select_cpu, struct task_struct *p,
+		   s32 prev_cpu, u64 wake_flags)
+{
+	if (p->pid == pull_pid)
+		return pull_cpu;
+
+	/*
+	 * Wake unrelated tasks on kick_cpu instead of pull_cpu or target_cpu.
+	 * A wakeup on pull_cpu takes pull_cpu's rq lock, which ops.dequeue()
+	 * holds during a trial. Work on target_cpu can re-run ops.dispatch()
+	 * there and hide a lost kick.
+	 */
+	if ((prev_cpu == pull_cpu || prev_cpu == target_cpu) &&
+	    bpf_cpumask_test_cpu(kick_cpu, p->cpus_ptr))
+		return kick_cpu;
+
+	return prev_cpu;
+}
+
+void BPF_STRUCT_OPS(dispatch_kick_enqueue, struct task_struct *p, u64 enq_flags)
+{
+	u32 cur_mode = READ_ONCE(mode);
+	u32 seq = READ_ONCE(trial_seq);
+
+	if (p->pid == pull_pid) {
+		WRITE_ONCE(pull_sleeping, 0);
+		if (seq && READ_ONCE(pull_enqueued) != seq) {
+			scx_bpf_dsq_insert(p, DSQ_PULL, SCX_SLICE_DFL, enq_flags);
+			WRITE_ONCE(pull_enqueued, seq);
+			return;
+		}
+		scx_bpf_dsq_insert(p, SCX_DSQ_LOCAL, SCX_SLICE_DFL, enq_flags);
+		return;
+	}
+
+	if (p->pid == victim_pid) {
+		WRITE_ONCE(victim_sleeping, 0);
+		if (seq && READ_ONCE(arm_victim) == seq &&
+		    READ_ONCE(victim_enqueued) != seq) {
+			if (cur_mode == MODE_WAIT) {
+				struct task_struct *curr =
+					bpf_get_current_task_btf();
+
+				/*
+				 * Run under kick_cpu's rq lock (IRQs disabled)
+				 * so kick_cpu cannot be preempted between
+				 * arming wait_kicking and queueing the
+				 * SCX_KICK_WAIT kick. Zeroing curr's slice
+				 * ensures the reschedule forced by
+				 * kick_cpus_irq_workfn() switches to
+				 * victim_pid and releases pull_cpu via
+				 * ops.stopping() right before
+				 * kick_sync_wait_bal_cb() starts waiting.
+				 */
+				scx_bpf_dsq_insert(p, SCX_DSQ_LOCAL,
+						   SCX_SLICE_DFL, enq_flags);
+				WRITE_ONCE(victim_enqueued, seq);
+				scx_bpf_task_set_slice(curr, 0);
+				WRITE_ONCE(wait_kicking, seq);
+				scx_bpf_kick_cpu(target_cpu, SCX_KICK_WAIT);
+				return;
+			}
+
+			scx_bpf_dsq_insert(p, DSQ_VICTIM, SCX_SLICE_DFL,
+					   enq_flags);
+			WRITE_ONCE(victim_enqueued, seq);
+			scx_bpf_kick_cpu(target_cpu,
+					 cur_mode == MODE_IDLE ?
+					 SCX_KICK_IDLE : SCX_KICK_PREEMPT);
+			return;
+		}
+		scx_bpf_dsq_insert(p, SCX_DSQ_LOCAL, SCX_SLICE_DFL, enq_flags);
+		return;
+	}
+
+	if (p->pid == spinner_pid) {
+		scx_bpf_dsq_insert(p, DSQ_SPINNER, SCX_SLICE_DFL, enq_flags);
+		return;
+	}
+
+	/* Keep unrelated tasks on their own CPU's local DSQ. */
+	scx_bpf_dsq_insert(p, SCX_DSQ_LOCAL, SCX_SLICE_DFL, enq_flags);
+}
+
+void BPF_STRUCT_OPS(dispatch_kick_dequeue, struct task_struct *p, u64 deq_flags)
+{
+	u32 seq = READ_ONCE(trial_seq);
+	u64 start;
+	int i;
+
+	if (p->pid != pull_pid || !seq ||
+	    READ_ONCE(pull_enqueued) != seq ||
+	    READ_ONCE(deq_holding_rq) == seq)
+		return;
+
+	WRITE_ONCE(deq_holding_rq, seq);
+	start = bpf_ktime_get_ns();
+
+	/*
+	 * Hold pull_cpu's rq lock so target_cpu drops its rq lock inside
+	 * scx_bpf_dsq_move_to_local(DSQ_PULL, 0) and blocks here. This gives
+	 * the controller a deterministic window to kick target_cpu while
+	 * SCX_RQ_IN_DISPATCH is set.
+	 */
+	bpf_for(i, 0, 8000000) {
+		if (READ_ONCE(release_deq) >= seq) {
+			WRITE_ONCE(deq_released_by_ctrl, seq);
+			break;
+		}
+		if (bpf_ktime_get_ns() - start > 200000000ULL)
+			break;
+	}
+}
+
+void BPF_STRUCT_OPS(dispatch_kick_quiescent, struct task_struct *p, u64 deq_flags)
+{
+	if (p->pid == victim_pid)
+		WRITE_ONCE(victim_sleeping, 1);
+	else if (p->pid == pull_pid)
+		WRITE_ONCE(pull_sleeping, 1);
+}
+
+void BPF_STRUCT_OPS(dispatch_kick_dispatch, s32 cpu, struct task_struct *prev)
+{
+	u32 cur_mode = READ_ONCE(mode);
+	u32 seq = READ_ONCE(trial_seq);
+
+	if (cpu != target_cpu)
+		return;
+
+	if (scx_bpf_dsq_move_to_local(DSQ_VICTIM, 0))
+		return;
+
+	if (seq && READ_ONCE(deq_holding_rq) == seq &&
+	    READ_ONCE(target_in_pull) != seq) {
+		WRITE_ONCE(target_in_pull, seq);
+		if (scx_bpf_dsq_move_to_local(DSQ_PULL, 0))
+			return;
+
+		if (prev && prev->pid == spinner_pid) {
+			if (cur_mode == MODE_PREEMPT_REFILL) {
+				scx_bpf_task_set_slice(prev, 200000000ULL);
+				return;
+			}
+			if (cur_mode == MODE_WAIT) {
+				scx_bpf_task_set_slice(prev, 500000000ULL);
+				return;
+			}
+		}
+	} else if (cur_mode == MODE_WAIT && seq &&
+		   prev && prev->pid == spinner_pid &&
+		   READ_ONCE(target_in_pull) == seq &&
+		   READ_ONCE(release_deq) == seq) {
+		/*
+		 * SCX_KICK_WAIT must leave @prev's 500 ms slice intact across
+		 * the SCX_DSP_RETRY pick, so ops.dispatch() should not re-run
+		 * with @prev == spinner.
+		 */
+		WRITE_ONCE(wait_extra_dispatch, seq);
+	}
+
+	if (!seq || READ_ONCE(victim_enqueued) != seq ||
+	    READ_ONCE(victim_ran) == seq)
+		scx_bpf_dsq_move_to_local(DSQ_SPINNER, 0);
+}
+
+void BPF_STRUCT_OPS(dispatch_kick_running, struct task_struct *p)
+{
+	u32 seq = READ_ONCE(trial_seq);
+
+	if (p->pid == victim_pid && seq &&
+	    READ_ONCE(victim_enqueued) == seq)
+		WRITE_ONCE(victim_ran, seq);
+	else if (p->pid == spinner_pid)
+		WRITE_ONCE(spinner_running, 1);
+}
+
+void BPF_STRUCT_OPS(dispatch_kick_stopping, struct task_struct *p, bool runnable)
+{
+	u32 seq = READ_ONCE(trial_seq);
+
+	if (p->pid == spinner_pid)
+		WRITE_ONCE(spinner_running, 0);
+	else if (READ_ONCE(mode) == MODE_WAIT && seq &&
+		 READ_ONCE(wait_kicking) == seq &&
+		 scx_bpf_task_cpu(p) == kick_cpu)
+		WRITE_ONCE(release_deq, seq);
+}
+
+void BPF_STRUCT_OPS(dispatch_kick_tick, struct task_struct *p)
+{
+	u32 cur_mode = READ_ONCE(mode);
+	u32 seq = READ_ONCE(trial_seq);
+
+	if ((cur_mode == MODE_PREEMPT_KEEP_LAST ||
+	     cur_mode == MODE_PREEMPT_REFILL) &&
+	    p->pid == spinner_pid && seq &&
+	    READ_ONCE(victim_enqueued) == seq &&
+	    READ_ONCE(release_deq) == seq &&
+	    READ_ONCE(victim_ran) != seq &&
+	    p->scx.slice > 0)
+		__sync_fetch_and_add(&spinner_refilled_ticks, 1);
+}
+
+SEC("syscall")
+int kick_target(void *ctx)
+{
+	u64 flags = READ_ONCE(mode) == MODE_IDLE ? 0 : SCX_KICK_PREEMPT;
+
+	scx_bpf_kick_cpu(target_cpu, flags);
+	return 0;
+}
+
+s32 BPF_STRUCT_OPS_SLEEPABLE(dispatch_kick_init)
+{
+	s32 ret;
+
+	ret = scx_bpf_create_dsq(DSQ_PULL, -1);
+	if (ret)
+		return ret;
+
+	ret = scx_bpf_create_dsq(DSQ_VICTIM, -1);
+	if (ret)
+		return ret;
+
+	return scx_bpf_create_dsq(DSQ_SPINNER, -1);
+}
+
+void BPF_STRUCT_OPS(dispatch_kick_exit, struct scx_exit_info *ei)
+{
+	UEI_RECORD(uei, ei);
+}
+
+SEC(".struct_ops.link")
+struct sched_ext_ops dispatch_kick_ops = {
+	.select_cpu		= (void *)dispatch_kick_select_cpu,
+	.enqueue		= (void *)dispatch_kick_enqueue,
+	.dequeue		= (void *)dispatch_kick_dequeue,
+	.quiescent		= (void *)dispatch_kick_quiescent,
+	.dispatch		= (void *)dispatch_kick_dispatch,
+	.running		= (void *)dispatch_kick_running,
+	.stopping		= (void *)dispatch_kick_stopping,
+	.tick			= (void *)dispatch_kick_tick,
+	.init			= (void *)dispatch_kick_init,
+	.exit			= (void *)dispatch_kick_exit,
+	.name			= "dispatch_kick",
+};
diff --git a/tools/testing/selftests/sched_ext/dispatch_kick.c b/tools/testing/selftests/sched_ext/dispatch_kick.c
new file mode 100644
index 000000000000..2f6db8350209
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/dispatch_kick.c
@@ -0,0 +1,601 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2026 Google LLC.
+ */
+#define _GNU_SOURCE
+#include <bpf/bpf.h>
+#include <errno.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/syscall.h>
+#include <time.h>
+#include <unistd.h>
+#include <scx/common.h>
+
+#include "dispatch_kick.bpf.skel.h"
+#include "scx_test.h"
+#include "util.h"
+
+#define NR_TRIALS		10
+#define WAIT_TIMEOUT_MS		2000
+#define WAIT_STALL_THRESH_MS	200
+
+enum scenario_mode {
+	MODE_IDLE		= 0,
+	MODE_PREEMPT_KEEP_LAST	= 1,
+	MODE_PREEMPT_REFILL	= 2,
+	MODE_WAIT		= 3,
+};
+
+struct dispatch_kick_ctx {
+	struct dispatch_kick *skel;
+	cpu_set_t orig_mask;
+	int kick_cpu;
+	int pull_cpu;
+	int target_cpu;
+};
+
+struct thread_state {
+	pthread_t thread;
+	int wake_pipe[2];
+	int ready_pipe[2];
+	int pull_cpu;
+	pid_t tid;
+	pid_t pull_tid;
+	u32 ran;
+	bool started;
+};
+
+static const char *mode_name(enum scenario_mode mode)
+{
+	switch (mode) {
+	case MODE_IDLE:
+		return "SCX_KICK_IDLE";
+	case MODE_PREEMPT_KEEP_LAST:
+		return "SCX_KICK_PREEMPT (keep-last)";
+	case MODE_PREEMPT_REFILL:
+		return "SCX_KICK_PREEMPT (refill)";
+	case MODE_WAIT:
+		return "SCX_KICK_WAIT";
+	}
+	return "unknown";
+}
+
+static u64 now_ns(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return (u64)ts.tv_sec * 1000000000ULL + ts.tv_nsec;
+}
+
+static void *waiter_fn(void *arg)
+{
+	struct thread_state *st = arg;
+	char c = 1;
+
+	st->tid = syscall(SYS_gettid);
+	if (write(st->ready_pipe[1], &c, 1) != 1)
+		return NULL;
+
+	while (read(st->wake_pipe[0], &c, 1) == 1)
+		__atomic_fetch_add(&st->ran, 1, __ATOMIC_RELEASE);
+
+	return NULL;
+}
+
+static void *deq_fn(void *arg)
+{
+	struct thread_state *st = arg;
+	cpu_set_t mask;
+	char c = 1;
+
+	if (write(st->ready_pipe[1], &c, 1) != 1)
+		return NULL;
+
+	while (read(st->wake_pipe[0], &c, 1) == 1) {
+		CPU_ZERO(&mask);
+		CPU_SET(st->pull_cpu, &mask);
+		sched_setaffinity(st->pull_tid, sizeof(mask), &mask);
+		__atomic_fetch_add(&st->ran, 1, __ATOMIC_RELEASE);
+	}
+
+	return NULL;
+}
+
+static void close_fd(int *fd)
+{
+	if (*fd >= 0) {
+		close(*fd);
+		*fd = -1;
+	}
+}
+
+static void stop_thread(struct thread_state *st)
+{
+	close_fd(&st->wake_pipe[1]);
+	if (st->started) {
+		pthread_join(st->thread, NULL);
+		st->started = false;
+	}
+	close_fd(&st->wake_pipe[0]);
+	close_fd(&st->ready_pipe[0]);
+	close_fd(&st->ready_pipe[1]);
+}
+
+static int start_thread(struct thread_state *st, void *(*fn)(void *),
+			int cpu_a, int cpu_b)
+{
+	pthread_attr_t attr;
+	cpu_set_t mask;
+	char c;
+	int err;
+
+	memset(st, 0, sizeof(*st));
+	st->wake_pipe[0] = -1;
+	st->wake_pipe[1] = -1;
+	st->ready_pipe[0] = -1;
+	st->ready_pipe[1] = -1;
+
+	if (pipe(st->wake_pipe) || pipe(st->ready_pipe)) {
+		err = errno ?: EIO;
+		goto err_out;
+	}
+
+	CPU_ZERO(&mask);
+	CPU_SET(cpu_a, &mask);
+	if (cpu_b >= 0)
+		CPU_SET(cpu_b, &mask);
+
+	err = pthread_attr_init(&attr);
+	if (err)
+		goto err_out;
+	err = pthread_attr_setaffinity_np(&attr, sizeof(mask), &mask);
+	if (!err)
+		err = pthread_create(&st->thread, &attr, fn, st);
+	pthread_attr_destroy(&attr);
+	if (err)
+		goto err_out;
+	st->started = true;
+
+	if (read(st->ready_pipe[0], &c, 1) != 1) {
+		err = errno ?: EIO;
+		goto err_out;
+	}
+
+	return 0;
+
+err_out:
+	stop_thread(st);
+	return -err;
+}
+
+static bool wait_u32_eq(struct dispatch_kick *skel, const u32 *ptr,
+			u32 expected, u64 timeout_ms)
+{
+	u64 deadline = now_ns() + timeout_ms * 1000000ULL;
+
+	while (now_ns() < deadline) {
+		if (__atomic_load_n(ptr, __ATOMIC_ACQUIRE) == expected)
+			return true;
+		if (UEI_EXITED(skel, uei))
+			return false;
+		usleep(50);
+	}
+	return __atomic_load_n(ptr, __ATOMIC_ACQUIRE) == expected;
+}
+
+static int run_bpf_prog(struct bpf_program *prog)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+
+	return bpf_prog_test_run_opts(bpf_program__fd(prog), &opts);
+}
+
+static enum scx_test_status run_scenario(struct dispatch_kick_ctx *ctx,
+					 enum scenario_mode mode)
+{
+	struct dispatch_kick *skel = ctx->skel;
+	struct thread_state pull_st = {
+		.wake_pipe = { -1, -1 }, .ready_pipe = { -1, -1 },
+	};
+	struct thread_state victim_st = {
+		.wake_pipe = { -1, -1 }, .ready_pipe = { -1, -1 },
+	};
+	struct thread_state deq_st = {
+		.wake_pipe = { -1, -1 }, .ready_pipe = { -1, -1 },
+	};
+	struct scx_test_gated_worker spinner = { .pid = -1, .start_fd = -1 };
+	struct bpf_link *link = NULL;
+	enum scx_test_status status = SCX_TEST_FAIL;
+	bool need_spinner = mode != MODE_IDLE;
+	int victim_cpu = mode == MODE_WAIT ? ctx->kick_cpu : ctx->target_cpu;
+	u32 hits = 0, missed = 0;
+	int trial;
+	char c = 1;
+
+	if (start_thread(&pull_st, waiter_fn, ctx->target_cpu,
+			 ctx->pull_cpu)) {
+		SCX_ERR("Failed to start pull worker");
+		goto out;
+	}
+	if (start_thread(&victim_st, waiter_fn, victim_cpu, -1)) {
+		SCX_ERR("Failed to start victim worker");
+		goto out;
+	}
+	if (start_thread(&deq_st, deq_fn, ctx->pull_cpu, -1)) {
+		SCX_ERR("Failed to start dequeue worker");
+		goto out;
+	}
+	deq_st.pull_cpu = ctx->pull_cpu;
+	deq_st.pull_tid = pull_st.tid;
+	if (need_spinner) {
+		spinner = scx_test_spawn_gated_worker(ctx->target_cpu, false);
+		if (spinner.pid < 0) {
+			SCX_ERR("Failed to start spinner worker");
+			goto out;
+		}
+	}
+
+	skel->bss->pull_pid = pull_st.tid;
+	skel->bss->victim_pid = victim_st.tid;
+	skel->bss->spinner_pid = need_spinner ? spinner.pid : 0;
+	skel->bss->mode = mode;
+	skel->bss->trial_seq = 0;
+	skel->bss->arm_victim = 0;
+	skel->bss->pull_enqueued = 0;
+	skel->bss->deq_holding_rq = 0;
+	skel->bss->deq_released_by_ctrl = 0;
+	skel->bss->target_in_pull = 0;
+	skel->bss->victim_enqueued = 0;
+	skel->bss->wait_kicking = 0;
+	skel->bss->release_deq = 0;
+	skel->bss->spinner_running = 0;
+	skel->bss->victim_sleeping = 0;
+	skel->bss->pull_sleeping = 0;
+	skel->bss->victim_ran = 0;
+	skel->bss->spinner_refilled_ticks = 0;
+	skel->bss->wait_extra_dispatch = 0;
+	memset(&skel->data->uei, 0, sizeof(skel->data->uei));
+
+	link = bpf_map__attach_struct_ops(skel->maps.dispatch_kick_ops);
+	if (!link) {
+		SCX_ERR("Failed to attach dispatch_kick_ops");
+		goto out;
+	}
+
+	/*
+	 * Do one warm-up wake of each waiter with trial_seq == 0 so
+	 * ops.quiescent() confirms they are blocked in read() before trial 0.
+	 */
+	if (write(pull_st.wake_pipe[1], &c, 1) != 1 ||
+	    !wait_u32_eq(skel, &pull_st.ran, 1, WAIT_TIMEOUT_MS) ||
+	    !wait_u32_eq(skel, &skel->bss->pull_sleeping, 1, WAIT_TIMEOUT_MS)) {
+		SCX_ERR("%s: pull worker warm-up failed", mode_name(mode));
+		goto out;
+	}
+	if (write(victim_st.wake_pipe[1], &c, 1) != 1 ||
+	    !wait_u32_eq(skel, &victim_st.ran, 1, WAIT_TIMEOUT_MS) ||
+	    !wait_u32_eq(skel, &skel->bss->victim_sleeping, 1,
+			 WAIT_TIMEOUT_MS)) {
+		SCX_ERR("%s: victim worker warm-up failed", mode_name(mode));
+		goto out;
+	}
+
+	if (need_spinner) {
+		if (!scx_test_start_gated_worker(&spinner)) {
+			SCX_ERR("Failed to start spinner loop");
+			goto out;
+		}
+		if (!wait_u32_eq(skel, &skel->bss->spinner_running, 1,
+				 WAIT_TIMEOUT_MS)) {
+			SCX_ERR("Spinner did not start on CPU %d",
+				ctx->target_cpu);
+			goto out;
+		}
+	}
+
+	for (trial = 0; trial < NR_TRIALS; trial++) {
+		cpu_set_t both_mask;
+		u32 prev_pull_ran = __atomic_load_n(&pull_st.ran,
+						    __ATOMIC_ACQUIRE);
+		u32 prev_deq_ran = __atomic_load_n(&deq_st.ran,
+						   __ATOMIC_ACQUIRE);
+		u32 prev_victim_ran = __atomic_load_n(&victim_st.ran,
+						      __ATOMIC_ACQUIRE);
+		u32 seq = trial + 1;
+		u32 prev_refilled;
+		u64 t0 = 0, elapsed_ms = 0;
+		bool victim_ran = false;
+
+		if (!wait_u32_eq(skel, &skel->bss->pull_sleeping, 1,
+				 WAIT_TIMEOUT_MS) ||
+		    !wait_u32_eq(skel, &skel->bss->victim_sleeping, 1,
+				 WAIT_TIMEOUT_MS)) {
+			SCX_ERR("%s trial %d: workers did not sleep before trial",
+				mode_name(mode), trial);
+			goto out;
+		}
+		if (need_spinner &&
+		    !wait_u32_eq(skel, &skel->bss->spinner_running, 1,
+				 WAIT_TIMEOUT_MS)) {
+			SCX_ERR("%s trial %d: spinner not running on CPU %d",
+				mode_name(mode), trial, ctx->target_cpu);
+			goto out;
+		}
+
+		/* Restore pull_task's affinity to both CPUs for the next trial. */
+		CPU_ZERO(&both_mask);
+		CPU_SET(ctx->target_cpu, &both_mask);
+		CPU_SET(ctx->pull_cpu, &both_mask);
+		if (sched_setaffinity(pull_st.tid, sizeof(both_mask),
+				      &both_mask)) {
+			SCX_ERR("Failed to reset pull worker affinity (%d)",
+				errno);
+			goto out;
+		}
+
+		prev_refilled = __atomic_load_n(&skel->bss->spinner_refilled_ticks,
+						__ATOMIC_ACQUIRE);
+		__atomic_store_n(&skel->bss->trial_seq, seq, __ATOMIC_RELEASE);
+
+		/* Step 1: Queue pull_task in DSQ_PULL on pull_cpu. */
+		if (write(pull_st.wake_pipe[1], &c, 1) != 1) {
+			SCX_ERR("Failed to wake pull worker");
+			goto out;
+		}
+		if (!wait_u32_eq(skel, &skel->bss->pull_enqueued, seq,
+				 WAIT_TIMEOUT_MS)) {
+			SCX_ERR("%s trial %d: pull worker did not enqueue",
+				mode_name(mode), trial);
+			goto out;
+		}
+
+		/*
+		 * Step 2: Have the dequeue worker enter ops.dequeue(pull_task)
+		 * and hold pull_cpu's rq lock.
+		 */
+		if (write(deq_st.wake_pipe[1], &c, 1) != 1) {
+			SCX_ERR("Failed to wake dequeue worker");
+			goto out;
+		}
+		if (!wait_u32_eq(skel, &skel->bss->deq_holding_rq, seq,
+				 WAIT_TIMEOUT_MS)) {
+			SCX_ERR("%s trial %d: dequeue worker did not enter ops.dequeue",
+				mode_name(mode), trial);
+			goto out;
+		}
+
+		/* Step 3: Kick target_cpu into ops.dispatch() to pull DSQ_PULL. */
+		if (run_bpf_prog(skel->progs.kick_target)) {
+			SCX_ERR("%s trial %d: kick_target failed (%d)",
+				mode_name(mode), trial, errno);
+			goto out;
+		}
+		if (!wait_u32_eq(skel, &skel->bss->target_in_pull, seq,
+				 WAIT_TIMEOUT_MS)) {
+			__atomic_store_n(&skel->bss->release_deq, seq,
+					 __ATOMIC_RELEASE);
+			if (!wait_u32_eq(skel, &deq_st.ran, prev_deq_ran + 1,
+					 WAIT_TIMEOUT_MS) ||
+			    !wait_u32_eq(skel, &pull_st.ran, prev_pull_ran + 1,
+					 WAIT_TIMEOUT_MS)) {
+				SCX_ERR("%s trial %d: workers did not finish after pull timeout",
+					mode_name(mode), trial);
+				goto out;
+			}
+			missed++;
+			continue;
+		}
+
+		/*
+		 * Step 4 & 5: Wake victim_st so ops.enqueue() delivers the kick
+		 * while target_cpu has dropped its rq lock inside
+		 * consume_remote_task(), then release pull_cpu. In MODE_WAIT,
+		 * ops.enqueue() runs under kick_cpu's rq lock to queue
+		 * SCX_KICK_WAIT and arm wait_kicking atomically, and
+		 * ops.stopping() releases pull_cpu right before
+		 * kick_sync_wait_bal_cb() starts waiting.
+		 */
+		t0 = now_ns();
+		__atomic_store_n(&skel->bss->arm_victim, seq, __ATOMIC_RELEASE);
+		if (write(victim_st.wake_pipe[1], &c, 1) != 1) {
+			__atomic_store_n(&skel->bss->release_deq, seq,
+					 __ATOMIC_RELEASE);
+			SCX_ERR("Failed to wake victim worker");
+			goto out;
+		}
+		if (mode == MODE_WAIT) {
+			/*
+			 * If kick_one_cpu() did not queue a wait, nothing
+			 * forced a reschedule. Yield so the zeroed slice
+			 * switches kick_cpu to victim_pid and ops.stopping()
+			 * releases pull_cpu.
+			 */
+			sched_yield();
+			elapsed_ms = (now_ns() - t0) / 1000000ULL;
+		} else {
+			__atomic_store_n(&skel->bss->release_deq, seq,
+					 __ATOMIC_RELEASE);
+		}
+
+		if (mode != MODE_WAIT)
+			victim_ran = wait_u32_eq(skel, &skel->bss->victim_ran,
+						 seq, WAIT_TIMEOUT_MS);
+
+		if (UEI_EXITED(skel, uei)) {
+			SCX_ERR("Scheduler exited (kind=%llu code=%lld msg='%s')",
+				(unsigned long long)skel->data->uei.kind,
+				(long long)skel->data->uei.exit_code,
+				skel->data->uei.msg);
+			goto out;
+		}
+
+		if (mode != MODE_WAIT) {
+			u32 refilled_ticks =
+				__atomic_load_n(&skel->bss->spinner_refilled_ticks,
+						__ATOMIC_ACQUIRE) -
+				prev_refilled;
+
+			if (!victim_ran) {
+				SCX_ERR("%s trial %d: victim stranded (enq=%u)",
+					mode_name(mode), trial,
+					__atomic_load_n(&skel->bss->victim_enqueued,
+							__ATOMIC_ACQUIRE) == seq);
+				goto out;
+			}
+
+			if (need_spinner && refilled_ticks) {
+				SCX_ERR("%s trial %d: spinner ticked %u time(s) after kick",
+					mode_name(mode), trial, refilled_ticks);
+				goto out;
+			}
+		}
+
+		if (!wait_u32_eq(skel, &deq_st.ran, prev_deq_ran + 1,
+				 WAIT_TIMEOUT_MS) ||
+		    !wait_u32_eq(skel, &pull_st.ran, prev_pull_ran + 1,
+				 WAIT_TIMEOUT_MS) ||
+		    !wait_u32_eq(skel, &victim_st.ran, prev_victim_ran + 1,
+				 WAIT_TIMEOUT_MS)) {
+			SCX_ERR("%s trial %d: workers did not finish trial",
+				mode_name(mode), trial);
+			goto out;
+		}
+
+		if (__atomic_load_n(&skel->bss->deq_released_by_ctrl,
+				    __ATOMIC_ACQUIRE) != seq) {
+			missed++;
+			continue;
+		}
+
+		hits++;
+
+		if (mode == MODE_WAIT) {
+			if (elapsed_ms >= WAIT_STALL_THRESH_MS) {
+				SCX_ERR("SCX_KICK_WAIT trial %d: waiter stalled %llu ms",
+					trial, (unsigned long long)elapsed_ms);
+				goto out;
+			}
+			if (__atomic_load_n(&skel->bss->wait_extra_dispatch,
+					    __ATOMIC_ACQUIRE) == seq) {
+				SCX_ERR("SCX_KICK_WAIT trial %d: spinner slice cleared",
+					trial);
+				goto out;
+			}
+		}
+	}
+
+	if (hits < NR_TRIALS / 2) {
+		SCX_ERR("%s: too few race-window hits (%u/%d, missed=%u)",
+			mode_name(mode), hits, NR_TRIALS, missed);
+		goto out;
+	}
+
+	status = SCX_TEST_PASS;
+out:
+	__atomic_store_n(&skel->bss->release_deq, ~0U, __ATOMIC_RELEASE);
+	if (link)
+		bpf_link__destroy(link);
+	scx_test_stop_gated_worker(&spinner);
+	stop_thread(&deq_st);
+	stop_thread(&victim_st);
+	stop_thread(&pull_st);
+	return status;
+}
+
+static enum scx_test_status setup(void **ctx_ptr)
+{
+	struct dispatch_kick_ctx *ctx;
+	cpu_set_t mask;
+	int cpus[3];
+	int nr_cpus = 0, cpu;
+
+	ctx = calloc(1, sizeof(*ctx));
+	SCX_FAIL_IF(!ctx, "Failed to allocate context");
+
+	if (sched_getaffinity(0, sizeof(ctx->orig_mask), &ctx->orig_mask)) {
+		free(ctx);
+		SCX_FAIL("Failed to get affinity (%d)", errno);
+	}
+
+	for (cpu = 0; cpu < CPU_SETSIZE && nr_cpus < 3; cpu++) {
+		if (CPU_ISSET(cpu, &ctx->orig_mask))
+			cpus[nr_cpus++] = cpu;
+	}
+
+	if (nr_cpus < 3) {
+		printf("SKIP: three allowed CPUs are required\n");
+		free(ctx);
+		return SCX_TEST_SKIP;
+	}
+
+	ctx->kick_cpu = cpus[0];
+	ctx->pull_cpu = cpus[1];
+	ctx->target_cpu = cpus[2];
+
+	CPU_ZERO(&mask);
+	CPU_SET(ctx->kick_cpu, &mask);
+	if (sched_setaffinity(0, sizeof(mask), &mask)) {
+		int kick_cpu = ctx->kick_cpu;
+
+		free(ctx);
+		SCX_FAIL("Failed to pin controller to CPU %d (%d)",
+			 kick_cpu, errno);
+	}
+
+	ctx->skel = SCX_OPS_OPEN(dispatch_kick_ops, dispatch_kick);
+	if (!ctx->skel) {
+		sched_setaffinity(0, sizeof(ctx->orig_mask), &ctx->orig_mask);
+		free(ctx);
+		SCX_FAIL("Failed to open dispatch_kick skel");
+	}
+
+	SCX_OPS_LOAD(ctx->skel, dispatch_kick_ops, dispatch_kick, uei);
+
+	ctx->skel->bss->target_cpu = ctx->target_cpu;
+	ctx->skel->bss->pull_cpu = ctx->pull_cpu;
+	ctx->skel->bss->kick_cpu = ctx->kick_cpu;
+
+	*ctx_ptr = ctx;
+	return SCX_TEST_PASS;
+}
+
+static enum scx_test_status run(void *ctx_ptr)
+{
+	struct dispatch_kick_ctx *ctx = ctx_ptr;
+	enum scenario_mode mode;
+	enum scx_test_status status;
+
+	for (mode = MODE_IDLE; mode <= MODE_WAIT; mode++) {
+		status = run_scenario(ctx, mode);
+		if (status != SCX_TEST_PASS)
+			return status;
+	}
+
+	return SCX_TEST_PASS;
+}
+
+static void cleanup(void *ctx_ptr)
+{
+	struct dispatch_kick_ctx *ctx = ctx_ptr;
+
+	if (ctx->skel)
+		dispatch_kick__destroy(ctx->skel);
+	sched_setaffinity(0, sizeof(ctx->orig_mask), &ctx->orig_mask);
+	free(ctx);
+}
+
+static struct scx_test dispatch_kick = {
+	.name = "dispatch_kick",
+	.description = "Verify kicks arriving during dispatch_one() are not lost",
+	.setup = setup,
+	.run = run,
+	.cleanup = cleanup,
+};
+
+REGISTER_SCX_TEST(&dispatch_kick)
-- 
2.56.1.987.g2ec0ab4260-goog

