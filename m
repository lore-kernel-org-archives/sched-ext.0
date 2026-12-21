Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830933;
	b=jkuBIJLhOnz3uq82ou/46ZYBxL3uUimshGV1oW3Vl1+LFheAE2dW8dM3zL7KHecWeLrB
	 OrSDDSNDpdNbLnvHn/6vO6Kp4Kx0Eo7P4aXUl4IBHf+yoa1RWyoc/pWOXNDUbua+sl68d
	 r3pcDenH0rQq/NzRNGiL1LKZE9LlF6zxcekJo1tK+lmsXgebmCM465Ebws7SNqYDqK00Q
	 SJ8p7BjiuljaCgMYrLcFlIZht0dIiyT3dj08EIgSrb06DR3rcgSUU9sdHaLWA7BL5SFtD
	 8tBK1hVu7FsYKKsmM1zZXekMUDS4xC4fb0o+2fAWF+e4JxKhvQ2NJwz3oGXdaXaYFsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830933;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VZEeQDDlSPXM9XTPT72cNfw+vSnKIU000CAQLGmx64g=;
	b=XdQ05diFaGXnaRSBNBM/wuDxRs6H8jDcsM2NWaD+5GhXucsT1VOtAPnS4RVd6KQiTd/a
	 o7quOb18aV8EB9lox68n/YVqaUInJzxdYGT+qtJIT5kNP/2PA53+tPA6vniCu3O0VF93Q
	 2u59Pzaq9/J1+OmpVByR+a5y/DAiFhM+uucvH0kOLm0gV0zpp1go4X/IMf8akYs8WQ6Zs
	 8NqY/OsiWwjE956NQjUMJZM08vrXebwvUtN0xzheKRhAZzSszJNLi8431nN4q3IAYnLv1
	 KsJwbc3uw5HsDKd5OAvaKsM3dNgru8CQyxbf7ju10N0n5u7eIz/RJHx9H9c1OqmPGgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=cLpdNYAy;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2D8606A31A
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 05:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=cLpdNYAy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=VZEeQDDlSPXM9XTPT72cNfw+vSnKIU000CAQLGmx64g=;
	t=1797830933; x=2113190933; b=cLpdNYAygkZKJSjinXawsuMMxr8gCIMDGa40gDcKPVxGh+q
	d+7EuoXxdwGl5M8SKPJozbTUEQlprE88Ch/REHWhsw9OJ+Y3rpt4ZQGAnPwZPz7qwGNW7CG4y6Kih
	rbYXfye1vR7uXya7q1gHk+04KzG+DDirjVkPa2qPBHCdbMuZqSbwI0gik5Qjdd2U8cKl0yVWyMFfR
	KzvQ28QrivKqWFVA3k76PAFbCQn7rt60ojumUNqlXQ6ICyYDH7y2MbpSp5842wM4HrmdQTvUhjPw5
	n3LLsJ+4YdchWuCFPR4JzlMhEhSf/OlIYiKIqO0k8CX6znGeMHaymaTDgEDmK4/A==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xfVx4-00000008Zrr-04t2;
	Mon, 21 Dec 2026 06:28:50 +0100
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
Subject: [PATCH v6 3/7] selftests/sched_ext: Test scx_bpf_sched_id() and scx_task_sched_id()
Date: Mon, 21 Dec 2026 14:28:20 +0900
Message-ID: <20261221052824.545151-4-changwoo@igalia.com>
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

Load a partial-switch scheduler. The test task's owner id must equal the
scheduler's id and be nonzero, before and after the task switches to
SCHED_EXT, since a task that isn't SCHED_EXT is on the scheduler too.
Both must read 0 once the scheduler is unloaded. A second instance must
get a larger id.

Reviewed-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/sched_id.bpf.c        |  43 +++++++
 tools/testing/selftests/sched_ext/sched_id.c  | 119 ++++++++++++++++++
 3 files changed, 163 insertions(+)
 create mode 100644 tools/testing/selftests/sched_ext/sched_id.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sched_id.c

diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/selftests/sched_ext/Makefile
index eda29a2ea6df..5900f5d1b3e1 100644
--- a/tools/testing/selftests/sched_ext/Makefile
+++ b/tools/testing/selftests/sched_ext/Makefile
@@ -199,6 +199,7 @@ auto-test-targets :=			\
 	select_cpu_dispatch_dbl_dsp	\
 	select_cpu_vtime		\
 	rt_stall			\
+	sched_id			\
 	sub_caps_kfunc			\
 	sub_core_caps			\
 	test_example			\
