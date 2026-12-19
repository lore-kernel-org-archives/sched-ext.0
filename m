Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670172;
	b=QGBw1NTbdk+XVTdO6W3S0wcLc2fyl4VkMuGDGZDN6Aag7ndLgNllCm/xk0zp4M6NR2eA
	 SOl3yfFJDBEQpJAhDPQWSG9XhimTglMFs4roSQP/ZNKQEh5xqpr3X//h6QhwNoCGeXgOc
	 2MneSvhv8W/C3blSlLnynJswxO2Kb7tOa5XjVdPmc7qocqTAiSRP6qpAkyP1WnLA7BGBt
	 pSa+MU4n3tD7WRuavJKP8A1rOtlrLw9NycVq9+qaXvWLclMKLCj5C66e3WNoPPpCdZGWh
	 ZRmOPQcJL6DUEOOnjkwGHCyeWvBNVubvCvLazF8YmazXj6m3zBXUqGbeCqFCZSjU/GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670172;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dijMf4yoXsQJ+Nv78mbyqteVBBoZrwpOx1THwd9JNbQ=;
	b=1q94ZhMb0Vv+5eIGMpIBg9AWo0uDtMVBV4FjxtqIfHLobwYW6rYutpoIdme/i+XakekF
	 3CjiJlBLcJTof9mLYGpMOm66Ico4snN4R7rBGUDAsCJzpuc8Hx1yolv/Az5y3S2JSBeDQ
	 WLigBE+JG6J4mXtIBJfzO4mQj3zOW0NpDSDnRb2/w3c1prKz5/0mxQGvSg5Q7lb/jqyhV
	 hZ2++vkbSCrBg8F4mhyhwDdQEpZgrQ8UyKJO+soTy7PhMVUHAhanej/pHaedSFLJWlLZF
	 jUuwfbg/1+otIWoO7dtNT/pdN0iF0QT6NZIjmtuLDUj8w//AV3im0pwaUUoqRD5O2Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lgoXks88;
	arc=none smtp.remote-ip=91.218.175.154
Received: from mta0.migadu.com (out-154.mta0.migadu.com [91.218.175.154])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6F8606A32F
	for <sched-ext@lists.linux.dev>; Sat, 19 Dec 2026 08:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE6F8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lgoXks88
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=+X46X4wopqhQKAIXPCQV+1ljpF92veGCNZVbJsSy9K8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797670169; v=1; x=1798274969;
 b=lgoXks88V6Bvgi9PKMQEPat+kTdz/O6wZc8VL7RELvuP7ts8uIF6HvzI6YrNWs/XagmanT2r
 qMpY3Q3RnIWFsDIGNWyu/MZ5tRcbDjHs9VsCbpaw6OKndUzlmBnYaGXii3/QTXTJuNgSB7Sz0pp
 +FQXB3ALLa8bdk5aGOvFksII=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 2a8321362311379a;
	Sat, 19 Dec 2026 08:49:29 +0000
X-Mizu-Trace-ID: 2a8321362311379a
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
Subject: [PATCH sched_ext/for-7.5 2/2] selftests/sched_ext: Fix select_cpu_dfl idle check
Date: Sat, 19 Dec 2026 16:49:08 +0800
Message-ID: <20261219084908.48108-2-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261219084636.47800-1-cheng-yang.chou@linux.dev>
References: <20261219084636.47800-1-cheng-yang.chou@linux.dev>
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

Check that fewer tasks reach ops.enqueue() than were woken up instead,
as the default ops.select_cpu() skips it when it finds an idle CPU. An
exiting scheduler skips it too, so also check that the scheduler is
still alive.

Spread the wakeups so that some of them find an idle CPU. Skip the test
on a single CPU, where ops.select_cpu() isn't called.

Fixes: a5db7817af78 ("sched_ext: Add selftests")
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 .../selftests/sched_ext/select_cpu_dfl.bpf.c  | 36 +++++++++++++------
 .../selftests/sched_ext/select_cpu_dfl.c      | 17 +++++++--
 2 files changed, 41 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/sched_ext/select_cpu_dfl.bpf.c b/tools/testing/selftests/sched_ext/select_cpu_dfl.bpf.c
index 13d0f5be788d..bbf4c5c80729 100644
--- a/tools/testing/selftests/sched_ext/select_cpu_dfl.bpf.c
+++ b/tools/testing/selftests/sched_ext/select_cpu_dfl.bpf.c
@@ -12,29 +12,45 @@
 
 char _license[] SEC("license") = "GPL";
 
-bool saw_local = false;
+UEI_DEFINE(uei);
 
-static bool task_is_test(const struct task_struct *p)
+u64 nr_wakeups, nr_enqueued;
+
+/* All tests run in the runner binary */
+static bool is_test_wakeup(const struct task_struct *p, u64 enq_flags)
 {
-	return !bpf_strncmp(p->comm, 9, "select_cpu");
+	return (enq_flags & SCX_ENQ_WAKEUP) &&
+		!bpf_strncmp(p->comm, 7, "runner");
 }
 
-void BPF_STRUCT_OPS(select_cpu_dfl_enqueue, struct task_struct *p,
+void BPF_STRUCT_OPS(select_cpu_dfl_runnable, struct task_struct *p,
 		    u64 enq_flags)
 {
-	const struct cpumask *idle_mask = scx_bpf_get_idle_cpumask();
+	if (is_test_wakeup(p, enq_flags))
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
+	if (is_test_wakeup(p, enq_flags))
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
index 7e342c0cec65..e5fb64296fa3 100644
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
@@ -49,6 +51,14 @@ static enum scx_test_status run(void *ctx)
 	struct select_cpu_dfl_ctx *tctx = ctx;
 	pid_t pids[NUM_CHILDREN];
 	int i, status, nforked = 0;
+	cpu_set_t cpus;
+
+	/* ops.select_cpu() isn't called for tasks that can only use one CPU */
+	if (!sched_getaffinity(0, sizeof(cpus), &cpus) &&
+	    CPU_COUNT(&cpus) < 2) {
+		fprintf(stderr, "SKIP: needs at least 2 CPUs\n");
+		return SCX_TEST_SKIP;
+	}
 
 	tctx->link = bpf_map__attach_struct_ops(tctx->skel->maps.select_cpu_dfl_ops);
 	SCX_FAIL_IF(!tctx->link, "Failed to attach scheduler");
@@ -56,7 +66,8 @@ static enum scx_test_status run(void *ctx)
 	for (i = 0; i < NUM_CHILDREN; i++) {
 		pids[i] = fork();
 		if (pids[i] == 0) {
-			sleep(1);
+			/* Spread the wakeups so that some find an idle CPU */
+			usleep(i * 1000);
 			exit(0);
 		}
 		if (pids[i] > 0)
@@ -71,7 +82,9 @@ static enum scx_test_status run(void *ctx)
 	}
 
 	SCX_GT(nforked, 0);
-	SCX_ASSERT(!tctx->skel->bss->saw_local);
+	/* A scheduler that exits skips ops.enqueue() too */
+	SCX_ASSERT_ALIVE(tctx->skel, uei);
+	SCX_GT(tctx->skel->bss->nr_wakeups, tctx->skel->bss->nr_enqueued);
 
 	return SCX_TEST_PASS;
 }
-- 
2.56.0

