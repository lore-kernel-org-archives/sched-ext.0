Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955959;
	b=pSptGlGYc1PAXPXl7wXV2soy151+u29nQdKho3K3M038a0KISa8QDj2W25/6fEeLPl4O
	 mXVR2ktAYq7mxeYBCrergmT9WSN+VYB3g8DLeD69WVijAbYVknSZOailBEsu5AIxlSYKN
	 2zmv+RZMCrHUgbfR9L9u1gjOa404VWbj1JZ++wfibKNRgs0XGrFoGSo9I+pHn9XTH9jk7
	 PgBw51aW+mPw5z+DyoBqQLccUkgdSa5ScQfNYzHDMwGTSTvV0O68Lc0J/Uu+FODKTkWjf
	 HZOkf5ZC0wB3h0ryd7aKF8MeN21pOj5cirxX/3+wuCtDivA3x/4e+M66y5mOmOZa3dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955959;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Rov5B3DUo6zB57Wwjz4JbAXaFdskHmHzW5D2ZGFTRAw=;
	b=kmd+yku1vecljg+OdT88vt6GT8BH/gFz4TQyi5oeZZhfINsB+wFWiDuC1oNXGUBCG3j7
	 ZfpcT7U0O06X2gtx5Lh28icPKdTAK+xKpIuLWyz+ACX2duZRHyBh26xsthby0bQxpPC2T
	 9WgBWq3oynf1RO72j3uDyku4p7kSpyMV88HynmHdP/a7jvpysUHVUYGrNTvfmHuzN2Qcl
	 SXZr99T7V9ErLQxZICmzouUdQtKG4MVGUV8LP3S5894SUTBPFghqzUBT6fPAAaMflyVjF
	 StX3N56S80DdHSRiy249bruLt0H/P5k+/5N37lV7pfs7HKLX94EcHxf+ziYCv9AmrZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UlnKgf7h;
	arc=none smtp.remote-ip=91.218.175.207