diff --git a/tools/testing/selftests/sched_ext/sched_id.bpf.c b/tools/testing/selftests/sched_ext/sched_id.bpf.c
new file mode 100644
index 000000000000..661a61f28343
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/sched_id.bpf.c
@@ -0,0 +1,43 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * A BPF program for testing scx_bpf_sched_id() and scx_task_sched_id().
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
+/* Results of the last probe() run, overwritten by every run */
+u64 probe_sched_id;
+u64 probe_task_sched_id;
+
+void BPF_STRUCT_OPS(sched_id_exit, struct scx_exit_info *ei)
+{
+	UEI_RECORD(uei, ei);
+}
+
+/*
+ * Read this scheduler's id and the id of the calling task's scheduler. Only
+ * BPF_PROG_TEST_RUN from the test runs this program, synchronously in the
+ * test task, so the current task is the task under test.
+ */
+SEC("syscall")
+int probe(void *ctx)
+{
+	struct task_struct *p = bpf_get_current_task_btf();
+
+	probe_sched_id = scx_bpf_sched_id();
+	probe_task_sched_id = scx_task_sched_id(p);
+	return 0;
+}
+
+SEC(".struct_ops.link")
+struct sched_ext_ops sched_id_ops = {
+	.exit			= (void *)sched_id_exit,
+	.flags			= SCX_OPS_SWITCH_PARTIAL,
+	.name			= "sched_id",
+};
diff --git a/tools/testing/selftests/sched_ext/sched_id.c b/tools/testing/selftests/sched_ext/sched_id.c
new file mode 100644
index 000000000000..6a1ff2d42318
--- /dev/null
+++ b/tools/testing/selftests/sched_ext/sched_id.c
@@ -0,0 +1,119 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test for scx_bpf_sched_id() and scx_task_sched_id().
+ *
+ * Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+ * Author: Changwoo Min <changwoo@igalia.com>
+ */
+#include <bpf/bpf.h>
+#include <sched.h>
+#include <scx/common.h>
+#include <unistd.h>
+#include "sched_id.bpf.skel.h"
+#include "scx_test.h"
+#include "util.h"
+
+#define SCHED_EXT	7
+
+/*
+ * Load a scheduler, move this task onto it and return the scheduler's id, after
+ * checking that the task reports the same owner and that both read 0 once the
+ * scheduler is unloaded.
+ */
+static enum scx_test_status load_and_check(u64 *id)
+{
+	enum scx_test_status status = SCX_TEST_FAIL;
+	struct sched_id *skel;
+	struct bpf_link *link = NULL;
+
+	skel = sched_id__open();
+	SCX_FAIL_IF(!skel, "Failed to open skel");
+	SCX_ENUM_INIT(skel);
+	if (sched_id__load(skel)) {
+		SCX_ERR("Failed to load skel");
+		goto out;
+	}
+	if (bpf_program__assoc_struct_ops(skel->progs.probe,
+					  skel->maps.sched_id_ops, NULL)) {
+		SCX_ERR("Failed to associate probe with sched_id_ops");
+		goto out;
+	}
+
+	link = bpf_map__attach_struct_ops(skel->maps.sched_id_ops);
+	if (!link) {
+		SCX_ERR("Failed to attach struct_ops");
+		goto out;
+	}
+
+	/*
+	 * Step 1: Under %SCX_OPS_SWITCH_PARTIAL, a task that isn't SCHED_EXT
+	 * is on the scheduler too. The task must report the scheduler's id
+	 * before and after switching to SCHED_EXT.
+	 */
+	if (scx_test_run_prog(skel->progs.probe)) {
+		SCX_ERR("Failed to probe");
+		goto out;
+	}
+	*id = skel->bss->probe_sched_id;
+	if (!*id || skel->bss->probe_task_sched_id != *id) {
+		SCX_ERR("sched_id=%llu task_sched_id=%llu",
+			(unsigned long long)*id,
+			(unsigned long long)skel->bss->probe_task_sched_id);
+		goto out;
+	}
+	if (scx_test_set_policy(SCHED_EXT) ||
+	    scx_test_run_prog(skel->progs.probe)) {
+		SCX_ERR("Failed to switch to SCHED_EXT and probe");
+		goto out;
+	}
+	if (skel->bss->probe_task_sched_id != *id) {
+		SCX_ERR("On SCHED_EXT: task_sched_id=%llu",
+			(unsigned long long)skel->bss->probe_task_sched_id);
+		goto out;
+	}
+
+	/* Step 2: Both read 0 after the scheduler is unloaded */
+	bpf_link__destroy(link);
+	link = NULL;
+	if (scx_test_run_prog(skel->progs.probe) ||
+	    skel->bss->probe_sched_id || skel->bss->probe_task_sched_id) {
+		SCX_ERR("After unload: sched_id=%llu task_sched_id=%llu",
+			(unsigned long long)skel->bss->probe_sched_id,
+			(unsigned long long)skel->bss->probe_task_sched_id);
+		goto out;
+	}
+
+	status = SCX_TEST_PASS;
+out:
+	if (status != SCX_TEST_PASS && UEI_EXITED(skel, uei))
+		SCX_ERR("Scheduler exited (kind=%llu): %s",
+			(unsigned long long)skel->data->uei.kind,
+			skel->data->uei.msg);
+	scx_test_set_policy(SCHED_OTHER);
+	bpf_link__destroy(link);
+	sched_id__destroy(skel);
+	return status;
+}
+
+static enum scx_test_status run(void *ctx)
+{
+	enum scx_test_status status;
+	u64 id1 = 0, id2 = 0;
+
+	status = load_and_check(&id1);
+	SCX_EQ(status, SCX_TEST_PASS);
+
+	/* Step 3: A new instance gets a larger id */
+	status = load_and_check(&id2);
+	SCX_EQ(status, SCX_TEST_PASS);
+	SCX_GT(id2, id1);
+
+	return SCX_TEST_PASS;
+}
+
+struct scx_test sched_id = {
+	.name = "sched_id",
+	.description = "Verify scx_bpf_sched_id() and scx_task_sched_id()",
+	.run = run,
+};
+REGISTER_SCX_TEST(&sched_id)
-- 
2.56.1

