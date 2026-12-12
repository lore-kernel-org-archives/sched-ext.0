Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039891;
	b=XDEViWubgQOfDitr+TTL8nMqcIAl7IvZGws5Tq/pRQt/ioiTu/V+T8ja+cr2xP2/GK83
	 M00K4Le76MLtBeZx4UON2lE560UENd4evdo/2nFgPMvQcJe9wRHRbgOEUXAzLqg+Pm/0P
	 /SnVfv7+iupxuSJzs4l6l1JqB3k1Ri+Y7cddY7Vm4ah3z2FQm3fXe6RzM0f5E9GBxBqX5
	 Hur07KY6nFZjkPtoOZnFTxfxzafoTx4z3KLt0OzFTj3oq56tewVtzSJjzZfp3hHr74Gqt
	 qh87aRXywWyPaE8xCZ3PPEbcPQxiskuIR6bxqc5+DD2cBHi2pNAEzmMNzPYBxqKfMgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039891;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IQ1Zrtw0ow30QEk7CtBbIweIRvP482XifDJUIIdvwo8=;
	b=Oo4kRN9l2JCk1IkC42w2OWp2IDNyg2WLqXuaJjJY2TYa1xb5JTO1H1AsD7SRTfNoKdX0
	 aKhGHMq8+HbZNl/cYKeQS1td1g9SYbEA4Vsyq7OLILslWKKrc2lxS7kjPWE/6keXiYTfk
	 XcXOKbbtxKHi+WQz9bkbNbdPLZQnbOcJzWxTZ2MfRcGoPpGxImVMufWQpTiHQHFtIC8aB
	 L0S6ZqTCsOrvgh8XlipTza7pdghz7f0/vQsorw19P46ap66GfRJ51fxgWwa8pVLkb5lZ8
	 eTcQTYtMrYlIqoU0NWEBCTNs8egCDLI50SjkEftj9In/LMkVdvhvm4FmvECMoJikcRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=U4agMf5O;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B996D606A31A
	for <sched-ext@lists.linux.dev>; Sat, 12 Dec 2026 01:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B996D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=U4agMf5O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=IQ1Zrtw0ow30QEk7CtBbIweIRvP482XifDJUIIdvwo8=;
	t=1797039890; x=2112399890; b=U4agMf5OMreULzQqX34EpM5Mlwc3gmlzg4p5b7HWJsTeNnk
	MO++fc2wlorli/6sXYZot36sdigQqx8lne3UQwJu8jMVOJxOxBj1rD/hpwJL/I483d3Lew7xEclf5
	M5n0M0y1Y+DnjbylSBytSXwGlVVZtKhjvdvuVPqgvh+oNPPL6jqL0ODCTnzOdFwovxhS+26cY7KxJ
	eh9FotR8v7WpLasxj9hT7PjSS1wXZm1+Wcsap3sw8fvE9t3qZyi3qb6XDOzmSJKehLi22OOopiZ5s
	4rZv6pgEYUs6+DsDxnp0H8CbQMqiKAgGh4qjJK0VdEEPJm06CqB9TJXszRK1FecA==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xcCAI-000000056Jr-2u5Y;
	Sat, 12 Dec 2026 02:44:47 +0100
From: Changwoo Min <changwoo@igalia.com>
To: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com
Cc: david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>,
	kernel-dev@igalia.com,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 6/7] selftests/sched_ext: Test p->scx.bpf_priv across class changes
Date: Sat, 12 Dec 2026 10:44:05 +0900
Message-ID: <20261212014406.2730744-7-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212014406.2730744-1-changwoo@igalia.com>
References: <20261212014406.2730744-1-changwoo@igalia.com>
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

Under a partial-switch scheduler that stages p->scx.bpf_priv from
ops.init_task() and sets it from ops.enable(), ops.disable() and
ops.exit_task(), move the test task through SCHED_EXT, SCHED_OTHER and
SCHED_EXT again, then unload the scheduler. After each step, a syscall
program reads the value and sets its own with no lock held. Before the
first switch, the value staged when the scheduler loaded must already be
there, as the scheduler owns the task even off SCHED_EXT. The value must
survive the class changes, and after the unload it must be cleared.

The task also forks while on SCHED_EXT. The child must start with the
value its own ops.init_task() staged.

