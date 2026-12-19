Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670162;
	b=ti4pQUE9QxYcS9qcQF4qwNEZNAbFhFoWtKzxvoZxkdo5UVMWFqKEeNM1pUdBYFUMr0Df
	 8QYqCq9nx24EfLz/XBocHQeq2DopyJQN3fjePLjpQ3Pks1IEiLfSgdrgM9Y5DTxB0iQ1G
	 7C/51lPXQe6tc9b9xIaRS0Qf2bQKFOBYMEt/WOzD8EVmZf77tlQ55Smmu0W070d3i6scw
	 z3vRJPi2EoQVM4dyeg6uBLv7fLDYnDLWuS+PrW443/7Uwn5CHu+B1wnol+FQm43kcd0kb
	 bWmXgBvXpGLZkD3BAm2t4eu3FPXAGXQ8CbTgN1dIqS2jeTUNtU5XeIxBr8EHs3pTLVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670162;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2t2aMDYIjB4ta1jDakisj9PETiHPOupzjVBz7m8cTeQ=;
	b=KAQocKsC0klnrigRXrMY5NTV6vAUNQvnKQuYXYNJUskUytILmWZC5uCSgkFBPTRDxZ9L
	 DKZ89R9PCz/3XnQ80eRWCKwX4xsUKfAMPpuA5rxkYrKUsQeLNBW4rnYXbeFun5e8iSIkW
	 yNklt6puwsgud0IpJXzM33QjfUDBrRdYBjS6690oGDZ691q5UlFJ6JD8NokjrXAYUwBhu
	 xIt5yN1rrqtK51093z8qNcjW0T1uwcCbgBJo5RTlh5OBCngF/S/kcGomxuOEjUgIBI3aF
	 uf18GzdvfzlJ+HgzDe/igwtMZbyESx/+IUQToY2ffn0IMDT7QpsNJMNRaagK7ToGFeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Nvz/EP/h";
	arc=none smtp.remote-ip=91.218.175.147
