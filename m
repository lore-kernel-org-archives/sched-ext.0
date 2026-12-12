Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039897;
	b=c96DvErQqZfQIRuaOTnbf3Leck5zILiED1mod8MbUnBKgRROuNa53fcb3Vw3GaF9TGZ9
	 iB3orXblcDAkTslp0HPA7JOs2WRIiczROg+S+E84EeHHIPvzbFQexMsJfKVo/kM47TSYD
	 WzwU/EQzGdCuPBSalYCfyI14E2sR3H8hIDRZQzi5ZFf62GwfyMvfuYDHyYUTKnndIIJkn
	 fUjAH90PzwpmMtAFGu7kJdo+w5tFASa2LRLaWIEZ3ol1DkTtQ10AUO0igGsUZlBYVQgnx
	 99dPOenYzhFq+7EmfKbh0r3sKubS/OwPrgMkItm3pxnJ4g+y2QiJywhz1mZBxd6/DcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039897;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w4EfzEY8N1FHP0oMS2TgQ6mCyBzW01vUohLSSPJlIH8=;
	b=0UqapNDlh/4Pdr1XWshFyFdVMioo+JnVl7PsM5d/K0VxYqElKDRjRbsNFwjasSKoFCr4
	 zUNQuKVaHJH91SjbcAZQUmnzcZY2q1MLQ7GhXaiEIPgNf9lWg7Sy4Jzyt79q+ueGBkbVU
	 aaYNv9g2wHLKy0glebMvpCNMMQY+m7TPNOjY132B9SbNADtoqCxjrkvPblM87KsuGy1l7
	 Zk2Q+QFh481/LdrN3EpHzxA4z698QUzWYsVESmQoKzsitLnXpHyubOcl0YSOfUCXtsiDy
	 M5tqhU8W4gV/PMQ4qCX9mdCSdR5xzVoANtAOIz4+AD4d35v125sn9h8fqmqY5JISl8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b="hA/XXlSN";
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF42606A325
	for <sched-ext@lists.linux.dev>; Sat, 12 Dec 2026 01:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF42606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=hA/XXlSN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=w4EfzEY8N1FHP0oMS2TgQ6mCyBzW01vUohLSSPJlIH8=;
	t=1797039896; x=2112399896; b=hA/XXlSNPgdpzANs1NkBJ2NuhVaN/TMnJvjRHaEPBv658Kp
	JXrnBCv8CA1zkCgd8A42WDcAR8m+u7Sw4a9fUE6b9PF3ngeWl+ga77n0uIq+EmFBd+DtDuoO0wb2T
	QMAuheAx9einVtwRZgT7PHk3X/LMm+gXZphl+EnEKItULZTSzQ7feKZTvEzuvXShHDUHA4t2r4BW4
	WlxkfE9uJLHj6P2ydXEDBsAs5RmVgfYjxLR0+H+SWIXTmSJneEtOOiYZ0dQtGzxKAgP5/68zD52r9
	Lzvx4FHxF4p2y7I73jOjdCJOQanoql5w6Sae2CUf/q0GLP+LuJaxaZB+eNf+4aGA==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xcCAO-000000056K8-1ows;
	Sat, 12 Dec 2026 02:44:53 +0100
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
Subject: [PATCH v5 7/7] selftests/sched_ext: Test task field reset across sub-scheduler handoffs
Date: Sat, 12 Dec 2026 10:44:06 +0900
Message-ID: <20261212014406.2730744-8-changwoo@igalia.com>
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

A task handed between a root scheduler and a sub-scheduler must not
carry the bpf_priv and dsq_vtime of the scheduler it left, even when that
scheduler writes them from ops.exit_task(). Its bpf_priv must instead be
what the new scheduler's ops.init_task() staged.

Load one scheduler twice, as the root and as a sub-scheduler on a cgroup.
A task in that cgroup goes to the sub-scheduler when it attaches and
back to the root when it detaches. Both schedulers stage bpf_priv from
ops.init_task(), set it from ops.enable(), and set bpf_priv and dsq_vtime
from ops.exit_task(). Every ops.enable() must find its own staged value
and dsq_vtime cleared.

