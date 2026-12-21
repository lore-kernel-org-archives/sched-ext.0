Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830952;
	b=0FwPFuChY9CTaVcDtFuppm+ApkfWk5UTcg5TDMIRik/ZZyPjmqk+bZBcUT1wZ7yVVl0S
	 Xx3pIw5l99gjT68/WE0PRMrixhNLbiFDkiLG1zOZUfOyTRTykvcD++KhdYV44EZwEOIYm
	 S1QmwalI+Hel4Ed3V3i63xjJDs5XbPUPmvbfkiu8V0eHKDv7ifhAZ9BXYw5fEGv8ElMGs
	 n5W7CgwBBUcoBGXXE5Q+/5icc5ZNIMRMHi0toukDWRMri+DL31qOpLAGFXB6INS9TY/E/
	 oCXBZyfjxyvVHSbLQcH/b1q6DLJBFCWFgt20jVrSoaSbOo129dMyCwMqeICAWCQj6FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830952;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RN/qIBTTLJiK93FpZdNlGBqoVmyv8GO3vRV3Eh5PfGk=;
	b=QBNvnli8vKSOURRpy7OXQ7Lf2yQsh+Y5Fp2F5kidJBuzpRjxjJu3Tu5CsPKMRgEeG2m0
	 kdL5xFkZ/IgASKnoEH+aXnkzwsQE2dSFFXoE0ZimEwjMq8mbL2mRBo5+WYa0w09+dKRqG
	 xfjBYmwQ0yHqdoXEagUA6eVH87sLC2lluQIHYMk3NzFjIgDuS5vGAzGVFxDnU6g39Oa9A
	 0y5CHjZvegGnkte1FwjONEtqvliXDU54uYW/b0idVPe4Sn5nhlEzwQC+NqyySQQ7CvMS9
	 m9igOQG2PS8HJ1p/NaBHWhh4U8hSAHtv2Y0nWuPyYsU1OAaGP1VbwV/HuGMoxiyk0Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b="sMPEz/zH";
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFF5606A336
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 05:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFF5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=sMPEz/zH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=RN/qIBTTLJiK93FpZdNlGBqoVmyv8GO3vRV3Eh5PfGk=;
	t=1797830951; x=2113190951; b=sMPEz/zHQOjS/W3kzhwwhCwC7mnHKMKzO4ctEI4Br/X9aDm
	q8MDFDR78ORmTBfh5TGduA/y9shU7n4oFGV8qNNfgks04n4nOh1ZY16nWXkA26tjYd4xIcxpIk028
	2PBL47tRQ8oB8vZmAcjAvOCg52dC0rwYlvpgil2GYWUnjOyMvlArN7jY/CcsizbnR860pu92UKCg4
	eXry95H+U726F5cM+Ov0TXXo9JFg85sbWrmewe1EvoGvXdzHc5trCu+tlSg8zNAOkX5j3i5cuVpp7
	ia5Q0pVy7X6MRrJGSytliUyFp8dgDfIk/3nTWgSFu34YPK/0XQr55MCm1yGbamMg==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xfVxL-00000008Zsz-48kb;
	Mon, 21 Dec 2026 06:29:08 +0100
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
Subject: [PATCH v6 6/7] selftests/sched_ext: Test p->scx.bpf_priv across class changes
Date: Mon, 21 Dec 2026 14:28:23 +0900
Message-ID: <20261221052824.545151-7-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221052824.545151-1-changwoo@igalia.com>
References: <20261221052824.545151-1-changwoo@igalia.com>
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

Under a partial-switch scheduler that sets p->scx.bpf_priv from
ops.init_task(), move the test task through SCHED_EXT, SCHED_OTHER and
SCHED_EXT again, then unload the scheduler. After each step, a syscall
program reads the value. Before the first switch, the value set when the
scheduler loaded must already be there, as the scheduler owns the task
even off SCHED_EXT. The value must survive the class changes, and after
the unload it must be cleared.