Received: from mta0.migadu.com (out-147.mta0.migadu.com [91.218.175.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E21606A32F
	for <sched-ext@lists.linux.dev>; Sat, 19 Dec 2026 08:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E21606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nvz/EP/h
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=bExgn4oQVYl0Fqkf9oRkN1Qpud79xYg4u0gHFaKIx4s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797670160; v=1; x=1798274960;
 b=Nvz/EP/hBnK+DNYFhOhpC7gsz3qhZ2qih7szeU8oHcQk0+jSTgNKGySvLGe4Zso7kCLz4UiS
 KdbmTuxv3DjZGyrbJkdIXtNNaHupakLkhHuqnCrHUQrkXaoncKvy2FYIXCMDxrtK4Qa2tUs3v07
 aC+2XHYUmdM/1tGb+MgfTRRw=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3f30b17807fccfef;
	Sat, 19 Dec 2026 08:49:19 +0000
X-Mizu-Trace-ID: 3f30b17807fccfef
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
Subject: [PATCH sched_ext/for-7.5 1/2] selftests/sched_ext: Remove duplicate bad DSQ test
Date: Sat, 19 Dec 2026 16:49:07 +0800
Message-ID: <20261219084908.48108-1-cheng-yang.chou@linux.dev>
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

select_cpu_dispatch_bad_dsq duplicates ddsp_bogus_dsq_fail. Both insert
a task into a nonexistent DSQ from ops.select_cpu() and expect the
scheduler to exit with SCX_EXIT_ERROR. Remove it.

Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 tools/testing/selftests/sched_ext/Makefile    |  1 -
 .../select_cpu_dispatch_bad_dsq.bpf.c         | 37 ------------
 .../sched_ext/select_cpu_dispatch_bad_dsq.c   | 59 -------------------
 3 files changed, 97 deletions(-)
 delete mode 100644 tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.bpf.c
 delete mode 100644 tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.c

diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/selftests/sched_ext/Makefile
index d85fe157c9e8..8c6f2ee7f1ca 100644
--- a/tools/testing/selftests/sched_ext/Makefile
+++ b/tools/testing/selftests/sched_ext/Makefile
@@ -195,7 +195,6 @@ auto-test-targets :=			\
 	select_cpu_dfl			\
 	select_cpu_dfl_nodispatch	\
 	select_cpu_dispatch		\
-	select_cpu_dispatch_bad_dsq	\
 	select_cpu_dispatch_dbl_dsp	\
 	select_cpu_vtime		\
 	rt_stall			\
diff --git a/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.bpf.c b/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.bpf.c
deleted file mode 100644
index 2a75de11b2cf..000000000000
--- a/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.bpf.c
+++ /dev/null
@@ -1,37 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * A scheduler that validates the behavior of direct dispatching with a default
- * select_cpu implementation.
- *
- * Copyright (c) 2023 Meta Platforms, Inc. and affiliates.
- * Copyright (c) 2023 David Vernet <dvernet@meta.com>
- * Copyright (c) 2023 Tejun Heo <tj@kernel.org>
- */
-
-#include <scx/common.bpf.h>
-
-char _license[] SEC("license") = "GPL";
-
-UEI_DEFINE(uei);
-
-s32 BPF_STRUCT_OPS(select_cpu_dispatch_bad_dsq_select_cpu, struct task_struct *p,
-		   s32 prev_cpu, u64 wake_flags)
-{
-	/* Dispatching to a random DSQ should fail. */
-	scx_bpf_dsq_insert(p, 0xcafef00d, SCX_SLICE_DFL, 0);
-
-	return prev_cpu;
-}
-
-void BPF_STRUCT_OPS(select_cpu_dispatch_bad_dsq_exit, struct scx_exit_info *ei)
-{
-	UEI_RECORD(uei, ei);
-}
-
-SEC(".struct_ops.link")
-struct sched_ext_ops select_cpu_dispatch_bad_dsq_ops = {
-	.select_cpu		= (void *) select_cpu_dispatch_bad_dsq_select_cpu,
-	.exit			= (void *) select_cpu_dispatch_bad_dsq_exit,
-	.name			= "select_cpu_dispatch_bad_dsq",
-	.timeout_ms		= 1000U,
-};
diff --git a/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.c b/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.c
deleted file mode 100644
index 5e72ebbc90a5..000000000000
--- a/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.c
+++ /dev/null
@@ -1,59 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * Copyright (c) 2023 Meta Platforms, Inc. and affiliates.
- * Copyright (c) 2023 David Vernet <dvernet@meta.com>
- * Copyright (c) 2023 Tejun Heo <tj@kernel.org>
- */
-#include <bpf/bpf.h>
-#include <scx/common.h>
-#include <sys/wait.h>
-#include <unistd.h>
-#include "select_cpu_dispatch_bad_dsq.bpf.skel.h"
-#include "scx_test.h"
-
-static enum scx_test_status setup(void **ctx)
-{
-	struct select_cpu_dispatch_bad_dsq *skel;
-
-	skel = select_cpu_dispatch_bad_dsq__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(select_cpu_dispatch_bad_dsq__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
-
-static enum scx_test_status run(void *ctx)
-{
-	struct select_cpu_dispatch_bad_dsq *skel = ctx;
-	struct bpf_link *link;
-
-	link = bpf_map__attach_struct_ops(skel->maps.select_cpu_dispatch_bad_dsq_ops);
-	SCX_FAIL_IF(!link, "Failed to attach scheduler");
-
-	sleep(1);
-
-	SCX_EQ(skel->data->uei.kind, EXIT_KIND(SCX_EXIT_ERROR));
-	bpf_link__destroy(link);
-
-	return SCX_TEST_PASS;
-}
-
-static void cleanup(void *ctx)
-{
-	struct select_cpu_dispatch_bad_dsq *skel = ctx;
-
-	select_cpu_dispatch_bad_dsq__destroy(skel);
-}
-
-struct scx_test select_cpu_dispatch_bad_dsq = {
-	.name = "select_cpu_dispatch_bad_dsq",
-	.description = "Verify graceful failure if we direct-dispatch to a "
-		       "bogus DSQ in ops.select_cpu()",
-	.setup = setup,
-	.run = run,
-	.cleanup = cleanup,
-};
-REGISTER_SCX_TEST(&select_cpu_dispatch_bad_dsq)
-- 
2.56.0

