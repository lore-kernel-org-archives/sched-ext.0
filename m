Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835041;
	b=2g9GooYyR0I9AFhkpylgWYit/nbHVkz1Tr8yCabROZjpeDXns61R5wYrv9ZLYwDcSKtV
	 KKPq3vOssCJ6DoUb+QiYvTsyQkq1x/NyTIme7xx1nq3hGm6BdpLA3H3h1NOTPkfxUq3S1
	 eAme3jioH+3aeCpP3tGgP8jDgQYLQXENOE9A3ohfV9aT2THXI18PmJt0OjAvpvM/mTOxk
	 kzWl/zZfXU9HXAxLfu0tJ3uI0dRjTzfsJ60tlbveg4wvAgDSDY0rDp0JT3eONL2Si028j
	 bDZsY/xmd2plh1h9TG9RFv6/t2qkyC7m9vrZaC3TFmo1YqB7f6jZ4tV2f8/DsoZLO6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NYaM9XizRcMjIP1lGesGhZ+2SauQ8BvVH7AABnGs460=;
	b=DREe6iyQ06TC2rfKiQaeSczBHZlyfMWjPGIuVILO8IjUIszFnP7UQTz34XtBSQCBOpgs
	 kyB6txmSraNCcf0h8XDRqaijajX8CCPdHGTHPtf+9Rt14+2fRfZ5ZqlIO7H7nkVd1+bmn
	 YHekG3yGg1sKMovIU1WA2P+V3El9mj31mELKFAJakdcrhxeZi5JXbiC/q40msnsFgn0L4
	 KaaIxSK3u3TJXST/yS2pQAOcaJBP8lQfrjCcbkbQvXXLzfK1A5Ndz0cvFsln687brnNIW
	 H1AlFNrO80UXsWC6kxF6O8LM2lXUyAQJNy0yRXIA8g4WFYKJZkj5SrDENqqvVKXOvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VDU4pJwi;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD57460A3827
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 16:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD57460A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VDU4pJwi
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c526d54addaso80472966b.0
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 08:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835038; x=1797439838; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYaM9XizRcMjIP1lGesGhZ+2SauQ8BvVH7AABnGs460=;
        b=VDU4pJwiwG6aDsTWvmNwmJmmdVVphdsY27ylys+YOrglkgJGywwjj67OxpEYn6QeAZ
         8z1bx9oVJt/XuqhNMXEoVaJ/xbFbSTKxp268PFmHhgaM1LVBZstP7jxwbYUB3D0MkTDC
         WNflfqA6AoPK+WDPhkgIMVLu2RB0n0hzJLDszwoTyBbCTuh527IjFTeL/xuaJjUWkzA6
         r9ul0UtEnIw2wta17iSiOSLkx/bHqJECeuJNJTzmVBsBxPgoumu8NGs++OIrIbH/051v
         Taa/mcZ+2+/reeAZi2Xh1TrLBDKbdlFrK8MnVH6xaghkf23NukMYs0mlqPElY4FVWpQE
         LD5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835038; x=1797439838;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYaM9XizRcMjIP1lGesGhZ+2SauQ8BvVH7AABnGs460=;
        b=lZpZzqdbo/cSnVK1lH2Db/vIu2cqJZvm0hX40piW95qJF/Xl3Iw0LmVYUfcJ/rxRyb
         WOBzkDcvQ1ExYIYMQ4IrtvRydhOGObv7gWhLzBvS8qFGcZZbBGQQheqRXDH0o9m1Sail
         cOWrv7XdFH4YJxbkKwJH/xU2R/0TA/4Ft0G6xB5eenVLL8kw3sXa7uCQBsMJzpj/bgYX
         sEn9hXP3irnimfFyo1DUwAmdTswfHBqFEssuzuHkoBg25OnDlRh2atZkaBB9pdXptexS
         HCADJO8RP4CUtMU2FsT0UYltiCS0zeH047cmIWvVesZYepGg0qBD1FxOyQEGR6ZokcXO
         hsoA==