Reviewed-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/task_bpf_priv.bpf.c   | 163 +++++++++++++
 .../selftests/sched_ext/task_bpf_priv.c       | 220 ++++++++++++++++++
 3 files changed, 384 insertions(+)
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.c

diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/selftests/sched_ext/Makefile
index 4413f327eddf..055eb3c8fe8d 100644
--- a/tools/testing/selftests/sched_ext/Makefile
+++ b/tools/testing/selftests/sched_ext/Makefile
@@ -201,6 +201,7 @@ auto-test-targets :=			\
 	sched_id			\
 	sub_caps_kfunc			\
 	sub_core_caps			\
+	task_bpf_priv			\
 	test_example			\
 	total_bw			\
 	unlocked_kfunc			\
diff --git a/tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c b/tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c
new file mode 100644
index 000000000000..e03b0a2b3b7b
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c
@@ -0,0 +1,163 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * A BPF program for testing p->scx.bpf_priv.
+ *
+ * Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+ * Author: Changwoo Min <changwoo@igalia.com>
+ */
+#include <scx/common.bpf.h>
+
+char _license[] SEC("license") = "GPL";
+
+UEI_DEFINE(uei); /* Error handling */
+
+/*
+ * The value every op stores. It doesn't carry the task's pid, which user space
+ * sees in its own PID namespace while p->pid is in the initial one.
+ */
+#define PRIV_MAGIC	0x5c7da7a05c7da7a0ULL
+/* The value ops.init_task() stages */
+#define INIT_MAGIC	0x5c7d1a175c7d1a17ULL
+
+/*
+ * Results of ops.init_task(): calls, those that found a value, those that
+ * failed to stage one
+ */
+u64 nr_init, nr_init_nonzero, nr_init_set_fail;
+
+/*
+ * Results of ops.enable(): calls, those that found no value, those that found
+ * the value ops.init_task() staged, those that failed to set one
+ */
+u64 nr_enable, nr_enable_zero, nr_enable_init, nr_enable_set_fail;
+
+/* The test task's tgid, set by set_target() */
+s32 target_tgid;
+
+/* The test task's child's tgid, set on its fork and cleared once it exits */
+s32 child_tgid;
+
+/*
+ * Whether @p is the test task or its child. p->real_parent may be freed by the
+ * time ops.exit_task() runs for a reaped task.
+ */
+static bool is_target(struct task_struct *p)
+{
+	return p->tgid == target_tgid || (child_tgid && p->tgid == child_tgid);
+}
+
+/* Results of ops.disable() and ops.exit_task() */
+u64 nr_disable, nr_disable_set_fail, nr_exit, nr_exit_zero, nr_exit_set_fail;
+
+/* The value probe() stores, set by user space */
+u64 probe_val;
+
+/* Results of the last probe() run, overwritten by every run */
+u64 probe_priv;
+bool probe_set_ret;
+
+/*
+ * @p isn't on this scheduler yet, and the value set here is staged until it
+ * switches over: when the scheduler loads for the test task, and on its fork
+ * for the child.
+ */
+s32 BPF_STRUCT_OPS(task_bpf_priv_init_task, struct task_struct *p,
+		   struct scx_init_task_args *args)
+{
+	struct task_struct *cur = bpf_get_current_task_btf();
+
+	/* The target's fork, with @p the child */
+	if (cur != p && cur->tgid == target_tgid)
+		child_tgid = p->tgid;
+
+	if (!is_target(p))
+		return 0;
+
+	__sync_fetch_and_add(&nr_init, 1);
+	if (p->scx.bpf_priv)
+		__sync_fetch_and_add(&nr_init_nonzero, 1);
+	if (!scx_bpf_task_set_priv(p, INIT_MAGIC))
+		__sync_fetch_and_add(&nr_init_set_fail, 1);
+	return 0;
+}
+
+void BPF_STRUCT_OPS(task_bpf_priv_enable, struct task_struct *p)
+{
+	if (!is_target(p))
+		return;
+
+	__sync_fetch_and_add(&nr_enable, 1);
+	if (!p->scx.bpf_priv)
+		__sync_fetch_and_add(&nr_enable_zero, 1);
+	if (p->scx.bpf_priv == INIT_MAGIC)
+		__sync_fetch_and_add(&nr_enable_init, 1);
+	if (!scx_bpf_task_set_priv(p, PRIV_MAGIC))
+		__sync_fetch_and_add(&nr_enable_set_fail, 1);
+}
+
+void BPF_STRUCT_OPS(task_bpf_priv_disable, struct task_struct *p)
+{
+	if (!is_target(p))
+		return;
+
+	__sync_fetch_and_add(&nr_disable, 1);
+	if (!scx_bpf_task_set_priv(p, PRIV_MAGIC))
+		__sync_fetch_and_add(&nr_disable_set_fail, 1);
+}
+
+void BPF_STRUCT_OPS(task_bpf_priv_exit_task, struct task_struct *p,
+		    struct scx_exit_task_args *args)
+{
+	if (!is_target(p))
+		return;
+
+	/* @p is still on this scheduler, so the value is still there */
+	__sync_fetch_and_add(&nr_exit, 1);
+	if (!p->scx.bpf_priv)
+		__sync_fetch_and_add(&nr_exit_zero, 1);
+	if (!scx_bpf_task_set_priv(p, PRIV_MAGIC))
+		__sync_fetch_and_add(&nr_exit_set_fail, 1);
+
+	/* The child is gone, and its PID may be reused */
+	if (p->tgid == child_tgid)
+		child_tgid = 0;
+}
+
+void BPF_STRUCT_OPS(task_bpf_priv_exit, struct scx_exit_info *ei)
+{
+	UEI_RECORD(uei, ei);
+}
+
+/* Record the calling task, the test task, as the target */
+SEC("syscall")
+int set_target(void *ctx)
+{
+	target_tgid = bpf_get_current_task_btf()->tgid;
+	return 0;
+}
+
+/*
+ * Read the calling task's value, then set it to probe_val with no lock held.
+ * Only BPF_PROG_TEST_RUN from the test runs this program, synchronously in the
+ * test task, so the current task is the task under test.
+ */
+SEC("syscall")
+int probe(void *ctx)
+{
+	struct task_struct *p = bpf_get_current_task_btf();
+
+	probe_priv = p->scx.bpf_priv;
+	probe_set_ret = scx_bpf_task_set_priv(p, probe_val);
+	return 0;
+}
+
+SEC(".struct_ops.link")
+struct sched_ext_ops task_bpf_priv_ops = {
+	.init_task		= (void *)task_bpf_priv_init_task,
+	.enable			= (void *)task_bpf_priv_enable,
+	.disable		= (void *)task_bpf_priv_disable,
+	.exit_task		= (void *)task_bpf_priv_exit_task,
+	.exit			= (void *)task_bpf_priv_exit,
+	.flags			= SCX_OPS_SWITCH_PARTIAL,
+	.name			= "task_bpf_priv",
+};
diff --git a/tools/testing/selftests/sched_ext/task_bpf_priv.c b/tools/testing/selftests/sched_ext/task_bpf_priv.c
new file mode 100644
index 000000000000..2a590692513d
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/task_bpf_priv.c
@@ -0,0 +1,220 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test for p->scx.bpf_priv across class changes, fork and unload.
+ *
+ * Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+ * Author: Changwoo Min <changwoo@igalia.com>
+ */
+#include <bpf/bpf.h>
+#include <sched.h>
+#include <scx/common.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include "task_bpf_priv.bpf.skel.h"
+#include "scx_test.h"
+#include "util.h"
+
+#define SCHED_EXT	7
+/* Must match task_bpf_priv.bpf.c */
+#define PRIV_MAGIC	0x5c7da7a05c7da7a0ULL
+#define INIT_MAGIC	0x5c7d1a175c7d1a17ULL
+#define PROBE_VAL	0x9a0be9a0be9a0be0ULL
+
+/* Read this task's value, then set it to PROBE_VAL with no lock held */
+static int probe(struct task_bpf_priv *skel)
+{
+	skel->bss->probe_val = PROBE_VAL;
+	return scx_test_run_prog(skel->progs.probe);
+}
+
+static enum scx_test_status steps(struct task_bpf_priv *skel,
+				  struct bpf_link **link)
+{
+	int status;
+	pid_t pid;
+
+	/*
+	 * ops.enable(), ops.disable() and ops.exit_task() store PRIV_MAGIC in
+	 * this task's value. Each probe() reads the value and then replaces it
+	 * with PROBE_VAL. So a read of PRIV_MAGIC shows one of those ops stored
+	 * it since the last probe(), and a read of PROBE_VAL shows none did.
+	 */
+
+	/*
+	 * Step 0: The scheduler owns this task since it loaded, although the
+	 * task isn't on SCHED_EXT yet. The value ops.init_task() staged then
+	 * must be there, and probe() must be able to replace it.
+	 */
+	SCX_FAIL_IF(probe(skel), "Failed to run probe()");
+	SCX_EQ(skel->bss->probe_priv, INIT_MAGIC);
+	SCX_EQ(skel->bss->probe_set_ret, true);
+
+	/* Step 1: Switch this task to SCHED_EXT */
+	SCX_FAIL_IF(scx_test_set_policy(SCHED_EXT),
+		    "Failed to switch to SCHED_EXT");
+
+	/*
+	 * %SCX_OPS_SWITCH_PARTIAL takes only SCHED_EXT tasks. Switching makes
+	 * ops.enable() set the value. probe() must read it back and replace it.
+	 */
+	SCX_FAIL_IF(probe(skel), "Failed to run probe()");
+	SCX_EQ(skel->bss->probe_priv, PRIV_MAGIC);
+	SCX_EQ(skel->bss->probe_set_ret, true);
+
+	/* Step 2: Fork a child on SCHED_EXT */
+	pid = fork();
+	SCX_FAIL_IF(pid < 0, "Failed to fork");
+	if (pid == 0)
+		_exit(0);
+	SCX_FAIL_IF(waitpid(pid, &status, 0) != pid,
+		    "Failed to wait for the child");
+	SCX_FAIL_IF(!WIFEXITED(status) || WEXITSTATUS(status),
+		    "The child failed");
+
+	/*
+	 * The child must start with the value its own ops.init_task() staged,
+	 * not this task's, which ops.enable() checks. This task's value must be
+	 * unchanged, so probe() must read its own earlier store.
+	 */
+	SCX_FAIL_IF(probe(skel), "Failed to run probe()");
+	SCX_EQ(skel->bss->probe_priv, PROBE_VAL);
+	SCX_EQ(skel->bss->probe_set_ret, true);
+
+	/* Step 3: Switch this task to SCHED_OTHER */
+	SCX_FAIL_IF(scx_test_set_policy(SCHED_OTHER),
+		    "Failed to switch to SCHED_OTHER");
+
+	/*
+	 * %SCX_OPS_SWITCH_PARTIAL leaves SCHED_OTHER tasks on the fair class.
+	 * The task stays on the scheduler, so the value ops.disable() set
+	 * survives, and probe() can still set it.
+	 */
+	SCX_FAIL_IF(probe(skel), "Failed to run probe()");
+	SCX_EQ(skel->bss->probe_priv, PRIV_MAGIC);
+	SCX_EQ(skel->bss->probe_set_ret, true);
+
+	/*
+	 * Step 4: Switch this task back to SCHED_EXT. ops.enable() finds the
+	 * value probe() set and sets its own.
+	 */
+	SCX_FAIL_IF(scx_test_set_policy(SCHED_EXT),
+		    "Failed to switch to SCHED_EXT");
+	SCX_FAIL_IF(probe(skel), "Failed to run probe()");
+	SCX_EQ(skel->bss->probe_priv, PRIV_MAGIC);
+	SCX_EQ(skel->bss->probe_set_ret, true);
+
+	/* Step 5: Unload the scheduler */
+	SCX_ASSERT_ALIVE(skel, uei);
+	bpf_link__destroy(*link);
+	*link = NULL;
+
+	/*
+	 * The scheduler must exit by unregistration, not by an error. The task
+	 * left the scheduler, so the kernel cleared the value after
+	 * ops.exit_task(), and probe() must read 0 and fail to set it.
+	 */
+	SCX_EQ(skel->data->uei.kind, EXIT_KIND(SCX_EXIT_UNREG));
+	SCX_FAIL_IF(probe(skel), "Failed to run probe()");
+	SCX_EQ(skel->bss->probe_priv, 0);
+	SCX_EQ(skel->bss->probe_set_ret, false);
+
+	/*
+	 * ops.init_task() ran for this task when the scheduler loaded and for
+	 * the child on its fork. Neither had a value yet, and both staged one.
+	 */
+	SCX_EQ(skel->bss->nr_init, 2);
+	SCX_EQ(skel->bss->nr_init_nonzero, 0);
+	SCX_EQ(skel->bss->nr_init_set_fail, 0);
+
+	/*
+	 * ops.enable() ran twice for this task and once for the child. Each
+	 * found a value: the child its staged one, this task the ones probe()
+	 * left in steps 0 and 3.
+	 */
+	SCX_EQ(skel->bss->nr_enable, 3);
+	SCX_EQ(skel->bss->nr_enable_zero, 0);
+	SCX_EQ(skel->bss->nr_enable_init, 1);
+	SCX_EQ(skel->bss->nr_enable_set_fail, 0);
+
+	/*
+	 * ops.disable() ran for this task in steps 3 and 5 and once for the
+	 * child, and ops.exit_task() ran for this task in step 5 and for the
+	 * child. The task was on the scheduler in all of them, so each found
+	 * the value and could set it.
+	 */
+	SCX_EQ(skel->bss->nr_disable, 3);
+	SCX_EQ(skel->bss->nr_disable_set_fail, 0);
+	SCX_EQ(skel->bss->nr_exit, 2);
+	SCX_EQ(skel->bss->nr_exit_zero, 0);
+	SCX_EQ(skel->bss->nr_exit_set_fail, 0);
+
+	return SCX_TEST_PASS;
+}
+
+static enum scx_test_status run(void *ctx)
+{
+	enum scx_test_status status = SCX_TEST_FAIL;
+	struct task_bpf_priv *skel;
+	struct bpf_link *link = NULL;
+
+	/* Only 64-bit kernels have it */
+	if (!__COMPAT_has_ksym("scx_bpf_task_set_priv")) {
+		printf("SKIP: scx_bpf_task_set_priv() not supported\n");
+		return SCX_TEST_SKIP;
+	}
+
+	skel = task_bpf_priv__open();
+	SCX_FAIL_IF(!skel, "Failed to open skel");
+	SCX_ENUM_INIT(skel);
+	if (task_bpf_priv__load(skel)) {
+		SCX_ERR("Failed to load skel");
+		goto out;
+	}
+	if (bpf_program__assoc_struct_ops(skel->progs.probe,
+					  skel->maps.task_bpf_priv_ops, NULL)) {
+		SCX_ERR("Failed to associate probe with task_bpf_priv_ops");
+		goto out;
+	}
+
+	/* Before the attach, so that no op sees target_tgid unset */
+	if (scx_test_run_prog(skel->progs.set_target)) {
+		SCX_ERR("Failed to set the target");
+		goto out;
+	}
+
+	/*
+	 * Step 0 needs this task outside SCHED_EXT when the scheduler loads, or
+	 * ops.enable() replaces the staged value before it's read.
+	 */
+	if (scx_test_set_policy(SCHED_OTHER)) {
+		SCX_ERR("Failed to switch to SCHED_OTHER");
+		goto out;
+	}
+
+	link = bpf_map__attach_struct_ops(skel->maps.task_bpf_priv_ops);
+	if (!link) {
+		SCX_ERR("Failed to attach struct_ops");
+		goto out;
+	}
+
+	status = steps(skel, &link);
+	if (status != SCX_TEST_PASS && UEI_EXITED(skel, uei))
+		SCX_ERR("Scheduler exited (kind=%llu): %s",
+			(unsigned long long)skel->data->uei.kind,
+			skel->data->uei.msg);
+
+out:
+	/* Restore the policy even if a step failed */
+	scx_test_set_policy(SCHED_OTHER);
+	bpf_link__destroy(link);
+	task_bpf_priv__destroy(skel);
+
+	return status;
+}
+
+struct scx_test task_bpf_priv = {
+	.name = "task_bpf_priv",
+	.description = "Verify p->scx.bpf_priv across class changes",
+	.run = run,
+};
+REGISTER_SCX_TEST(&task_bpf_priv)
-- 
2.56.1