The task also forks while on SCHED_EXT. The child must start with the
value its own ops.init_task() set.

The ops check what the kernel hands them. ops.init_task() starts with
the value at 0, ops.enable() and ops.disable() see the task's own value,
and ops.exit_task() finds it cleared and gets it back in its args.

Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/task_bpf_priv.bpf.c   | 162 ++++++++++++++++
 .../selftests/sched_ext/task_bpf_priv.c       | 180 ++++++++++++++++++
 .../selftests/sched_ext/task_bpf_priv.h       |  19 ++
 4 files changed, 362 insertions(+)
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.c
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.h

diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/selftests/sched_ext/Makefile
index 5900f5d1b3e1..c68fc65b907a 100644
--- a/tools/testing/selftests/sched_ext/Makefile
+++ b/tools/testing/selftests/sched_ext/Makefile
@@ -202,6 +202,7 @@ auto-test-targets :=			\
 	sched_id			\
 	sub_caps_kfunc			\
 	sub_core_caps			\
+	task_bpf_priv			\
 	test_example			\
 	total_bw			\
 	unlocked_kfunc			\
diff --git a/tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c b/tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c
new file mode 100644
index 000000000000..4521994a51f8
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c
@@ -0,0 +1,162 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * A BPF program for testing p->scx.bpf_priv.
+ *
+ * Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+ * Author: Changwoo Min <changwoo@igalia.com>
+ */
+#include <scx/common.bpf.h>
+#include "task_bpf_priv.h"
+
+char _license[] SEC("license") = "GPL";
+
+UEI_DEFINE(uei); /* Error handling */
+
+/*
+ * Results of ops.init_task(): calls, those whose args didn't start at 0, those
+ * that failed to set the value
+ */
+u64 nr_init, nr_init_args_nonzero, nr_init_set_fail;
+
+/*
+ * Results of ops.enable() and ops.disable(): calls, those that saw a wrong
+ * value
+ */
+u64 nr_enable, nr_enable_bad, nr_disable, nr_disable_bad;
+
+/*
+ * Results of ops.exit_task(): calls, those that still saw a value in @p, those
+ * whose args didn't hand back the value ops.init_task() set
+ */
+u64 nr_exit, nr_exit_priv_nonzero, nr_exit_args_bad;
+
+/* The test task's tgid, set by set_target() */
+s32 target_tgid;
+
+/* The test task's child's tgid, set on its fork and cleared once it exits */
+s32 child_tgid;
+
+/* Result of the last probe() run, overwritten by every run */
+u64 probe_priv;
+
+/*
+ * The value ops.init_task() sets for @p, 0 if @p isn't the test task or its
+ * child. p->real_parent may be freed by the time ops.exit_task() runs for a
+ * reaped task, so match the tgids instead.
+ */
+static u64 target_magic(struct task_struct *p)
+{
+	if (p->tgid == target_tgid)
+		return INIT_MAGIC;
+	if (child_tgid && p->tgid == child_tgid)
+		return CHILD_MAGIC;
+	return 0;
+}
+
+/*
+ * @p isn't on this scheduler yet. The value set here is installed when it
+ * switches over: when the scheduler loads for the test task, and on its fork
+ * for the child.
+ */
+s32 BPF_STRUCT_OPS(task_bpf_priv_init_task, struct task_struct *p,
+		   struct scx_init_task_args *args)
+{
+	struct task_struct *cur = bpf_get_current_task_btf();
+	u64 magic;
+
+	/* The target's fork, with @p the child */
+	if (cur != p && cur->tgid == target_tgid)
+		child_tgid = p->tgid;
+
+	magic = target_magic(p);
+	if (!magic)
+		return 0;
+
+	__sync_fetch_and_add(&nr_init, 1);
+	if (args->bpf_priv)
+		__sync_fetch_and_add(&nr_init_args_nonzero, 1);
+	if (!scx_init_task_args_set_priv(args, magic))
+		__sync_fetch_and_add(&nr_init_set_fail, 1);
+	return 0;
+}
+
+void BPF_STRUCT_OPS(task_bpf_priv_enable, struct task_struct *p)
+{
+	u64 magic = target_magic(p);
+
+	if (!magic)
+		return;
+
+	__sync_fetch_and_add(&nr_enable, 1);
+	if (p->scx.bpf_priv != magic)
+		__sync_fetch_and_add(&nr_enable_bad, 1);
+}
+
+void BPF_STRUCT_OPS(task_bpf_priv_disable, struct task_struct *p)
+{
+	u64 magic = target_magic(p);
+
+	if (!magic)
+		return;
+
+	/* The kernel clears the value only before ops.exit_task() */
+	__sync_fetch_and_add(&nr_disable, 1);
+	if (p->scx.bpf_priv != magic)
+		__sync_fetch_and_add(&nr_disable_bad, 1);
+}
+
+void BPF_STRUCT_OPS(task_bpf_priv_exit_task, struct task_struct *p,
+		    struct scx_exit_task_args *args)
+{
+	u64 magic = target_magic(p);
+
+	if (!magic)
+		return;
+
+	/* The kernel cleared @p's value and handed it back in @args */
+	__sync_fetch_and_add(&nr_exit, 1);
+	if (p->scx.bpf_priv)
+		__sync_fetch_and_add(&nr_exit_priv_nonzero, 1);
+	if (scx_exit_task_args_priv(args) != magic)
+		__sync_fetch_and_add(&nr_exit_args_bad, 1);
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
+ * Read the calling task's value. Only BPF_PROG_TEST_RUN from the test runs
+ * this program, synchronously in the test task, so the current task is the
+ * task under test.
+ */
+SEC("syscall")
+int probe(void *ctx)
+{
+	probe_priv = bpf_get_current_task_btf()->scx.bpf_priv;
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
index 000000000000..d414a79a89d2
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/task_bpf_priv.c
@@ -0,0 +1,180 @@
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
+#include "task_bpf_priv.h"
+#include "scx_test.h"
+#include "util.h"
+
+#define SCHED_EXT	7
+
+/* Read this task's value into probe_priv */
+static int probe(struct task_bpf_priv *skel)
+{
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
+	 * Step 0: The scheduler owns this task since it loaded, although the
+	 * task isn't on SCHED_EXT yet. The value its ops.init_task() set must
+	 * be installed.
+	 */
+	SCX_FAIL_IF(probe(skel), "Failed to run probe()");
+	SCX_EQ(skel->bss->probe_priv, INIT_MAGIC);
+
+	/* Step 1: Switch this task to SCHED_EXT, which keeps the value */
+	SCX_FAIL_IF(scx_test_set_policy(SCHED_EXT),
+		    "Failed to switch to SCHED_EXT");
+	SCX_FAIL_IF(probe(skel), "Failed to run probe()");
+	SCX_EQ(skel->bss->probe_priv, INIT_MAGIC);
+
+	/*
+	 * Step 2: Fork a child on SCHED_EXT. The child gets the value its own
+	 * ops.init_task() set, which ops.enable() and ops.exit_task() check,
+	 * and this task's value is unchanged.
+	 */
+	pid = fork();
+	SCX_FAIL_IF(pid < 0, "Failed to fork");
+	if (pid == 0)
+		_exit(0);
+	SCX_FAIL_IF(waitpid(pid, &status, 0) != pid,
+		    "Failed to wait for the child");
+	SCX_FAIL_IF(!WIFEXITED(status) || WEXITSTATUS(status),
+		    "The child failed");
+	SCX_FAIL_IF(probe(skel), "Failed to run probe()");
+	SCX_EQ(skel->bss->probe_priv, INIT_MAGIC);
+
+	/*
+	 * Step 3: Switch this task to SCHED_OTHER. %SCX_OPS_SWITCH_PARTIAL
+	 * leaves SCHED_OTHER tasks on the fair class, but the task stays on the
+	 * scheduler, so the value survives.
+	 */
+	SCX_FAIL_IF(scx_test_set_policy(SCHED_OTHER),
+		    "Failed to switch to SCHED_OTHER");
+	SCX_FAIL_IF(probe(skel), "Failed to run probe()");
+	SCX_EQ(skel->bss->probe_priv, INIT_MAGIC);
+
+	/* Step 4: Switch this task back to SCHED_EXT */
+	SCX_FAIL_IF(scx_test_set_policy(SCHED_EXT),
+		    "Failed to switch to SCHED_EXT");
+	SCX_FAIL_IF(probe(skel), "Failed to run probe()");
+	SCX_EQ(skel->bss->probe_priv, INIT_MAGIC);
+
+	/* Step 5: Unload the scheduler */
+	SCX_ASSERT_ALIVE(skel, uei);
+	bpf_link__destroy(*link);
+	*link = NULL;
+
+	/*
+	 * The scheduler must exit by unregistration, not by an error. The task
+	 * left the scheduler, so the value is gone.
+	 */
+	SCX_EQ(skel->data->uei.kind, EXIT_KIND(SCX_EXIT_UNREG));
+	SCX_FAIL_IF(probe(skel), "Failed to run probe()");
+	SCX_EQ(skel->bss->probe_priv, 0);
+
+	/*
+	 * ops.init_task() ran for this task when the scheduler loaded and for
+	 * the child on its fork. Both started from 0 and set a value.
+	 */
+	SCX_EQ(skel->bss->nr_init, 2);
+	SCX_EQ(skel->bss->nr_init_args_nonzero, 0);
+	SCX_EQ(skel->bss->nr_init_set_fail, 0);
+
+	/*
+	 * ops.enable() ran twice for this task and once for the child, and
+	 * ops.disable() ran for this task in steps 3 and 5 and once for the
+	 * child. Each saw the task's own value.
+	 */
+	SCX_EQ(skel->bss->nr_enable, 3);
+	SCX_EQ(skel->bss->nr_enable_bad, 0);
+	SCX_EQ(skel->bss->nr_disable, 3);
+	SCX_EQ(skel->bss->nr_disable_bad, 0);
+
+	/*
+	 * ops.exit_task() ran for the child and for this task in step 5. Each
+	 * found the value cleared and got it back in its args.
+	 */
+	SCX_EQ(skel->bss->nr_exit, 2);
+	SCX_EQ(skel->bss->nr_exit_priv_nonzero, 0);
+	SCX_EQ(skel->bss->nr_exit_args_bad, 0);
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
+	if (!__COMPAT_struct_has_field("sched_ext_entity", "bpf_priv")) {
+		printf("SKIP: p->scx.bpf_priv not supported\n");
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
+
+	/* Before the attach, so that no op sees target_tgid unset */
+	if (scx_test_run_prog(skel->progs.set_target)) {
+		SCX_ERR("Failed to set the target");
+		goto out;
+	}
+
+	/*
+	 * Step 0 needs this task outside SCHED_EXT when the scheduler loads,
+	 * so that it checks the value installed without ops.enable().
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
diff --git a/tools/testing/selftests/sched_ext/task_bpf_priv.h b/tools/testing/selftests/sched_ext/task_bpf_priv.h
new file mode 100644
index 000000000000..95ddcaec6751
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/task_bpf_priv.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Values shared by task_bpf_priv.bpf.c and task_bpf_priv.c.
+ *
+ * Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+ * Author: Changwoo Min <changwoo@igalia.com>
+ */
+#ifndef __TASK_BPF_PRIV_H__
+#define __TASK_BPF_PRIV_H__
+
+/*
+ * The values ops.init_task() sets for the test task and its child. They don't
+ * carry the pid, which user space sees in its own PID namespace while p->pid
+ * is in the initial one.
+ */
+#define INIT_MAGIC	0x5c7d1a175c7d1a17ULL
+#define CHILD_MAGIC	0x5c7dc41d5c7dc41dULL
+
+#endif /* __TASK_BPF_PRIV_H__ */
-- 
2.56.1