X-Forwarded-Encrypted: i=1; AL+hErGdimY8K2LJFmmBcQJdiexZj6zcszl+Pm+DnxDmrYCygSAE86b4dB/CauhBcJHwKvaj1lei1cWoF6M=@lists.linux.dev
X-Gm-Message-State: AB4q+uFspO+F6arHCLpy62grDaHi0hb8y7BZa13pazpOUjzov0A4rrr3
	m2NUogR+WDu6V2F2JRduN7UuKzyayvdREcwDRfxnhOJXial3rdN9S5FJgmyp4IBydeC306sxq7H
	wyn4Kr243r+IOWw==
X-Received: from ejbox5.prod.google.com ([2002:a17:907:1005:b0:c3f:cc01:4b71])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:60cc:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c55965d256cmr261214166b.42.1796835038044;
 Wed, 09 Dec 2026 08:50:38 -0800 (PST)
Date: Wed,  9 Dec 2026 16:50:32 +0000
In-Reply-To: <20261209164840.1867875-1-jpiecuch@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209164840.1867875-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209164840.1867875-6-jpiecuch@google.com>
Subject: [RFC PATCH v2 5/5] selftests/sched_ext: Add immed_strand test
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, Peter Zijlstra <peterz@infradead.org>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add a test which strands an SCX_ENQ_IMMED task behind a higher class task
that takes the CPU without going through wakeup_preempt_scx().

Under core scheduling, an IMMED task gets forced idle by an RT task with a
different cookie running on the SMT sibling. The forced idle pick resets
rq->next_class to idle with the IMMED task still on the local DSQ. An RT
task sharing the sibling's cookie then moves onto the forced idle CPU,
goes through wakeup_preempt_idle() and wins the pick.

The scheduler runs in partial mode and always inserts the test task into
its local DSQ with SCX_ENQ_IMMED. When the task gets reenqueued, it's
parked and moved back with IMMED on the next dispatch. The time the IMMED
task spends on the local DSQ while a higher class task runs is tracked
through ops.running(), the reenqueue and the sched_switch tracepoint,
which the test waits for after the RT task exits. The test requires the
scheduler to stay alive, the RT task to be picked with the IMMED task
queued and the IMMED task never to wait for more than 5ms.

The test doesn't cover the other ways a higher class task can take the
CPU without wakeup_preempt_scx(): DL replenishment, RT group unthrottling
and the ext dl_server running out of budget reschedule the CPU right away
and only strand IMMED tasks when racing with an insertion, while CFS
bandwidth unthrottling requires CONFIG_CFS_BANDWIDTH.

Enable CONFIG_SCHED_CORE in the selftest config, as the test relies on
core-sched forced idle. It is skipped without SMT siblings or core
scheduling.

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 tools/testing/selftests/sched_ext/config      |   1 +
 .../selftests/sched_ext/immed_strand.bpf.c    | 188 +++++++
 .../selftests/sched_ext/immed_strand.c        | 476 ++++++++++++++++++
 4 files changed, 666 insertions(+)
 create mode 100644 tools/testing/selftests/sched_ext/immed_strand.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/immed_strand.c

diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/selftests/sched_ext/Makefile
index 44083f1c6596..ea96a95c1737 100644
--- a/tools/testing/selftests/sched_ext/Makefile
+++ b/tools/testing/selftests/sched_ext/Makefile
@@ -179,6 +179,7 @@ auto-test-targets :=			\
 	enq_select_cpu			\
 	exit				\
 	hotplug				\
+	immed_strand			\
 	init_enable_count		\
 	kick				\
 	maximal				\
diff --git a/tools/testing/selftests/sched_ext/config b/tools/testing/selftests/sched_ext/config
index 8173f9170ffe..97f0195bbee9 100644
--- a/tools/testing/selftests/sched_ext/config
+++ b/tools/testing/selftests/sched_ext/config
@@ -3,6 +3,7 @@ CONFIG_CGROUPS=y
 CONFIG_CGROUP_SCHED=y
 CONFIG_CPUSETS=y
 CONFIG_EXT_GROUP_SCHED=y
+CONFIG_SCHED_CORE=y
 CONFIG_BPF=y
 CONFIG_BPF_SYSCALL=y
 CONFIG_DEBUG_INFO=y