Received: from mta0.migadu.com (out-207.mta0.migadu.com [91.218.175.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC032606A336
	for <sched-ext@lists.linux.dev>; Tue, 22 Dec 2026 16:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC032606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UlnKgf7h
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=5LsPSQXetrkb2euR5q37GlWfztDRCmkxuHh6E0kU6gI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797955955; v=1; x=1798560755;
 b=UlnKgf7hCaqLBiTDYgyFUl+FybvgvitfAo1CFRUqWBVJdOeCjChwP7YkOT0HwE6z38MpBQbb
 u94rTgh7+v+9aFrQ3O9gIUzrz6vaMqdqhvaPFS3dp3q6wkYLuWAh1Ptch1kmNiTRETuqcH2lnXO
 zSayZWHYyOTFLHWS2Ef4/vi8=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 6af557d0574a3e2b;
	Tue, 22 Dec 2026 16:12:35 +0000
X-Mizu-Trace-ID: 6af557d0574a3e2b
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
Subject: [PATCH v2 sched_ext/for-7.6] selftests/sched_ext: Fix select_cpu_dfl idle check
Date: Wed, 23 Dec 2026 00:11:50 +0800
Message-ID: <20261222161223.19160-1-cheng-yang.chou@linux.dev>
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

select_cpu_dfl fails if one of its tasks reaches ops.enqueue() while its
CPU is idle. It expects the tasks to be named "select_cpu", but we
typically run the tests with "./runner -t", so they are named "runner".
No task ever matches, so the check has never failed since the test was
added.

Fixing the name isn't enough. A CPU can become idle between
ops.select_cpu() and ops.enqueue(), which would fail the test on a
working kernel.

Check that fewer children reach ops.enqueue() than were woken up
instead, as the default ops.select_cpu() skips it when it finds an idle
CPU. Don't count the runner, whose sync wakeups from exiting children
can find an idle CPU even if the main search is broken. An exiting
scheduler skips ops.enqueue() too, so also check that the scheduler only
exits when the test detaches it.

Spread the wakeups so that some of them find an idle CPU. Skip the test
on a single CPU, where ops.select_cpu() isn't called.

Fixes: a5db7817af78 ("sched_ext: Add selftests")
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
Changes in v2:
- Drop the patch that removed select_cpu_dispatch_bad_dsq, which isn't
  a duplicate. (Sashiko)
- Detach the scheduler before checking its exit kind, so that the test
  can't pass when the scheduler exits late. (Sashiko)
- Count only the children, as the runner's own wakeups could hide that
  no child finds an idle CPU.
- Link to v1:
  https://lore.kernel.org/all/20261219084636.47800-1-cheng-yang.chou@linux.dev/

 .../selftests/sched_ext/select_cpu_dfl.bpf.c  | 40 ++++++++++++++-----
 .../selftests/sched_ext/select_cpu_dfl.c      | 28 ++++++++++++-
 2 files changed, 56 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/sched_ext/select_cpu_dfl.bpf.c b/tools/testing/selftests/sched_ext/select_cpu_dfl.bpf.c
index 13d0f5be788d..b038c0e36f9b 100644
--- a/tools/testing/selftests/sched_ext/select_cpu_dfl.bpf.c
+++ b/tools/testing/selftests/sched_ext/select_cpu_dfl.bpf.c
@@ -12,29 +12,49 @@
 
 char _license[] SEC("license") = "GPL";
 
-bool saw_local = false;
+UEI_DEFINE(uei);
 
-static bool task_is_test(const struct task_struct *p)
+s32 runner_pid;		/* set by userspace */
+u64 nr_wakeups, nr_enqueued;
+
+/*
+ * Count only the children. The runner is woken up by their exits, and such sync
+ * wakeups can find an idle CPU without the main search.
+ */
+static bool is_child_wakeup(const struct task_struct *p, u64 enq_flags)
 {
-	return !bpf_strncmp(p->comm, 9, "select_cpu");
+	return (enq_flags & SCX_ENQ_WAKEUP) &&
+		p->real_parent->tgid == runner_pid;
 }
 
-void BPF_STRUCT_OPS(select_cpu_dfl_enqueue, struct task_struct *p,
+void BPF_STRUCT_OPS(select_cpu_dfl_runnable, struct task_struct *p,
 		    u64 enq_flags)
 {
-	const struct cpumask *idle_mask = scx_bpf_get_idle_cpumask();
+	if (is_child_wakeup(p, enq_flags))
+		__sync_fetch_and_add(&nr_wakeups, 1);
+}
 
-	if (task_is_test(p) &&
-	    bpf_cpumask_test_cpu(scx_bpf_task_cpu(p), idle_mask)) {
-		saw_local = true;
-	}
-	scx_bpf_put_idle_cpumask(idle_mask);
+void BPF_STRUCT_OPS(select_cpu_dfl_enqueue, struct task_struct *p,
+		    u64 enq_flags)
+{
+	if (is_child_wakeup(p, enq_flags))
+		__sync_fetch_and_add(&nr_enqueued, 1);
 
 	scx_bpf_dsq_insert(p, SCX_DSQ_GLOBAL, SCX_SLICE_DFL, enq_flags);
 }
 
+void BPF_STRUCT_OPS(select_cpu_dfl_exit, struct scx_exit_info *ei)
+{
+	UEI_RECORD(uei, ei);
+}
+
 SEC(".struct_ops.link")
 struct sched_ext_ops select_cpu_dfl_ops = {
+	.runnable		= (void *) select_cpu_dfl_runnable,
 	.enqueue		= (void *) select_cpu_dfl_enqueue,
+	.exit			= (void *) select_cpu_dfl_exit,
+	/* Only a direct dispatch should skip ops.enqueue() */
+	.flags			= SCX_OPS_ENQ_EXITING |
+				  SCX_OPS_ENQ_MIGRATION_DISABLED,
 	.name			= "select_cpu_dfl",
 };
diff --git a/tools/testing/selftests/sched_ext/select_cpu_dfl.c b/tools/testing/selftests/sched_ext/select_cpu_dfl.c
index 7e342c0cec65..8da3687912c1 100644
--- a/tools/testing/selftests/sched_ext/select_cpu_dfl.c
+++ b/tools/testing/selftests/sched_ext/select_cpu_dfl.c
@@ -4,7 +4,9 @@
  * Copyright (c) 2023 David Vernet <dvernet@meta.com>
  * Copyright (c) 2023 Tejun Heo <tj@kernel.org>
  */
+#define _GNU_SOURCE
 #include <bpf/bpf.h>
+#include <sched.h>
 #include <scx/common.h>
 #include <stdlib.h>
 #include <sys/wait.h>
@@ -49,14 +51,25 @@ static enum scx_test_status run(void *ctx)
 	struct select_cpu_dfl_ctx *tctx = ctx;
 	pid_t pids[NUM_CHILDREN];
 	int i, status, nforked = 0;
+	u64 nr_wakeups, nr_enqueued;
+	cpu_set_t cpus;
+
+	/* ops.select_cpu() isn't called for tasks that can only use one CPU */
+	if (!sched_getaffinity(0, sizeof(cpus), &cpus) &&
+	    CPU_COUNT(&cpus) < 2) {
+		fprintf(stderr, "SKIP: needs at least 2 CPUs\n");
+		return SCX_TEST_SKIP;
+	}
 
+	tctx->skel->bss->runner_pid = getpid();
 	tctx->link = bpf_map__attach_struct_ops(tctx->skel->maps.select_cpu_dfl_ops);
 	SCX_FAIL_IF(!tctx->link, "Failed to attach scheduler");
 
 	for (i = 0; i < NUM_CHILDREN; i++) {
 		pids[i] = fork();
 		if (pids[i] == 0) {
-			sleep(1);
+			/* Spread the wakeups so that some find an idle CPU */
+			usleep(i * 1000);
 			exit(0);
 		}
 		if (pids[i] > 0)
@@ -71,7 +84,18 @@ static enum scx_test_status run(void *ctx)
 	}
 
 	SCX_GT(nforked, 0);
-	SCX_ASSERT(!tctx->skel->bss->saw_local);
+
+	/*
+	 * An exiting scheduler skips ops.enqueue() too. Read the counters
+	 * before detaching, and check that it didn't exit before that.
+	 */
+	nr_wakeups = tctx->skel->bss->nr_wakeups;
+	nr_enqueued = tctx->skel->bss->nr_enqueued;
+	bpf_link__destroy(tctx->link);
+	tctx->link = NULL;
+
+	SCX_EQ(tctx->skel->data->uei.kind, EXIT_KIND(SCX_EXIT_UNREG));
+	SCX_GT(nr_wakeups, nr_enqueued);
 
 	return SCX_TEST_PASS;
 }

base-commit: e2cd15e0e8b3b3bbfc5feccf6487ab5766482302
-- 
2.56.0

