Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830960;
	b=Y+uAJSWTfrdNM6p+kOmfqpCg8YxwEwEBeD/tBxlyRVPcULnyiM3MBqDy0VDLHiEM5I2z
	 MQnKdAOWdcTcnRuticqQEHn0uSWB4FSsPB4se+s43ig00xOa8qfkBZrAsBLESLLgwzNGb
	 NvyJjgRmus/HTCTldkf+mk/5AboiSbHXxsH6w11c6y7e61KyQ+R81zkDUpr0eS3d/rXx3
	 fZ4D4/OoLbOIm1Wj9dCSy4z68SCxBM96P/YKLvmWKeeNaP2qN8cnuGOE0IlMEGAmvZozK
	 cFI22NnSw9dcveLt9ZkSmBwovzdy/OYDtnviWp5yH4liWnXdZywqI6aCzsIgmnQQkKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830960;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h8l5RYeHHKeEKreV0idIyDc9+t3RbX0rDUfScLjlNrQ=;
	b=vG8B1xOJP15tu3lUnwvYsoNWDThejp4+PXXthVrlb9bVrtMBfJLY54Jz7QlcRTzVJNlm
	 4z1dOxQUk1DFFXutUAPYL1M1KgWhzuEmHgmqbVZN318UoRGalqQDsjS2YjXcFSoT8jPdx
	 V6Wp88v4Ihd7HnJSHID2QD2QhnNwA1FW8Po0AbeLYQeFmceiPbowfJp4eVuOXKr2aydMM
	 1AIKDhttlzQvgnvYWICGnBlurMog/6tJ1jSDXB8qj3B/r6ugzAoNytfwsPyIv0bIr/Ei2
	 Q4h25zuz6SMBrsdkXpPI0MhjDc+eTgjr9TLTBDRkqZi7NNRxSILc+v2QYwUqpS4XdIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=i3P2lGn1;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362E3606A335
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 05:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362E3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=i3P2lGn1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=h8l5RYeHHKeEKreV0idIyDc9+t3RbX0rDUfScLjlNrQ=;
	t=1797830958; x=2113190958; b=i3P2lGn1fSYrjIF/0vRdcN67GcY/LSJTaWKqoCbJaHdT66U
	lSiZc+tYBP9UzYPUfhiOw5SOJlVCPsitK9/7vYHlqKNWDOUzI/ZuSpBc/pOXVPyiBH7d95pHp3fGg
	YSkE5zObZFMWMA7YKJxN2fKNpnln0DloqHt4qxCoTV+TwgDfgwH1ydgb1JgqWewj/G7AvNfk1VYCM
	XI0ClUbn1RuDEl7/MyO5WcyNEVrBb8uFw7XPbJQLKLT2bIpwWvgMwEuW+gnIsnBQGyCqFgUUN6KIp
	G7hGbh6AvAruM5xO2DgfbzV6YModaC3QVcxFrZXDPe49QueqptZuTESVGzDCI9gQ==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xfVxR-00000008ZtG-3rNO;
	Mon, 21 Dec 2026 06:29:15 +0100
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
Subject: [PATCH v6 7/7] selftests/sched_ext: Test task field reset across sub-scheduler handoffs
Date: Mon, 21 Dec 2026 14:28:24 +0900
Message-ID: <20261221052824.545151-8-changwoo@igalia.com>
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

A task handed between a root scheduler and a sub-scheduler must arrive
with the p->scx.bpf_priv its new scheduler's ops.init_task() set, and
without the dsq_vtime the scheduler it left writes from ops.exit_task().
Each scheduler's ops.exit_task() must get its own value back, also when
the task never switched to it.

Load one scheduler three times, as the root and as two sub-schedulers on
a cgroup. A task in that cgroup goes to the first sub-scheduler when it
attaches and back to the root when it detaches. Every ops.enable() must
find its own value and dsq_vtime cleared, and every ops.exit_task() must
find p->scx.bpf_priv cleared and its own value in its args.

The receiving scheduler's ops.init_task() runs while the task is still
on the other scheduler. It must see the task as not its own, and
scx_task_sched_id() there must report the other scheduler, which a test
with a single scheduler can't show.

The second sub-scheduler fails its second ops.init_task(), with a helper
task also in the cgroup. Its enable aborts and cancels the first init.
That ops.exit_task() must get back the value its ops.init_task() set
while the task stays on the root, and the root's ops.exit_task() must
later get its own value back.