diff --git a/tools/testing/selftests/sched_ext/immed_strand.bpf.c b/tools/testing/selftests/sched_ext/immed_strand.bpf.c
new file mode 100644
index 000000000000..323d179e4ed7
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/immed_strand.bpf.c
@@ -0,0 +1,188 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Detect %SCX_ENQ_IMMED tasks left behind on a local DSQ while a higher class
+ * task runs on the CPU.
+ *
+ * The scheduler runs in partial mode so that only the test's SCHED_EXT tasks
+ * are affected. The task identified by immed_pid is always inserted into its
+ * local DSQ with %SCX_ENQ_IMMED. When it gets reenqueued, it's parked on
+ * PARK_DSQ and moved back with %SCX_ENQ_IMMED the next time test_cpu
+ * dispatches.
+ *
+ * The sched_switch tracepoint records when test_cpu starts running a higher
+ * class task and counts a hazard when rt_pid starts with the IMMED task on the
+ * local DSQ. If the IMMED task stays there for more than strand_thresh_ns while
+ * a higher class task runs, it got stranded. This is accounted when either the
+ * IMMED task leaves the local DSQ or the higher class task is switched out,
+ * whichever comes first.
+ *
+ * Copyright (c) 2026 Google LLC.
+ */
+
+#include <scx/common.bpf.h>
+
+char _license[] SEC("license") = "GPL";
+
+#define SCHED_EXT	7
+#define MAX_RT_PRIO	100
+#define PARK_DSQ	0
+
+/* set by userspace */
+const volatile s32 test_cpu = -1;
+const volatile u64 strand_thresh_ns = 5 * 1000 * 1000;
+s32 immed_pid;		/* inserted into the local DSQ with IMMED */
+s32 rt_pid;		/* RT task taking over the forced idle test_cpu */
+
+/* immed_pid has been on test_cpu's local DSQ with IMMED since */
+u64 immed_since;
+/* test_cpu has been running a higher class task since */
+u64 higher_since;
+/* rt_pid has exited and was switched out, its run has been accounted */
+u32 rt_exited;
+
+u64 nr_immed_inserts;
+u64 nr_immed_reenqs;
+u64 nr_hazards;
+u64 nr_strands;
+u64 max_strand_ns;
+
+UEI_DEFINE(uei);
+
+static bool is_higher(struct task_struct *p)
+{
+	return p->pid && (p->policy != SCHED_EXT || p->prio < MAX_RT_PRIO);
+}
+
+/*
+ * Account how long the IMMED task sat on the local DSQ while a higher class
+ * task ran. Called when either ends. Everything runs under test_cpu's rq lock.
+ */
+static void account_strand(u64 now)
+{
+	u64 since = immed_since, dur;
+
+	if (!since || !higher_since)
+		return;
+	if (since < higher_since)
+		since = higher_since;
+	if (now <= since)
+		return;
+
+	dur = now - since;
+	if (dur > strand_thresh_ns)
+		__sync_fetch_and_add(&nr_strands, 1);
+	if (dur > max_strand_ns)
+		max_strand_ns = dur;
+}
+
+s32 BPF_STRUCT_OPS(immed_strand_select_cpu, struct task_struct *p,
+		   s32 prev_cpu, u64 wake_flags)
+{
+	/* no direct dispatch, every enqueue goes through ops.enqueue() */
+	return prev_cpu;
+}
+
+void BPF_STRUCT_OPS(immed_strand_enqueue, struct task_struct *p, u64 enq_flags)
+{
+	if (p->pid != immed_pid || scx_bpf_task_cpu(p) != test_cpu) {
+		scx_bpf_dsq_insert(p, SCX_DSQ_GLOBAL, SCX_SLICE_DFL, enq_flags);
+		return;
+	}
+
+	if (enq_flags & SCX_ENQ_REENQ) {
+		account_strand(bpf_ktime_get_ns());
+		immed_since = 0;
+		__sync_fetch_and_add(&nr_immed_reenqs, 1);
+		scx_bpf_dsq_insert(p, PARK_DSQ, SCX_SLICE_DFL, enq_flags);
+		return;
+	}
+
+	/* cleared by ops.running() or by the reenqueue */
+	immed_since = bpf_ktime_get_ns();
+	__sync_fetch_and_add(&nr_immed_inserts, 1);
+	scx_bpf_dsq_insert(p, SCX_DSQ_LOCAL, SCX_SLICE_DFL,
+			   enq_flags | SCX_ENQ_IMMED);
+}
+
+void BPF_STRUCT_OPS(immed_strand_dispatch, s32 cpu, struct task_struct *prev)
+{
+	if (cpu != test_cpu)
+		return;
+
+	/*
+	 * Only immed_pid is ever parked. If the IMMED insertion gets rejected,
+	 * the reenqueue is deferred and clears immed_since afterwards.
+	 */
+	if (scx_bpf_dsq_move_to_local(PARK_DSQ, SCX_ENQ_IMMED)) {
+		immed_since = bpf_ktime_get_ns();
+		__sync_fetch_and_add(&nr_immed_inserts, 1);
+	}
+}
+
+void BPF_STRUCT_OPS(immed_strand_running, struct task_struct *p)
+{
+	/*
+	 * This runs from the pick, before the sched_switch tracepoint for the
+	 * outgoing higher class task.
+	 */
+	if (p->pid == immed_pid && scx_bpf_task_cpu(p) == test_cpu) {
+		account_strand(bpf_ktime_get_ns());
+		immed_since = 0;
+	}
+}
+
+s32 BPF_STRUCT_OPS_SLEEPABLE(immed_strand_init)
+{
+	return scx_bpf_create_dsq(PARK_DSQ, -1);
+}
+
+void BPF_STRUCT_OPS(immed_strand_exit, struct scx_exit_info *ei)
+{
+	UEI_RECORD(uei, ei);
+}
+
+SEC("tp_btf/sched_switch")
+int BPF_PROG(immed_strand_sched_switch, bool preempt, struct task_struct *prev,
+	     struct task_struct *next, unsigned int prev_state)
+{
+	u64 now;
+
+	if (bpf_get_smp_processor_id() != test_cpu)
+		return 0;
+
+	now = bpf_ktime_get_ns();
+
+	if (higher_since) {
+		account_strand(now);
+		higher_since = 0;
+	}
+
+	/*
+	 * waitpid() can return before the exiting rt_pid gets switched out.
+	 * Let userspace wait for the accounting above. The cmpxchg is fully
+	 * ordered, so the counters are visible once rt_exited is.
+	 */
+	if (prev->pid == rt_pid && prev->exit_state)
+		__sync_val_compare_and_swap(&rt_exited, 0, 1);
+
+	if (is_higher(next)) {
+		higher_since = now;
+		if (immed_since && next->pid == rt_pid)
+			__sync_fetch_and_add(&nr_hazards, 1);
+	}
+
+	return 0;
+}
+
+SEC(".struct_ops.link")
+struct sched_ext_ops immed_strand_ops = {
+	.select_cpu		= (void *)immed_strand_select_cpu,
+	.enqueue		= (void *)immed_strand_enqueue,
+	.dispatch		= (void *)immed_strand_dispatch,
+	.running		= (void *)immed_strand_running,
+	.init			= (void *)immed_strand_init,
+	.exit			= (void *)immed_strand_exit,
+	.flags			= SCX_OPS_SWITCH_PARTIAL,
+	.name			= "immed_strand",
+	.timeout_ms		= 10000,
+};
diff --git a/tools/testing/selftests/sched_ext/immed_strand.c b/tools/testing/selftests/sched_ext/immed_strand.c
new file mode 100644
index 000000000000..ac98b5800200
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/immed_strand.c
@@ -0,0 +1,476 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Verify that %SCX_ENQ_IMMED tasks don't get stranded on a local DSQ when a
+ * higher class task takes the CPU without going through wakeup_preempt_scx().
+ *
+ * Under core scheduling, an IMMED task gets forced idle by an RT task with a
+ * different cookie running on the SMT sibling. The forced idle pick resets
+ * rq->next_class to idle with the IMMED task still on the local DSQ. An RT task
+ * sharing the sibling's cookie then wakes up on the forced idle CPU, goes
+ * through wakeup_preempt_idle() and wins the pick. The IMMED task must get
+ * reenqueued instead of waiting for the RT task.
+ *
+ * Copyright (c) 2026 Google LLC.
+ */
+#define _GNU_SOURCE
+#include <bpf/bpf.h>
+#include <errno.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/prctl.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+#include <scx/common.h>
+#include "immed_strand.bpf.skel.h"
+#include "scx_test.h"
+#include "util.h"
+
+#ifndef SCHED_EXT
+#define SCHED_EXT			7
+#endif
+#ifndef PR_SCHED_CORE
+#define PR_SCHED_CORE			62
+#endif
+#ifndef PR_SCHED_CORE_CREATE
+#define PR_SCHED_CORE_CREATE		1
+#endif
+#ifndef PR_SCHED_CORE_SHARE_FROM
+#define PR_SCHED_CORE_SHARE_FROM	3
+#endif
+#ifndef PR_SCHED_CORE_SCOPE_THREAD
+#define PR_SCHED_CORE_SCOPE_THREAD	0
+#endif
+
+#define NR_TASKS	3
+
+struct strand_ctx {
+	struct immed_strand *skel;
+	struct bpf_link *link;
+	cpu_set_t orig_mask;
+	int test_cpu;
+	int sib_cpu;		/* test_cpu's SMT sibling */
+	pid_t pids[NR_TASKS];
+};
+
+/*
+ * What a forked task does once released. It shares @cookie_from's core cookie
+ * if set, switches to @policy and moves to @cpu in that order so that it
+ * doesn't get forced idle on @cpu before it's done setting up. @period_us == 0
+ * means spin until killed. Otherwise, sleep for @period_us - @run_us and spin
+ * for @run_us in a loop for @duration_ms.
+ */
+struct task_spec {
+	int cpu;
+	int policy;
+	int prio;
+	pid_t cookie_from;
+	__u64 period_us;
+	__u64 run_us;
+	__u64 duration_ms;
+};
+
+static __u64 now_ns(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return ts.tv_sec * 1000000000ULL + ts.tv_nsec;
+}
+
+static void spin_us(__u64 us)
+{
+	__u64 end = now_ns() + us * 1000;
+
+	while (now_ns() < end)
+		;
+}
+
+static int pin_to_cpu(pid_t pid, int cpu)
+{
+	cpu_set_t mask;
+
+	CPU_ZERO(&mask);
+	CPU_SET(cpu, &mask);
+	return sched_setaffinity(pid, sizeof(mask), &mask);
+}
+
+static bool cpu_is_online(int cpu)
+{
+	char path[64];
+
+	snprintf(path, sizeof(path), "/sys/devices/system/cpu/cpu%d", cpu);
+	if (access(path, F_OK))
+		return false;
+
+	/* CPUs which can't be offlined don't have the file */
+	snprintf(path, sizeof(path), "/sys/devices/system/cpu/cpu%d/online", cpu);
+	if (access(path, F_OK))
+		return true;
+
+	return file_read_long(path) > 0;
+}
+
+static bool parse_cpulist(const char *buf, cpu_set_t *mask)
+{
+	const char *p = buf;
+
+	CPU_ZERO(mask);
+	while (*p) {
+		char *end;
+		unsigned long lo, hi, c;
+
+		lo = strtoul(p, &end, 10);
+		if (end == p)
+			return false;
+		hi = lo;
+		if (*end == '-') {
+			p = end + 1;
+			hi = strtoul(p, &end, 10);
+			if (end == p || hi < lo)
+				return false;
+		}
+		for (c = lo; c <= hi && c < CPU_SETSIZE; c++)
+			CPU_SET(c, mask);
+		if (*end == ',')
+			p = end + 1;
+		else
+			break;
+	}
+	return CPU_COUNT(mask) > 0;
+}
+
+static bool find_siblings(int cpu, int sib[2], cpu_set_t *core_mask,
+			  const cpu_set_t *allowed)
+{
+	char path[128], buf[256];
+	FILE *f;
+	int c, found = 0;
+
+	snprintf(path, sizeof(path),
+		 "/sys/devices/system/cpu/cpu%d/topology/thread_siblings_list", cpu);
+	f = fopen(path, "r");
+	if (!f)
+		return false;
+	if (!fgets(buf, sizeof(buf), f) || !parse_cpulist(buf, core_mask)) {
+		fclose(f);
+		return false;
+	}
+	fclose(f);
+
+	for (c = 0; c < CPU_SETSIZE && found < 2; c++) {
+		if (CPU_ISSET(c, core_mask) && CPU_ISSET(c, allowed) &&
+		    cpu_is_online(c))
+			sib[found++] = c;
+	}
+	return found == 2;
+}
+
+static int core_cookie_create(pid_t pid)
+{
+	return prctl(PR_SCHED_CORE, PR_SCHED_CORE_CREATE, pid,
+		     PR_SCHED_CORE_SCOPE_THREAD, 0);
+}
+
+static void task_body(const struct task_spec *spec)
+{
+	__u64 end;
+
+	if (!spec->period_us) {
+		while (true)
+			spin_us(1000);
+	}
+
+	end = now_ns() + spec->duration_ms * 1000000ULL;
+	while (now_ns() < end) {
+		if (spec->period_us > spec->run_us)
+			usleep(spec->period_us - spec->run_us);
+		spin_us(spec->run_us);
+	}
+}
+
+/*
+ * Fork a task according to @spec. The child blocks until start_task() so that
+ * the caller can set things up for it first. If @ready_fd is set, wait_ready()
+ * on it returns once the child runs on @spec->cpu. Returns the child's pid or
+ * -1.
+ */
+static pid_t fork_task(const struct task_spec *spec, int *go_fd, int *ready_fd)
+{
+	struct sched_param param = { .sched_priority = spec->prio };
+	int fds[2], rfds[2] = { -1, -1 };
+	pid_t pid;
+	char c = 1;
+
+	if (pipe(fds))
+		return -1;
+	if (ready_fd && pipe(rfds)) {
+		close(fds[0]);
+		close(fds[1]);
+		return -1;
+	}
+
+	pid = fork();
+	if (pid < 0) {
+		close(fds[0]);
+		close(fds[1]);
+		if (ready_fd) {
+			close(rfds[0]);
+			close(rfds[1]);
+		}
+		return -1;
+	}
+
+	if (!pid) {
+		close(fds[1]);
+		if (ready_fd)
+			close(rfds[0]);
+		if (read(fds[0], &c, 1) != 1)
+			exit(EXIT_FAILURE);
+		close(fds[0]);
+		if (spec->cookie_from &&
+		    prctl(PR_SCHED_CORE, PR_SCHED_CORE_SHARE_FROM,
+			  spec->cookie_from, PR_SCHED_CORE_SCOPE_THREAD, 0))
+			exit(EXIT_FAILURE);
+		if (spec->policy != SCHED_OTHER &&
+		    sched_setscheduler(0, spec->policy, &param))
+			exit(EXIT_FAILURE);
+		if (pin_to_cpu(0, spec->cpu))
+			exit(EXIT_FAILURE);
+		if (ready_fd) {
+			if (write(rfds[1], &c, 1) != 1)
+				exit(EXIT_FAILURE);
+			close(rfds[1]);
+		}
+		task_body(spec);
+		exit(EXIT_SUCCESS);
+	}
+
+	close(fds[0]);
+	*go_fd = fds[1];
+	if (ready_fd) {
+		close(rfds[1]);
+		*ready_fd = rfds[0];
+	}
+	return pid;
+}
+
+static void start_task(int go_fd)
+{
+	char c = 1;
+
+	if (write(go_fd, &c, 1) != 1)
+		perror("write");
+	close(go_fd);
+}
+
+/* returns false if the task exited before getting to its CPU */
+static bool wait_ready(int ready_fd)
+{
+	char c;
+	bool ready = read(ready_fd, &c, 1) == 1;
+
+	close(ready_fd);
+	return ready;
+}
+
+static bool wait_task(pid_t *pid)
+{
+	int status;
+
+	if (waitpid(*pid, &status, 0) != *pid)
+		return false;
+	*pid = -1;
+	return WIFEXITED(status) && WEXITSTATUS(status) == EXIT_SUCCESS;
+}
+
+static void kill_task(pid_t *pid)
+{
+	if (*pid <= 0)
+		return;
+	kill(*pid, SIGKILL);
+	waitpid(*pid, NULL, 0);
+	*pid = -1;
+}
+
+static void cleanup(void *arg)
+{
+	struct strand_ctx *ctx = arg;
+	int i;
+
+	for (i = 0; i < NR_TASKS; i++)
+		kill_task(&ctx->pids[i]);
+	bpf_link__destroy(ctx->link);
+	immed_strand__destroy(ctx->skel);
+	sched_setaffinity(0, sizeof(ctx->orig_mask), &ctx->orig_mask);
+	free(ctx);
+}
+
+static enum scx_test_status setup(void **ctxp)
+{
+	int nr_cpus = libbpf_num_possible_cpus(), cpu, sib[2], i;
+	cpu_set_t orig_mask, core_mask;
+	struct strand_ctx *ctx;
+
+	if (sched_getaffinity(0, sizeof(orig_mask), &orig_mask))
+		SCX_FAIL("Failed to get initial CPU affinity");
+
+	if (nr_cpus > CPU_SETSIZE)
+		nr_cpus = CPU_SETSIZE;
+
+	/* prefer the highest allowed pair of siblings, away from CPU 0 */
+	for (cpu = nr_cpus - 1; cpu >= 0; cpu--) {
+		if (CPU_ISSET(cpu, &orig_mask) && cpu_is_online(cpu) &&
+		    find_siblings(cpu, sib, &core_mask, &orig_mask))
+			break;
+	}
+	if (cpu < 0) {
+		fprintf(stderr, "No allowed online SMT siblings\n");
+		return SCX_TEST_SKIP;
+	}
+
+	/* the test itself runs outside of the core */
+	for (cpu = 0; cpu < nr_cpus; cpu++) {
+		if (CPU_ISSET(cpu, &orig_mask) && !CPU_ISSET(cpu, &core_mask) &&
+		    cpu_is_online(cpu))
+			break;
+	}
+	if (cpu == nr_cpus) {
+		fprintf(stderr, "No allowed online CPU outside of the SMT siblings\n");
+		return SCX_TEST_SKIP;
+	}
+
+	ctx = calloc(1, sizeof(*ctx));
+	SCX_FAIL_IF(!ctx, "Failed to allocate");
+	ctx->orig_mask = orig_mask;
+	ctx->sib_cpu = sib[0];
+	ctx->test_cpu = sib[1];
+	for (i = 0; i < NR_TASKS; i++)
+		ctx->pids[i] = -1;
+
+	if (pin_to_cpu(0, cpu)) {
+		free(ctx);
+		SCX_FAIL("Failed to pin to CPU %d", cpu);
+	}
+
+	ctx->skel = SCX_OPS_OPEN(immed_strand_ops, immed_strand);
+	ctx->skel->rodata->test_cpu = ctx->test_cpu;
+	SCX_OPS_LOAD(ctx->skel, immed_strand_ops, immed_strand, uei);
+
+	*ctxp = ctx;
+	return SCX_TEST_PASS;
+}
+
+static enum scx_test_status run(void *arg)
+{
+	struct strand_ctx *ctx = arg;
+	struct immed_strand__bss *bss = ctx->skel->bss;
+	struct task_spec rt_hog_spec = {
+		.cpu = ctx->sib_cpu, .policy = SCHED_FIFO, .prio = 10,
+	};
+	struct task_spec immed_spec = {
+		.cpu = ctx->test_cpu, .policy = SCHED_EXT,
+		.period_us = 10000, .run_us = 1000, .duration_ms = 10000,
+	};
+	struct task_spec rt_spec = {
+		.cpu = ctx->test_cpu, .policy = SCHED_FIFO, .prio = 10,
+		.period_us = 100000, .run_us = 100000, .duration_ms = 200,
+	};
+	__u64 deadline, now, since, hazards;
+	int go_fd, ready_fd;
+
+	bpf_map__set_autoattach(ctx->skel->maps.immed_strand_ops, false);
+	SCX_FAIL_IF(immed_strand__attach(ctx->skel), "Failed to attach tracepoint");
+	ctx->link = bpf_map__attach_struct_ops(ctx->skel->maps.immed_strand_ops);
+	SCX_FAIL_IF(!ctx->link, "Failed to attach scheduler");
+
+	fprintf(stderr, "immed_strand: siblings %d,%d\n", ctx->sib_cpu, ctx->test_cpu);
+
+	/* an RT hog with cookie A on the sibling */
+	ctx->pids[0] = fork_task(&rt_hog_spec, &go_fd, &ready_fd);
+	SCX_FAIL_IF(ctx->pids[0] < 0, "Failed to fork");
+	if (core_cookie_create(ctx->pids[0])) {
+		int err = errno;
+
+		close(go_fd);
+		close(ready_fd);
+		if (err == EINVAL || err == ENODEV) {
+			fprintf(stderr, "Core scheduling not supported (%d)\n", err);
+			return SCX_TEST_SKIP;
+		}
+		SCX_FAIL("Failed to create core cookie (%d)", err);
+	}
+	start_task(go_fd);
+	/* if the IMMED task ran before the hog, it would get parked */
+	SCX_FAIL_IF(!wait_ready(ready_fd), "RT hog failed");
+
+	/* an IMMED task with cookie B, forced idle on test_cpu */
+	ctx->pids[1] = fork_task(&immed_spec, &go_fd, NULL);
+	SCX_FAIL_IF(ctx->pids[1] < 0, "Failed to fork");
+	if (core_cookie_create(ctx->pids[1])) {
+		close(go_fd);
+		SCX_FAIL("Failed to create core cookie (%d)", errno);
+	}
+	bss->immed_pid = ctx->pids[1];
+	start_task(go_fd);
+
+	/* wait for the IMMED task to sit on test_cpu's local DSQ */
+	deadline = now_ns() + 2000000000ULL;
+	while (true) {
+		since = bss->immed_since;
+		now = now_ns();
+		/* bpf_ktime_get_ns() may be slightly ahead of now_ns() */
+		if (since && now > since && now - since > 100000000ULL)
+			break;
+		SCX_FAIL_IF(now > deadline,
+			    "IMMED task didn't get forced idle on CPU %d",
+			    ctx->test_cpu);
+		usleep(10000);
+	}
+
+	/* an RT task with cookie A waking up on test_cpu */
+	hazards = bss->nr_hazards;
+	rt_spec.cookie_from = ctx->pids[0];
+	ctx->pids[2] = fork_task(&rt_spec, &go_fd, NULL);
+	SCX_FAIL_IF(ctx->pids[2] < 0, "Failed to fork");
+	bss->rt_pid = ctx->pids[2];
+	start_task(go_fd);
+	SCX_FAIL_IF(!wait_task(&ctx->pids[2]), "RT task failed");
+
+	/* the strand is accounted when the exited RT task gets switched out */
+	deadline = now_ns() + 1000000000ULL;
+	while (!__atomic_load_n(&bss->rt_exited, __ATOMIC_ACQUIRE)) {
+		SCX_FAIL_IF(now_ns() > deadline,
+			    "RT task didn't get switched out on CPU %d",
+			    ctx->test_cpu);
+		usleep(1000);
+	}
+
+	fprintf(stderr,
+		"immed_strand: CPU %d: inserts=%llu reenqs=%llu hazards=%llu strands=%llu max=%lluus\n",
+		ctx->test_cpu,
+		(unsigned long long)bss->nr_immed_inserts,
+		(unsigned long long)bss->nr_immed_reenqs,
+		(unsigned long long)bss->nr_hazards,
+		(unsigned long long)bss->nr_strands,
+		(unsigned long long)bss->max_strand_ns / 1000);
+
+	/* check scheduler liveness first so an exit doesn't mask failures */
+	SCX_ASSERT_ALIVE(ctx->skel, uei);
+	/* the RT task must have been picked with the IMMED task queued */
+	SCX_GT(bss->nr_hazards, hazards);
+	SCX_EQ(bss->nr_strands, 0);
+	return SCX_TEST_PASS;
+}
+
+struct scx_test immed_strand = {
+	.name = "immed_strand",
+	.description = "Verify IMMED tasks reenqueue when RT takes a forced idle CPU",
+	.setup = setup,
+	.run = run,
+	.cleanup = cleanup,
+};
+REGISTER_SCX_TEST(&immed_strand)
-- 
2.56.1.987.g2ec0ab4260-goog