The receiving scheduler's ops.init_task() runs while the task is still
on the other scheduler. It must see the task as not its own, and
scx_task_sched_id() there must report the other scheduler, which a test
with a single scheduler can't show.

The test skips where sub-schedulers aren't supported.

Reviewed-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/sub_handoff.bpf.c     | 172 +++++++++++
 .../testing/selftests/sched_ext/sub_handoff.c | 287 ++++++++++++++++++
 3 files changed, 460 insertions(+)
 create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.c

diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/selftests/sched_ext/Makefile
index 055eb3c8fe8d..b02afb4c3f57 100644
--- a/tools/testing/selftests/sched_ext/Makefile
+++ b/tools/testing/selftests/sched_ext/Makefile
@@ -201,6 +201,7 @@ auto-test-targets :=			\
 	sched_id			\
 	sub_caps_kfunc			\
 	sub_core_caps			\
+	sub_handoff			\
 	task_bpf_priv			\
 	test_example			\
 	total_bw			\
diff --git a/tools/testing/selftests/sched_ext/sub_handoff.bpf.c b/tools/testing/selftests/sched_ext/sub_handoff.bpf.c
new file mode 100644
index 000000000000..96b67c92f66a
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/sub_handoff.bpf.c
@@ -0,0 +1,172 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * A cid-form scheduler for the sub_handoff selftest, loaded twice: as the root
+ * and as a sub-scheduler on a cgroup.
+ *
+ * Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+ * Author: Changwoo Min <changwoo@igalia.com>
+ */
+#include <scx/common.bpf.h>
+
+char _license[] SEC("license") = "GPL";
+
+#define PRIV_MAGIC	0x5c7da7a000000000ULL
+#define INIT_MAGIC	0x5c7d1a1700000000ULL
+#define VTIME_MAGIC	0x5c7d7173e0000000ULL
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 1 << 4);
+} arena SEC(".maps");
+
+u64 __arena_global arena_touch;
+
+/* The task handed between the schedulers, set by set_target() */
+s32 target_pid;
+
+/* The same task's pid in user space's PID namespace, set by user space */
+s32 target_vpid;
+
+/*
+ * ops.enable() calls on the target, those that didn't find the bpf_priv this
+ * scheduler's ops.init_task() staged, and those that saw a dsq_vtime left
+ * behind
+ */
+u64 nr_enable, nr_enable_unstaged, nr_stale_vtime;
+
+/* Failed writes that the checks above depend on */
+u64 nr_enable_set_fail, nr_exit_vtime_fail;
+
+/* ops.exit_task() calls on the target, and those that failed to set bpf_priv */
+u64 nr_exit, nr_exit_set_fail;
+
+/*
+ * ops.init_task() calls on the target, those that saw a bpf_priv, those that
+ * found the target on this scheduler, and those that set bpf_priv
+ */
+u64 nr_init, nr_init_priv, nr_init_own, nr_init_set;
+
+/* This scheduler's id, and the target's owner id at ops.init_task() */
+u64 sched_id, init_owner_id;
+
+/* ops.enable() calls that didn't find the target on this scheduler */
+u64 nr_enable_not_own;
+
+UEI_DEFINE(uei);
+
+s32 BPF_STRUCT_OPS(sub_handoff_select_cid, struct task_struct *p, s32 prev_cid,
+		   u64 wake_flags)
+{
+	return prev_cid;
+}
+
+void BPF_STRUCT_OPS(sub_handoff_enqueue, struct task_struct *p, u64 enq_flags)
+{
+	scx_bpf_dsq_insert(p, SCX_DSQ_LOCAL, SCX_SLICE_DFL, enq_flags);
+}
+
+void BPF_STRUCT_OPS(sub_handoff_enable, struct task_struct *p,
+		    struct scx_enable_args *args)
+{
+	if (p->pid != target_pid)
+		return;
+
+	if (scx_task_sched_id(p) != scx_bpf_sched_id())
+		__sync_fetch_and_add(&nr_enable_not_own, 1);
+	if (p->scx.bpf_priv != (INIT_MAGIC | sched_id))
+		__sync_fetch_and_add(&nr_enable_unstaged, 1);
+	if (p->scx.dsq_vtime)
+		__sync_fetch_and_add(&nr_stale_vtime, 1);
+
+	if (!scx_bpf_task_set_priv(p, PRIV_MAGIC | (u32)p->pid))
+		__sync_fetch_and_add(&nr_enable_set_fail, 1);
+	__sync_fetch_and_add(&nr_enable, 1);
+}
+
+/*
+ * @p is not on this scheduler yet. On a handoff, it is still on the other
+ * scheduler, whose bpf_priv this sees. The value set here is staged and must
+ * reach this scheduler's ops.enable().
+ */
+s32 BPF_STRUCT_OPS(sub_handoff_init_task, struct task_struct *p,
+		   struct scx_init_task_args *args)
+{
+	u64 owner;
+
+	if (p->pid != target_pid)
+		return 0;
+
+	__sync_fetch_and_add(&nr_init, 1);
+	if (p->scx.bpf_priv)
+		__sync_fetch_and_add(&nr_init_priv, 1);
+	owner = scx_task_sched_id(p);
+	init_owner_id = owner;
+	if (owner == scx_bpf_sched_id())
+		__sync_fetch_and_add(&nr_init_own, 1);
+	if (scx_bpf_task_set_priv(p, INIT_MAGIC | sched_id))
+		__sync_fetch_and_add(&nr_init_set, 1);
+	return 0;
+}
+
+/*
+ * @p is still on this scheduler, so both writes succeed. Neither may reach the
+ * scheduler @p moves to.
+ */
+void BPF_STRUCT_OPS(sub_handoff_exit_task, struct task_struct *p,
+		    struct scx_exit_task_args *args)
+{
+	if (p->pid != target_pid)
+		return;
+
+	__sync_fetch_and_add(&nr_exit, 1);
+	if (!scx_bpf_task_set_priv(p, PRIV_MAGIC | (u32)p->pid))
+		__sync_fetch_and_add(&nr_exit_set_fail, 1);
+	if (!scx_bpf_task_set_dsq_vtime(p, VTIME_MAGIC))
+		__sync_fetch_and_add(&nr_exit_vtime_fail, 1);
+}
+
+s32 BPF_STRUCT_OPS_SLEEPABLE(sub_handoff_sub_attach,
+			     struct scx_sub_attach_args *args)
+{
+	return 0;
+}
+
+s32 BPF_STRUCT_OPS_SLEEPABLE(sub_handoff_init)
+{
+	arena_touch++;
+	sched_id = scx_bpf_sched_id();
+	return 0;
+}
+
+void BPF_STRUCT_OPS(sub_handoff_exit, struct scx_exit_info *ei)
+{
+	UEI_RECORD(uei, ei);
+}
+
+struct task_struct *bpf_task_from_vpid(s32 vpid) __ksym;
+
+/* p->pid is in the initial PID namespace, which user space may not be in */
+SEC("syscall")
+int set_target(void *ctx)
+{
+	struct task_struct *p = bpf_task_from_vpid(target_vpid);
+
+	if (!p)
+		return -ESRCH;
+	target_pid = p->pid;
+	bpf_task_release(p);
+	return 0;
+}
+
+SCX_OPS_CID_DEFINE(sub_handoff_ops,
+		   .select_cid		= (void *)sub_handoff_select_cid,
+		   .enqueue		= (void *)sub_handoff_enqueue,
+		   .init_task		= (void *)sub_handoff_init_task,
+		   .enable		= (void *)sub_handoff_enable,
+		   .exit_task		= (void *)sub_handoff_exit_task,
+		   .sub_attach		= (void *)sub_handoff_sub_attach,
+		   .init		= (void *)sub_handoff_init,
+		   .exit		= (void *)sub_handoff_exit,
+		   .flags		= SCX_OPS_SWITCH_PARTIAL,
+		   .name		= "sub_handoff");
diff --git a/tools/testing/selftests/sched_ext/sub_handoff.c b/tools/testing/selftests/sched_ext/sub_handoff.c
new file mode 100644
index 000000000000..dc3adff3021f
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/sub_handoff.c
@@ -0,0 +1,287 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Verify that a task handed between a root scheduler and a sub-scheduler
+ * arrives with the p->scx.bpf_priv its new scheduler's ops.init_task() staged,
+ * and without the bpf_priv and dsq_vtime of the scheduler it left, even when
+ * that scheduler writes them from ops.exit_task().
+ *
+ * Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+ * Author: Changwoo Min <changwoo@igalia.com>
+ */
+#define _GNU_SOURCE
+#include <bpf/bpf.h>
+#include <errno.h>
+#include <limits.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <scx/common.h>
+
+#include "cgroup_util.h"
+#include "scx_test.h"
+#include "util.h"
+#include "sub_handoff.bpf.skel.h"
+
+#ifndef SCHED_EXT
+#define SCHED_EXT	7
+#endif
+
+/* As long as the longest sched_ext watchdog timeout */
+#define WAIT_TIMEOUT_MS	30000
+
+struct sub_handoff_ctx {
+	struct sub_handoff *root_skel;
+	struct sub_handoff *sub_skel;
+	char sub_cg[PATH_MAX];
+	u64 sub_cgid;
+	bool cg_created;
+};
+
+/* Wait until *@ptr reaches @val, return its last value */
+static u64 wait_u64(u64 *ptr, u64 val)
+{
+	u64 deadline = scx_test_now_ns() + WAIT_TIMEOUT_MS * 1000000ULL;
+	u64 v;
+
+	while ((v = __atomic_load_n(ptr, __ATOMIC_ACQUIRE)) < val &&
+	       scx_test_now_ns() < deadline)
+		usleep(1000);
+	return v;
+}
+
+static void cleanup(void *ctx_ptr)
+{
+	struct sub_handoff_ctx *ctx = ctx_ptr;
+
+	sub_handoff__destroy(ctx->sub_skel);
+	sub_handoff__destroy(ctx->root_skel);
+	if (ctx->cg_created)
+		cg_destroy(ctx->sub_cg);
+	free(ctx);
+}
+
+static enum scx_test_status setup(void **ctx_ptr)
+{
+	struct sub_handoff_ctx *ctx;
+	char root[PATH_MAX];
+
+	if (!__COMPAT_struct_has_field("sched_ext_ops", "sub_cgroup_id")) {
+		printf("SKIP: sub-schedulers not supported\n");
+		return SCX_TEST_SKIP;
+	}
+
+	if (cg_find_unified_root(root, sizeof(root), NULL)) {
+		printf("SKIP: cgroup v2 root not found\n");
+		return SCX_TEST_SKIP;
+	}
+
+	ctx = calloc(1, sizeof(*ctx));
+	SCX_FAIL_IF(!ctx, "Failed to allocate context");
+
+	/*
+	 * SCX_ENUM_INIT() exits the process if vmlinux BTF can't be loaded, so
+	 * run it before creating the cgroup that would then be left behind.
+	 */
+	ctx->root_skel = sub_handoff__open();
+	ctx->sub_skel = sub_handoff__open();
+	if (!ctx->root_skel || !ctx->sub_skel) {
+		cleanup(ctx);
+		SCX_FAIL("Failed to open skels");
+	}
+	SCX_ENUM_INIT(ctx->root_skel);
+	SCX_ENUM_INIT(ctx->sub_skel);
+
+	if (snprintf(ctx->sub_cg, sizeof(ctx->sub_cg), "%s/scx_sub_handoff_%d",
+		     root, getpid()) >= (int)sizeof(ctx->sub_cg)) {
+		cleanup(ctx);
+		SCX_FAIL("Sub cgroup path too long");
+	}
+	if (cg_create(ctx->sub_cg)) {
+		int err = errno;
+
+		cleanup(ctx);
+		SCX_FAIL("Failed to create sub cgroup (%d)", err);
+	}
+	ctx->cg_created = true;
+
+	ctx->sub_cgid = scx_test_cgroup_id(ctx->sub_cg);
+	if (!ctx->sub_cgid) {
+		cleanup(ctx);
+		SCX_FAIL("Failed to read sub cgroup ID");
+	}
+
+	if (sub_handoff__load(ctx->root_skel)) {
+		cleanup(ctx);
+		SCX_FAIL("Failed to load root skel");
+	}
+
+	ctx->sub_skel->struct_ops.sub_handoff_ops->sub_cgroup_id = ctx->sub_cgid;
+	if (sub_handoff__load(ctx->sub_skel)) {
+		cleanup(ctx);
+		SCX_FAIL("Failed to load sub skel");
+	}
+
+	*ctx_ptr = ctx;
+	return SCX_TEST_PASS;
+}
+
+static int set_target(struct sub_handoff *skel, pid_t pid)
+{
+	skel->bss->target_vpid = pid;
+	return scx_test_run_prog(skel->progs.set_target);
+}
+
+static enum scx_test_status handoffs(struct sub_handoff_ctx *ctx, pid_t pid,
+				     struct bpf_link **root_link,
+				     struct bpf_link **sub_link)
+{
+	struct sub_handoff__bss *root = ctx->root_skel->bss;
+	struct sub_handoff__bss *sub = ctx->sub_skel->bss;
+	struct sched_param param = {};
+	u64 nr_enable;
+
+	SCX_FAIL_IF(set_target(ctx->root_skel, pid),
+		    "Failed to set the root's target");
+	SCX_FAIL_IF(set_target(ctx->sub_skel, pid),
+		    "Failed to set the sub-scheduler's target");
+
+	*root_link = bpf_map__attach_struct_ops(ctx->root_skel->maps.sub_handoff_ops);
+	SCX_FAIL_IF(!*root_link, "Failed to attach root scheduler");
+
+	/* Step 1: Move the target to the sub-cgroup */
+	SCX_FAIL_IF(cg_enter(ctx->sub_cg, pid), "Failed to move target into sub cgroup");
+
+	/*
+	 * %SCX_OPS_SWITCH_PARTIAL takes only SCHED_EXT tasks. Switching the
+	 * target makes the root, the only scheduler yet, enable it and set its
+	 * bpf_priv.
+	 */
+	SCX_FAIL_IF(sched_setscheduler(pid, SCHED_EXT, &param),
+		    "Failed to switch the target to SCHED_EXT (%d)", errno);
+	nr_enable = wait_u64(&root->nr_enable, 1);
+	SCX_EQ(nr_enable, 1);
+
+	/* Step 2: Attaching the sub-scheduler hands the target over */
+	*sub_link = bpf_map__attach_struct_ops(ctx->sub_skel->maps.sub_handoff_ops);
+	if (!*sub_link && errno == EOPNOTSUPP) {
+		printf("SKIP: sub-schedulers not supported\n");
+		return SCX_TEST_SKIP;
+	}
+	SCX_FAIL_IF(!*sub_link, "Failed to attach sub scheduler (%d)", errno);
+
+	/*
+	 * The sub-scheduler's ops.init_task() runs while the target is still on
+	 * the root. It sees the root's bpf_priv and stages its own. The root
+	 * then exits the target, and its ops.exit_task() sets bpf_priv and
+	 * dsq_vtime. The handoff must replace the former with the staged value
+	 * and clear the latter, so the sub-scheduler's ops.enable() must see
+	 * only its own staged value.
+	 */
+	nr_enable = wait_u64(&sub->nr_enable, 1);
+	SCX_EQ(nr_enable, 1);
+	/* The sub-scheduler's ops.init_task() found the target on the root */
+	SCX_GT(root->sched_id, 0);
+	SCX_GT(sub->sched_id, root->sched_id);
+	SCX_EQ(sub->init_owner_id, root->sched_id);
+	SCX_EQ(sub->nr_init, 1);
+	SCX_EQ(sub->nr_init_priv, 1);
+	SCX_EQ(sub->nr_init_own, 0);
+	SCX_EQ(sub->nr_init_set, 1);
+	SCX_EQ(root->nr_exit, 1);
+	SCX_EQ(root->nr_exit_vtime_fail, 0);
+	SCX_EQ(root->nr_exit_set_fail, 0);
+	SCX_EQ(sub->nr_enable_unstaged, 0);
+	SCX_EQ(sub->nr_stale_vtime, 0);
+
+	/* Step 3: Detaching the sub-scheduler hands the target back */
+	SCX_ASSERT_ALIVE(ctx->sub_skel, uei);
+	bpf_link__destroy(*sub_link);
+	*sub_link = NULL;
+
+	/*
+	 * The same checks in the other direction, from the sub-scheduler's
+	 * ops.exit_task() to the root's second ops.enable(). The root's counters
+	 * also cover its first ops.init_task() and ops.enable(), when it loaded
+	 * and in step 1, where the target had no bpf_priv yet and the root's
+	 * staged value was installed when it loaded.
+	 */
+	nr_enable = wait_u64(&root->nr_enable, 2);
+	SCX_EQ(nr_enable, 2);
+	SCX_FAIL_IF(!SCX_TIMED_WAIT_UEI(ctx->sub_skel, uei, WAIT_TIMEOUT_MS),
+		    "Sub-scheduler didn't exit");
+	SCX_EQ(ctx->sub_skel->data->uei.kind, EXIT_KIND(SCX_EXIT_UNREG));
+	SCX_EQ(root->nr_enable_set_fail, 0);
+	SCX_EQ(sub->nr_enable_set_fail, 0);
+	/* The root's second ops.init_task() found the target on the sub-scheduler */
+	SCX_EQ(root->init_owner_id, sub->sched_id);
+	SCX_EQ(root->nr_init, 2);
+	SCX_EQ(root->nr_init_priv, 1);
+	SCX_EQ(root->nr_init_own, 0);
+	SCX_EQ(root->nr_init_set, 2);
+	SCX_EQ(sub->nr_exit, 1);
+	SCX_EQ(sub->nr_exit_vtime_fail, 0);
+	SCX_EQ(sub->nr_exit_set_fail, 0);
+	SCX_EQ(root->nr_enable_unstaged, 0);
+	SCX_EQ(root->nr_stale_vtime, 0);
+	SCX_EQ(root->nr_enable_not_own, 0);
+	SCX_EQ(sub->nr_enable_not_own, 0);
+
+	/* Neither handoff may have made the root exit with an error */
+	SCX_ASSERT_ALIVE(ctx->root_skel, uei);
+	return SCX_TEST_PASS;
+}
+
+static enum scx_test_status run(void *ctx_ptr)
+{
+	struct sub_handoff_ctx *ctx = ctx_ptr;
+	struct bpf_link *root_link = NULL, *sub_link = NULL;
+	enum scx_test_status status;
+	int wstatus;
+	pid_t pid;
+
+	/*
+	 * The target stays stopped, off the runqueue, through the handoffs and
+	 * exits when continued. waitpid() works in any PID namespace, unlike
+	 * /proc, which may belong to another one.
+	 */
+	pid = fork();
+	SCX_FAIL_IF(pid < 0, "Failed to fork target (%d)", errno);
+	if (pid == 0) {
+		raise(SIGSTOP);
+		_exit(0);
+	}
+
+	if (waitpid(pid, &wstatus, WUNTRACED) == pid && WIFSTOPPED(wstatus)) {
+		status = handoffs(ctx, pid, &root_link, &sub_link);
+	} else {
+		SCX_ERR("Target didn't stop");
+		status = SCX_TEST_FAIL;
+	}
+	if (status != SCX_TEST_PASS && UEI_EXITED(ctx->root_skel, uei))
+		SCX_ERR("Root scheduler exited (kind=%llu): %s",
+			(unsigned long long)ctx->root_skel->data->uei.kind,
+			ctx->root_skel->data->uei.msg);
+	if (status != SCX_TEST_PASS && UEI_EXITED(ctx->sub_skel, uei))
+		SCX_ERR("Sub-scheduler exited (kind=%llu): %s",
+			(unsigned long long)ctx->sub_skel->data->uei.kind,
+			ctx->sub_skel->data->uei.msg);
+
+	bpf_link__destroy(sub_link);
+	bpf_link__destroy(root_link);
+	kill(pid, SIGCONT);
+	waitpid(pid, NULL, 0);
+	return status;
+}
+
+struct scx_test sub_handoff = {
+	.name = "sub_handoff",
+	.description = "Verify that sub-scheduler handoffs reset the task fields",
+	.setup = setup,
+	.run = run,
+	.cleanup = cleanup,
+};
+REGISTER_SCX_TEST(&sub_handoff)
-- 
2.56.1