The test skips where sub-schedulers aren't supported.

Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/sub_handoff.bpf.c     | 230 +++++++++++
 .../testing/selftests/sched_ext/sub_handoff.c | 370 ++++++++++++++++++
 3 files changed, 601 insertions(+)
 create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.c

diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/selftests/sched_ext/Makefile
index c68fc65b907a..a3eeb766189e 100644
--- a/tools/testing/selftests/sched_ext/Makefile
+++ b/tools/testing/selftests/sched_ext/Makefile
@@ -202,6 +202,7 @@ auto-test-targets :=			\
 	sched_id			\
 	sub_caps_kfunc			\
 	sub_core_caps			\
+	sub_handoff			\
 	task_bpf_priv			\
 	test_example			\
 	total_bw			\
diff --git a/tools/testing/selftests/sched_ext/sub_handoff.bpf.c b/tools/testing/selftests/sched_ext/sub_handoff.bpf.c
new file mode 100644
index 000000000000..ba9a0924cc4f
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/sub_handoff.bpf.c
@@ -0,0 +1,230 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * A cid-form scheduler for the sub_handoff selftest, loaded three times: as the
+ * root and as two sub-schedulers on the same cgroup.
+ *
+ * Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+ * Author: Changwoo Min <changwoo@igalia.com>
+ */
+#include <scx/common.bpf.h>
+
+char _license[] SEC("license") = "GPL";
+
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
+/*
+ * The tasks this scheduler tracks, set by set_target(): the task handed
+ * between the schedulers, and a helper that only the failing sub-scheduler
+ * tracks
+ */
+s32 target_pid, helper_pid;
+
+/* The same tasks' pids in user space's PID namespace, set by user space */
+s32 target_vpid, helper_vpid;
+
+/* If set, the nth ops.init_task() on a tracked task fails, set by user space */
+u64 fail_nth_init;
+
+/* This scheduler's id, and the target's owner id at ops.init_task() */
+u64 sched_id, init_owner_id;
+
+/*
+ * ops.init_task() calls on tracked tasks, those whose args didn't start at 0,
+ * those that saw the target's bpf_priv set, and those that found the target
+ * on this scheduler
+ */
+u64 nr_init, nr_init_args_nonzero, nr_init_priv, nr_init_own;
+
+/*
+ * ops.enable() calls on the target, those that didn't find this scheduler's
+ * value, those that didn't find the target on this scheduler, and those that
+ * saw a dsq_vtime left behind
+ */
+u64 nr_enable, nr_enable_bad, nr_enable_not_own, nr_stale_vtime;
+
+/*
+ * ops.exit_task() calls on tracked tasks and the cancelled ones among them.
+ * Those that saw a wrong bpf_priv in @p: a value on a normal exit, anything
+ * but the owner's on a cancelled one. Those whose args didn't hand back this
+ * scheduler's value, and failed dsq_vtime writes.
+ */
+u64 nr_exit, nr_exit_cancelled, nr_exit_priv_bad, nr_exit_args_bad;
+u64 nr_exit_vtime_fail;
+
+/* The task whose init was cancelled */
+s32 cancelled_pid;
+
+UEI_DEFINE(uei);
+
+static bool is_tracked(struct task_struct *p)
+{
+	return p->pid == target_pid || (helper_pid && p->pid == helper_pid);
+}
+
+/* What this scheduler's ops.init_task() sets */
+static u64 own_priv(void)
+{
+	return INIT_MAGIC | scx_bpf_sched_id();
+}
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
+	__sync_fetch_and_add(&nr_enable, 1);
+	if (p->scx.bpf_priv != own_priv())
+		__sync_fetch_and_add(&nr_enable_bad, 1);
+	if (scx_task_sched_id(p) != scx_bpf_sched_id())
+		__sync_fetch_and_add(&nr_enable_not_own, 1);
+	if (p->scx.dsq_vtime)
+		__sync_fetch_and_add(&nr_stale_vtime, 1);
+}
+
+/*
+ * @p is not on this scheduler yet. On a handoff, it is still on the other
+ * scheduler, whose bpf_priv this sees. The value set here must reach this
+ * scheduler's ops.enable(), or its ops.exit_task() if @p never switches.
+ */
+s32 BPF_STRUCT_OPS(sub_handoff_init_task, struct task_struct *p,
+		   struct scx_init_task_args *args)
+{
+	u64 owner, nth;
+
+	if (!is_tracked(p))
+		return 0;
+
+	nth = __sync_add_and_fetch(&nr_init, 1);
+	if (fail_nth_init && nth == fail_nth_init)
+		return -ENOMEM;
+
+	if (args->bpf_priv)
+		__sync_fetch_and_add(&nr_init_args_nonzero, 1);
+	if (p->pid == target_pid) {
+		if (p->scx.bpf_priv)
+			__sync_fetch_and_add(&nr_init_priv, 1);
+		owner = scx_task_sched_id(p);
+		init_owner_id = owner;
+		if (owner == scx_bpf_sched_id())
+			__sync_fetch_and_add(&nr_init_own, 1);
+	}
+	scx_init_task_args_set_priv(args, own_priv());
+	return 0;
+}
+
+/*
+ * The kernel hands back this scheduler's value, whether or not @p switched to
+ * it. On a normal exit, @p is still on this scheduler, whose value the kernel
+ * has cleared, and the dsq_vtime write must not reach the next scheduler. On a
+ * cancelled one, @p is on another scheduler, whose value must stay.
+ */
+void BPF_STRUCT_OPS(sub_handoff_exit_task, struct task_struct *p,
+		    struct scx_exit_task_args *args)
+{
+	if (!is_tracked(p))
+		return;
+
+	__sync_fetch_and_add(&nr_exit, 1);
+	if (scx_exit_task_args_priv(args) != own_priv())
+		__sync_fetch_and_add(&nr_exit_args_bad, 1);
+
+	if (args->cancelled) {
+		__sync_fetch_and_add(&nr_exit_cancelled, 1);
+		cancelled_pid = p->pid;
+		/* @p stays on its owner, which set the same kind of value */
+		if (scx_task_sched_id(p) == scx_bpf_sched_id() ||
+		    p->scx.bpf_priv != (INIT_MAGIC | scx_task_sched_id(p)))
+			__sync_fetch_and_add(&nr_exit_priv_bad, 1);
+		return;
+	}
+
+	if (p->scx.bpf_priv)
+		__sync_fetch_and_add(&nr_exit_priv_bad, 1);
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
+static s32 vpid_to_pid(s32 vpid)
+{
+	struct task_struct *p = bpf_task_from_vpid(vpid);
+	s32 pid;
+
+	if (!p)
+		return -ESRCH;
+	pid = p->pid;
+	bpf_task_release(p);
+	return pid;
+}
+
+/* p->pid is in the initial PID namespace, which user space may not be in */
+SEC("syscall")
+int set_target(void *ctx)
+{
+	s32 pid;
+
+	pid = vpid_to_pid(target_vpid);
+	if (pid < 0)
+		return pid;
+	target_pid = pid;
+
+	if (helper_vpid) {
+		pid = vpid_to_pid(helper_vpid);
+		if (pid < 0)
+			return pid;
+		helper_pid = pid;
+	}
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
index 000000000000..0dc257f9e1a3
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/sub_handoff.c
@@ -0,0 +1,370 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Verify that a task handed between a root scheduler and a sub-scheduler
+ * arrives with the p->scx.bpf_priv its new scheduler's ops.init_task() set,
+ * and without the dsq_vtime the scheduler it left writes from ops.exit_task().
+ * Each scheduler's ops.exit_task() must get its own value back, also when the
+ * task never switched to it.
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
+	struct sub_handoff *fail_skel;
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
+	sub_handoff__destroy(ctx->fail_skel);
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
+	if (!__COMPAT_struct_has_field("sched_ext_entity", "bpf_priv")) {
+		printf("SKIP: p->scx.bpf_priv not supported\n");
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
+	ctx->fail_skel = sub_handoff__open();
+	if (!ctx->root_skel || !ctx->sub_skel || !ctx->fail_skel) {
+		cleanup(ctx);
+		SCX_FAIL("Failed to open skels");
+	}
+	SCX_ENUM_INIT(ctx->root_skel);
+	SCX_ENUM_INIT(ctx->sub_skel);
+	SCX_ENUM_INIT(ctx->fail_skel);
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
+	ctx->fail_skel->struct_ops.sub_handoff_ops->sub_cgroup_id = ctx->sub_cgid;
+	if (sub_handoff__load(ctx->fail_skel)) {
+		cleanup(ctx);
+		SCX_FAIL("Failed to load failing sub skel");
+	}
+
+	*ctx_ptr = ctx;
+	return SCX_TEST_PASS;
+}
+
+/* @helper is 0 for the schedulers that track only the target */
+static int set_target(struct sub_handoff *skel, pid_t pid, pid_t helper)
+{
+	skel->bss->target_vpid = pid;
+	skel->bss->helper_vpid = helper;
+	return scx_test_run_prog(skel->progs.set_target);
+}
+
+static enum scx_test_status handoffs(struct sub_handoff_ctx *ctx, pid_t pid,
+				     pid_t helper, struct bpf_link **root_link,
+				     struct bpf_link **sub_link)
+{
+	struct sub_handoff__bss *root = ctx->root_skel->bss;
+	struct sub_handoff__bss *sub = ctx->sub_skel->bss;
+	struct sub_handoff__bss *fail = ctx->fail_skel->bss;
+	struct sched_param param = {};
+	struct bpf_link *fail_link;
+	u64 nr_enable;
+
+	SCX_FAIL_IF(set_target(ctx->root_skel, pid, 0),
+		    "Failed to set the root's target");
+	SCX_FAIL_IF(set_target(ctx->sub_skel, pid, 0),
+		    "Failed to set the sub-scheduler's target");
+	SCX_FAIL_IF(set_target(ctx->fail_skel, pid, helper),
+		    "Failed to set the failing sub-scheduler's targets");
+
+	*root_link = bpf_map__attach_struct_ops(ctx->root_skel->maps.sub_handoff_ops);
+	SCX_FAIL_IF(!*root_link, "Failed to attach root scheduler");
+
+	/* Step 1: Move the target to the sub-cgroup */
+	SCX_FAIL_IF(cg_enter(ctx->sub_cg, pid), "Failed to move target into sub cgroup");
+
+	/*
+	 * %SCX_OPS_SWITCH_PARTIAL takes only SCHED_EXT tasks. Switching the
+	 * target makes the root, the only scheduler yet, enable it.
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
+	 * the root. It sees the root's bpf_priv and sets its own. The root then
+	 * exits the target, gets its own value back and writes dsq_vtime. The
+	 * handoff must install the sub-scheduler's value and clear dsq_vtime.
+	 */
+	nr_enable = wait_u64(&sub->nr_enable, 1);
+	SCX_EQ(nr_enable, 1);
+	/* The sub-scheduler's ops.init_task() found the target on the root */
+	SCX_GT(root->sched_id, 0);
+	SCX_GT(sub->sched_id, root->sched_id);
+	SCX_EQ(sub->init_owner_id, root->sched_id);
+	SCX_EQ(sub->nr_init, 1);
+	SCX_EQ(sub->nr_init_args_nonzero, 0);
+	SCX_EQ(sub->nr_init_priv, 1);
+	SCX_EQ(sub->nr_init_own, 0);
+	SCX_EQ(root->nr_exit, 1);
+	SCX_EQ(root->nr_exit_cancelled, 0);
+	SCX_EQ(root->nr_exit_priv_bad, 0);
+	SCX_EQ(root->nr_exit_args_bad, 0);
+	SCX_EQ(root->nr_exit_vtime_fail, 0);
+	SCX_EQ(sub->nr_enable_bad, 0);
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
+	 * value was installed when it loaded.
+	 */
+	nr_enable = wait_u64(&root->nr_enable, 2);
+	SCX_EQ(nr_enable, 2);
+	SCX_FAIL_IF(!SCX_TIMED_WAIT_UEI(ctx->sub_skel, uei, WAIT_TIMEOUT_MS),
+		    "Sub-scheduler didn't exit");
+	SCX_EQ(ctx->sub_skel->data->uei.kind, EXIT_KIND(SCX_EXIT_UNREG));
+	/* The root's second ops.init_task() found the target on the sub-scheduler */
+	SCX_EQ(root->init_owner_id, sub->sched_id);
+	SCX_EQ(root->nr_init, 2);
+	SCX_EQ(root->nr_init_args_nonzero, 0);
+	SCX_EQ(root->nr_init_priv, 1);
+	SCX_EQ(root->nr_init_own, 0);
+	SCX_EQ(sub->nr_exit, 1);
+	SCX_EQ(sub->nr_exit_cancelled, 0);
+	SCX_EQ(sub->nr_exit_priv_bad, 0);
+	SCX_EQ(sub->nr_exit_args_bad, 0);
+	SCX_EQ(sub->nr_exit_vtime_fail, 0);
+	SCX_EQ(root->nr_enable_bad, 0);
+	SCX_EQ(root->nr_stale_vtime, 0);
+	SCX_EQ(root->nr_enable_not_own, 0);
+	SCX_EQ(sub->nr_enable_not_own, 0);
+
+	/* Neither handoff may have made the root exit with an error */
+	SCX_ASSERT_ALIVE(ctx->root_skel, uei);
+
+	/*
+	 * Step 4: Cancel an init. With the helper also in the cgroup, attach a
+	 * sub-scheduler whose second ops.init_task() fails. Its enable aborts
+	 * and cancels the init of the target, which it initialized first as the
+	 * target joined the cgroup first, and which stays on the root. The
+	 * target's ops.exit_task() must get back the value its ops.init_task()
+	 * set, while p->scx.bpf_priv keeps the root's.
+	 */
+	SCX_FAIL_IF(cg_enter(ctx->sub_cg, helper),
+		    "Failed to move helper into sub cgroup");
+	fail->fail_nth_init = 2;
+	fail_link = bpf_map__attach_struct_ops(ctx->fail_skel->maps.sub_handoff_ops);
+	bpf_link__destroy(fail_link);
+	SCX_FAIL_IF(!SCX_TIMED_WAIT_UEI(ctx->fail_skel, uei, WAIT_TIMEOUT_MS),
+		    "Failing sub-scheduler didn't exit");
+	SCX_EQ(ctx->fail_skel->data->uei.kind, EXIT_KIND(SCX_EXIT_ERROR));
+	SCX_EQ(fail->nr_init, 2);
+	SCX_EQ(fail->nr_init_args_nonzero, 0);
+	SCX_EQ(fail->nr_enable, 0);
+	SCX_EQ(fail->nr_exit, 1);
+	SCX_EQ(fail->nr_exit_cancelled, 1);
+	/* The target was initialized first, as it joined the cgroup first */
+	SCX_EQ(fail->cancelled_pid, fail->target_pid);
+	SCX_EQ(fail->nr_exit_priv_bad, 0);
+	SCX_EQ(fail->nr_exit_args_bad, 0);
+	SCX_ASSERT_ALIVE(ctx->root_skel, uei);
+
+	/*
+	 * Step 5: Unload the root. Its ops.exit_task() must get back its own
+	 * value, which the cancelled init above left in place.
+	 */
+	bpf_link__destroy(*root_link);
+	*root_link = NULL;
+	SCX_FAIL_IF(!SCX_TIMED_WAIT_UEI(ctx->root_skel, uei, WAIT_TIMEOUT_MS),
+		    "Root scheduler didn't exit");
+	SCX_EQ(ctx->root_skel->data->uei.kind, EXIT_KIND(SCX_EXIT_UNREG));
+	SCX_EQ(root->nr_exit, 2);
+	SCX_EQ(root->nr_exit_cancelled, 0);
+	SCX_EQ(root->nr_exit_priv_bad, 0);
+	SCX_EQ(root->nr_exit_args_bad, 0);
+
+	return SCX_TEST_PASS;
+}
+
+/* A child that stays stopped, off the runqueue, and exits when continued */
+static pid_t fork_stopped(void)
+{
+	int wstatus;
+	pid_t pid;
+
+	pid = fork();
+	if (pid < 0)
+		return pid;
+	if (pid == 0) {
+		raise(SIGSTOP);
+		_exit(0);
+	}
+	if (waitpid(pid, &wstatus, WUNTRACED) != pid || !WIFSTOPPED(wstatus)) {
+		kill(pid, SIGKILL);
+		waitpid(pid, NULL, 0);
+		return -1;
+	}
+	return pid;
+}
+
+static enum scx_test_status run(void *ctx_ptr)
+{
+	struct sub_handoff_ctx *ctx = ctx_ptr;
+	struct bpf_link *root_link = NULL, *sub_link = NULL;
+	enum scx_test_status status;
+	pid_t pid, helper;
+
+	/*
+	 * The target and the helper stay stopped through the handoffs.
+	 * waitpid() works in any PID namespace, unlike /proc, which may belong
+	 * to another one.
+	 */
+	pid = fork_stopped();
+	SCX_FAIL_IF(pid < 0, "Failed to fork a stopped target");
+	helper = fork_stopped();
+	if (helper < 0) {
+		SCX_ERR("Failed to fork a stopped helper");
+		status = SCX_TEST_FAIL;
+	} else {
+		status = handoffs(ctx, pid, helper, &root_link, &sub_link);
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
+	if (helper > 0) {
+		kill(helper, SIGCONT);
+		waitpid(helper, NULL, 0);
+	}
+	return status;
+}
+
+struct scx_test sub_handoff = {
+	.name = "sub_handoff",
+	.description = "Verify the task fields across sub-scheduler handoffs",
+	.setup = setup,
+	.run = run,
+	.cleanup = cleanup,
+};
+REGISTER_SCX_TEST(&sub_handoff)
-- 
2.56.1

