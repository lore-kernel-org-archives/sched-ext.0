Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620004;
	b=zVra9fOVZ4Ls1ctonlIDknED3EmzBsPRmjwGPrm4Q+AT36gVAKdMyf7NLTRGPjZi28/r
	 nSNzFHpn6zXxwfwFNg7BEybMqWZejrLklWHIdTsUAWj0CXuK4XziYku8BYNHIVMjQu8mo
	 5do2zssrFd/tjzqNZLhs8SFL4mhfo3XKwRCXamksXcDSQT+BXb/f0gLUEl6ZMwgJj320P
	 GPEe49gWWEWSJpLPUVjm8oGm3oknULmHxAufGsMUOW0fX8YmN1wVppsXH/UPD+TWxS8tz
	 0Vx4WYS+h3q8OwLSa4aDo7oe+MsannFqXApa8RcrD+aqfKIG7lAKFoBdkWLVytW2IZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620004;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0om/p1LNNGbuPrEHalCeoue6pDYqjKAAtH9rxjeLCRA=;
	b=cRtlWnSBflMatG9Y4a1TEZAkBKL8N9gxqzj+DAuiwCM8PvCCNT74QL9e3OAYU1Q8Q88v
	 RvLlBBwxijWP9ab1eOvH4Ns8l0qCyzzOyjPmRr9d1cLwzvHKSmPSbNBcTfP1Uunn7Be3A
	 v+07JtnUCf4GChknOPCx95qVhZDGQhfS0PCykVoMUZlSgu1AmbgOm/027rcLX7MJYWVl2
	 PwZQHeTJTVVK1GsLPOk8193rcm19jhYbDi782trk8Gf0tbV9on38J4zzizVIRi1s/GTx7
	 XjP2sqjDKakZqYgsdOX+2dFhT4PL6XTCsSowb7eXFiqd8qFzUlLgmZptj0guDE3VBbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y64ttMKa;
	arc=none smtp.remote-ip=91.218.175.118
Received: from mta0.migadu.com (out-118.mta0.migadu.com [91.218.175.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D85606A32E
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 18:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D85606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y64ttMKa
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ITZrh7wURzdPeI5DdyFLeEgMBRStk0XrUHmXdeFkrYI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797620001; v=1; x=1798224801;
 b=Y64ttMKa2yW8upJs9M5wrHUqZF6IL3J/FL4UlDYSH32iYouXlULWESveskOwdL/wH3t1vPFd
 ymNgdNE5fMb1mHHz7TaHJIF4zUH55AqF7daEt0Oxxs3wxUqwp+Br1WnjVyz7vUfpAjCa/+jERz4
 EiZz+iu/EYDf6Drjnk+iqeUo=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4c075a56e670a8c1;
	Fri, 18 Dec 2026 18:53:21 +0000
X-Mizu-Trace-ID: 4c075a56e670a8c1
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
Subject: [RFC PATCH 2/2] selftests/sched_ext: Use the new helpers
Date: Sat, 19 Dec 2026 02:52:30 +0800
Message-ID: <20261218185234.19850-3-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261218185234.19850-1-cheng-yang.chou@linux.dev>
References: <20261218185234.19850-1-cheng-yang.chou@linux.dev>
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

Convert the existing tests to the new helpers so that the copied
boilerplate is gone and new tests have in-tree users to follow. A test
is converted when its setup(), cleanup() or attach step matches the
corresponding helper verbatim.

SCX_ATTACH() reports "Failed to attach scheduler". Six sites in
ddsp_bogus_dsq_fail, ddsp_vtimelocal_fail, dsp_local_on, enable_cmask
and init_enable_count reported "Failed to attach struct_ops" before,
so the attach error message is now uniform. There is no other
functional change.

Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 .../selftests/sched_ext/allowed_cpus.c        | 21 ++-------------
 .../selftests/sched_ext/class_switch_stall.c  |  7 +----
 .../testing/selftests/sched_ext/create_dsq.c  | 27 +++----------------
 .../selftests/sched_ext/cyclic_kick_wait.c    | 13 ++-------
 .../selftests/sched_ext/ddsp_bogus_dsq_fail.c | 24 +++--------------
 .../sched_ext/ddsp_vtimelocal_fail.c          | 24 +++--------------
 tools/testing/selftests/sched_ext/dequeue.c   |  7 +----
 .../selftests/sched_ext/dequeue_iter.c        | 24 +++--------------
 .../selftests/sched_ext/dequeue_remote.c      |  7 +----
 .../selftests/sched_ext/dsp_local_on.c        | 10 ++-----
 .../selftests/sched_ext/enable_cmask.c        |  3 +--
 .../selftests/sched_ext/enq_cpu_selected.c    | 10 ++-----
 .../sched_ext/enq_last_no_enq_fails.c         | 21 ++-------------
 .../selftests/sched_ext/enq_select_cpu.c      | 27 +++----------------
 .../selftests/sched_ext/init_enable_count.c   |  6 ++---
 tools/testing/selftests/sched_ext/maximal.c   | 10 ++-----
 tools/testing/selftests/sched_ext/minimal.c   | 27 +++----------------
 tools/testing/selftests/sched_ext/numa.c      | 10 ++-----
 tools/testing/selftests/sched_ext/peek_dsq.c  | 14 +---------
 tools/testing/selftests/sched_ext/prog_run.c  | 21 ++-------------
 .../selftests/sched_ext/select_cpu_dfl.c      |  3 +--
 .../sched_ext/select_cpu_dfl_nodispatch.c     | 24 +++--------------
 .../selftests/sched_ext/select_cpu_dispatch.c | 24 +++--------------
 .../sched_ext/select_cpu_dispatch_bad_dsq.c   | 24 +++--------------
 .../sched_ext/select_cpu_dispatch_dbl_dsp.c   | 24 +++--------------
 .../selftests/sched_ext/select_cpu_vtime.c    | 24 +++--------------
 tools/testing/selftests/sched_ext/total_bw.c  |  6 +----
 27 files changed, 58 insertions(+), 384 deletions(-)

diff --git a/tools/testing/selftests/sched_ext/allowed_cpus.c b/tools/testing/selftests/sched_ext/allowed_cpus.c
index 76311728a6b1..3c68b73bbf0e 100644
--- a/tools/testing/selftests/sched_ext/allowed_cpus.c
+++ b/tools/testing/selftests/sched_ext/allowed_cpus.c
@@ -12,19 +12,7 @@
 #include "allowed_cpus.bpf.skel.h"
 #include "scx_test.h"
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct allowed_cpus *skel;
-
-	skel = allowed_cpus__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(allowed_cpus__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(allowed_cpus)
 
 static int test_select_cpu_from_user(const struct allowed_cpus *skel,
 				     const char *name, int custom_cpu,
@@ -166,12 +154,7 @@ static enum scx_test_status run(void *ctx)
 	return status;
 }
 
-static void cleanup(void *ctx)
-{
-	struct allowed_cpus *skel = ctx;
-
-	allowed_cpus__destroy(skel);
-}
+SCX_SKEL_CLEANUP(allowed_cpus)
 
 struct scx_test allowed_cpus = {
 	.name = "allowed_cpus",
diff --git a/tools/testing/selftests/sched_ext/class_switch_stall.c b/tools/testing/selftests/sched_ext/class_switch_stall.c
index 2d0ca85caabb..2c77b1c3282e 100644
--- a/tools/testing/selftests/sched_ext/class_switch_stall.c
+++ b/tools/testing/selftests/sched_ext/class_switch_stall.c
@@ -228,12 +228,7 @@ static enum scx_test_status run(void *ctx)
 	return status;
 }
 
-static void cleanup(void *ctx)
-{
-	struct class_switch_stall *skel = ctx;
-
-	class_switch_stall__destroy(skel);
-}
+SCX_SKEL_CLEANUP(class_switch_stall)
 
 struct scx_test class_switch_stall = {
 	.name = "class_switch_stall",
diff --git a/tools/testing/selftests/sched_ext/create_dsq.c b/tools/testing/selftests/sched_ext/create_dsq.c
index 84143d5710f4..f2260403e169 100644
--- a/tools/testing/selftests/sched_ext/create_dsq.c
+++ b/tools/testing/selftests/sched_ext/create_dsq.c
@@ -10,30 +10,14 @@
 #include "create_dsq.bpf.skel.h"
 #include "scx_test.h"
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct create_dsq *skel;
-
-	skel = create_dsq__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(create_dsq__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(create_dsq)
 
 static enum scx_test_status run(void *ctx)
 {
 	struct create_dsq *skel = ctx;
 	struct bpf_link *link;
 
-	link = bpf_map__attach_struct_ops(skel->maps.create_dsq_ops);
-	if (!link) {
-		SCX_ERR("Failed to attach scheduler");
-		return SCX_TEST_FAIL;
-	}
+	SCX_ATTACH(skel, link, create_dsq_ops);
 
 	SCX_ASSERT_ALIVE(skel, uei);
 
@@ -44,12 +28,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct create_dsq *skel = ctx;
-
-	create_dsq__destroy(skel);
-}
+SCX_SKEL_CLEANUP(create_dsq)
 
 struct scx_test create_dsq = {
 	.name = "create_dsq",
diff --git a/tools/testing/selftests/sched_ext/cyclic_kick_wait.c b/tools/testing/selftests/sched_ext/cyclic_kick_wait.c
index 178d1d75f332..f91941a4d1ca 100644
--- a/tools/testing/selftests/sched_ext/cyclic_kick_wait.c
+++ b/tools/testing/selftests/sched_ext/cyclic_kick_wait.c
@@ -131,11 +131,7 @@ static enum scx_test_status run(void *ctx)
 		return SCX_TEST_FAIL;
 	}
 
-	link = bpf_map__attach_struct_ops(skel->maps.cyclic_kick_wait_ops);
-	if (!link) {
-		SCX_ERR("Failed to attach scheduler");
-		return SCX_TEST_FAIL;
-	}
+	SCX_ATTACH(skel, link, cyclic_kick_wait_ops);
 
 	for (i = 0; i < NR_WORKERS; i++)
 		workers[i].cpu = test_cpus[i / WORKERS_PER_CPU];
@@ -177,12 +173,7 @@ static enum scx_test_status run(void *ctx)
 	return status;
 }
 
-static void cleanup(void *ctx)
-{
-	struct cyclic_kick_wait *skel = ctx;
-
-	cyclic_kick_wait__destroy(skel);
-}
+SCX_SKEL_CLEANUP(cyclic_kick_wait)
 
 struct scx_test cyclic_kick_wait = {
 	.name = "cyclic_kick_wait",
diff --git a/tools/testing/selftests/sched_ext/ddsp_bogus_dsq_fail.c b/tools/testing/selftests/sched_ext/ddsp_bogus_dsq_fail.c
index b6d13496b24e..e7ef918c040f 100644
--- a/tools/testing/selftests/sched_ext/ddsp_bogus_dsq_fail.c
+++ b/tools/testing/selftests/sched_ext/ddsp_bogus_dsq_fail.c
@@ -11,27 +11,14 @@
 #include "ddsp_bogus_dsq_fail.bpf.skel.h"
 #include "scx_test.h"
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct ddsp_bogus_dsq_fail *skel;
-
-	skel = ddsp_bogus_dsq_fail__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(ddsp_bogus_dsq_fail__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(ddsp_bogus_dsq_fail)
 
 static enum scx_test_status run(void *ctx)
 {
 	struct ddsp_bogus_dsq_fail *skel = ctx;
 	struct bpf_link *link;
 
-	link = bpf_map__attach_struct_ops(skel->maps.ddsp_bogus_dsq_fail_ops);
-	SCX_FAIL_IF(!link, "Failed to attach struct_ops");
+	SCX_ATTACH(skel, link, ddsp_bogus_dsq_fail_ops);
 
 	sleep(1);
 
@@ -41,12 +28,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct ddsp_bogus_dsq_fail *skel = ctx;
-
-	ddsp_bogus_dsq_fail__destroy(skel);
-}
+SCX_SKEL_CLEANUP(ddsp_bogus_dsq_fail)
 
 struct scx_test ddsp_bogus_dsq_fail = {
 	.name = "ddsp_bogus_dsq_fail",
diff --git a/tools/testing/selftests/sched_ext/ddsp_vtimelocal_fail.c b/tools/testing/selftests/sched_ext/ddsp_vtimelocal_fail.c
index af9ce4ee8baa..bc9dd086380b 100644
--- a/tools/testing/selftests/sched_ext/ddsp_vtimelocal_fail.c
+++ b/tools/testing/selftests/sched_ext/ddsp_vtimelocal_fail.c
@@ -10,27 +10,14 @@
 #include "ddsp_vtimelocal_fail.bpf.skel.h"
 #include "scx_test.h"
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct ddsp_vtimelocal_fail *skel;
-
-	skel = ddsp_vtimelocal_fail__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(ddsp_vtimelocal_fail__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(ddsp_vtimelocal_fail)
 
 static enum scx_test_status run(void *ctx)
 {
 	struct ddsp_vtimelocal_fail *skel = ctx;
 	struct bpf_link *link;
 
-	link = bpf_map__attach_struct_ops(skel->maps.ddsp_vtimelocal_fail_ops);
-	SCX_FAIL_IF(!link, "Failed to attach struct_ops");
+	SCX_ATTACH(skel, link, ddsp_vtimelocal_fail_ops);
 
 	sleep(1);
 
@@ -40,12 +27,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct ddsp_vtimelocal_fail *skel = ctx;
-
-	ddsp_vtimelocal_fail__destroy(skel);
-}
+SCX_SKEL_CLEANUP(ddsp_vtimelocal_fail)
 
 struct scx_test ddsp_vtimelocal_fail = {
 	.name = "ddsp_vtimelocal_fail",
diff --git a/tools/testing/selftests/sched_ext/dequeue.c b/tools/testing/selftests/sched_ext/dequeue.c
index 383d06e972a4..f2707f769140 100644
--- a/tools/testing/selftests/sched_ext/dequeue.c
+++ b/tools/testing/selftests/sched_ext/dequeue.c
@@ -257,12 +257,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct dequeue *skel = ctx;
-
-	dequeue__destroy(skel);
-}
+SCX_SKEL_CLEANUP(dequeue)
 
 struct scx_test dequeue_test = {
 	.name = "dequeue",
diff --git a/tools/testing/selftests/sched_ext/dequeue_iter.c b/tools/testing/selftests/sched_ext/dequeue_iter.c
index f60711bf3b39..845fee90b079 100644
--- a/tools/testing/selftests/sched_ext/dequeue_iter.c
+++ b/tools/testing/selftests/sched_ext/dequeue_iter.c
@@ -21,19 +21,7 @@ static unsigned long long now_ms(void)
 	return ts.tv_sec * 1000ULL + ts.tv_nsec / 1000000;
 }
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct dequeue_iter *skel;
-
-	skel = dequeue_iter__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(dequeue_iter__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(dequeue_iter)
 
 static enum scx_test_status run(void *ctx)
 {
@@ -41,8 +29,7 @@ static enum scx_test_status run(void *ctx)
 	struct bpf_link *link;
 	unsigned long long end;
 
-	link = bpf_map__attach_struct_ops(skel->maps.dequeue_iter_ops);
-	SCX_FAIL_IF(!link, "Failed to attach scheduler");
+	SCX_ATTACH(skel, link, dequeue_iter_ops);
 
 	end = now_ms() + DQ_DEADLINE_MS;
 	while (skel->bss->dq_count < DQ_TARGET && !UEI_EXITED(skel, uei) &&
@@ -62,12 +49,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct dequeue_iter *skel = ctx;
-
-	dequeue_iter__destroy(skel);
-}
+SCX_SKEL_CLEANUP(dequeue_iter)
 
 struct scx_test dequeue_iter = {
 	.name = "dequeue_iter",
diff --git a/tools/testing/selftests/sched_ext/dequeue_remote.c b/tools/testing/selftests/sched_ext/dequeue_remote.c
index aab6dfb2d64f..92753cc60710 100644
--- a/tools/testing/selftests/sched_ext/dequeue_remote.c
+++ b/tools/testing/selftests/sched_ext/dequeue_remote.c
@@ -210,12 +210,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct dequeue_remote *skel = ctx;
-
-	dequeue_remote__destroy(skel);
-}
+SCX_SKEL_CLEANUP(dequeue_remote)
 
 struct scx_test dequeue_remote_test = {
 	.name = "dequeue_remote",
diff --git a/tools/testing/selftests/sched_ext/dsp_local_on.c b/tools/testing/selftests/sched_ext/dsp_local_on.c
index e1f2ce4abfe6..7e8a7c727417 100644
--- a/tools/testing/selftests/sched_ext/dsp_local_on.c
+++ b/tools/testing/selftests/sched_ext/dsp_local_on.c
@@ -29,8 +29,7 @@ static enum scx_test_status run(void *ctx)
 	struct dsp_local_on *skel = ctx;
 	struct bpf_link *link;
 
-	link = bpf_map__attach_struct_ops(skel->maps.dsp_local_on_ops);
-	SCX_FAIL_IF(!link, "Failed to attach struct_ops");
+	SCX_ATTACH(skel, link, dsp_local_on_ops);
 
 	/* Just sleeping is fine, plenty of scheduling events happening */
 	sleep(1);
@@ -42,12 +41,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct dsp_local_on *skel = ctx;
-
-	dsp_local_on__destroy(skel);
-}
+SCX_SKEL_CLEANUP(dsp_local_on)
 
 struct scx_test dsp_local_on = {
 	.name = "dsp_local_on",
diff --git a/tools/testing/selftests/sched_ext/enable_cmask.c b/tools/testing/selftests/sched_ext/enable_cmask.c
index 556bcad4431d..6b280da84dc9 100644
--- a/tools/testing/selftests/sched_ext/enable_cmask.c
+++ b/tools/testing/selftests/sched_ext/enable_cmask.c
@@ -93,8 +93,7 @@ static enum scx_test_status run(void *ctx)
 	SCX_ENUM_INIT(skel);
 	SCX_FAIL_IF(enable_cmask__load(skel), "Failed to load skel");
 
-	link = bpf_map__attach_struct_ops(skel->maps.enable_cmask_ops);
-	SCX_FAIL_IF(!link, "Failed to attach struct_ops");
+	SCX_ATTACH(skel, link, enable_cmask_ops);
 
 	for (i = 0; i < NR_CHILDREN; i++) {
 		pids[i] = fork();
diff --git a/tools/testing/selftests/sched_ext/enq_cpu_selected.c b/tools/testing/selftests/sched_ext/enq_cpu_selected.c
index 1204671e2fba..23132770f9e3 100644
--- a/tools/testing/selftests/sched_ext/enq_cpu_selected.c
+++ b/tools/testing/selftests/sched_ext/enq_cpu_selected.c
@@ -147,8 +147,7 @@ static enum scx_test_status run(void *ctx)
 	struct bpf_link *link;
 	int i;
 
-	link = bpf_map__attach_struct_ops(skel->maps.enq_cpu_selected_ops);
-	SCX_FAIL_IF(!link, "Failed to attach scheduler");
+	SCX_ATTACH(skel, link, enq_cpu_selected_ops);
 
 	for (i = 0; i < nr_pairs; i++) {
 		if (spawn_pair(&pids[i * 2], &masks[i * 2])) {
@@ -198,12 +197,7 @@ static enum scx_test_status run(void *ctx)
 	return ret;
 }
 
-static void cleanup(void *ctx)
-{
-	struct enq_cpu_selected *skel = ctx;
-
-	enq_cpu_selected__destroy(skel);
-}
+SCX_SKEL_CLEANUP(enq_cpu_selected)
 
 struct scx_test enq_cpu_selected = {
 	.name = "enq_cpu_selected",
diff --git a/tools/testing/selftests/sched_ext/enq_last_no_enq_fails.c b/tools/testing/selftests/sched_ext/enq_last_no_enq_fails.c
index d3387ae03679..1b046f457541 100644
--- a/tools/testing/selftests/sched_ext/enq_last_no_enq_fails.c
+++ b/tools/testing/selftests/sched_ext/enq_last_no_enq_fails.c
@@ -11,19 +11,7 @@
 #include "enq_last_no_enq_fails.bpf.skel.h"
 #include "scx_test.h"
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct enq_last_no_enq_fails *skel;
-
-	skel = enq_last_no_enq_fails__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(enq_last_no_enq_fails__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(enq_last_no_enq_fails)
 
 static enum scx_test_status run(void *ctx)
 {
@@ -45,12 +33,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct enq_last_no_enq_fails *skel = ctx;
-
-	enq_last_no_enq_fails__destroy(skel);
-}
+SCX_SKEL_CLEANUP(enq_last_no_enq_fails)
 
 struct scx_test enq_last_no_enq_fails = {
 	.name = "enq_last_no_enq_fails",
diff --git a/tools/testing/selftests/sched_ext/enq_select_cpu.c b/tools/testing/selftests/sched_ext/enq_select_cpu.c
index 340c6f8b86da..0c4117bdbadb 100644
--- a/tools/testing/selftests/sched_ext/enq_select_cpu.c
+++ b/tools/testing/selftests/sched_ext/enq_select_cpu.c
@@ -11,19 +11,7 @@
 #include "enq_select_cpu.bpf.skel.h"
 #include "scx_test.h"
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct enq_select_cpu *skel;
-
-	skel = enq_select_cpu__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(enq_select_cpu__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(enq_select_cpu)
 
 static int test_select_cpu_from_user(const struct enq_select_cpu *skel)
 {
@@ -54,11 +42,7 @@ static enum scx_test_status run(void *ctx)
 	struct enq_select_cpu *skel = ctx;
 	struct bpf_link *link;
 
-	link = bpf_map__attach_struct_ops(skel->maps.enq_select_cpu_ops);
-	if (!link) {
-		SCX_ERR("Failed to attach scheduler");
-		return SCX_TEST_FAIL;
-	}
+	SCX_ATTACH(skel, link, enq_select_cpu_ops);
 
 	/* Pick an idle CPU from user-space */
 	SCX_FAIL_IF(test_select_cpu_from_user(skel), "Failed to pick idle CPU");
@@ -71,12 +55,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct enq_select_cpu *skel = ctx;
-
-	enq_select_cpu__destroy(skel);
-}
+SCX_SKEL_CLEANUP(enq_select_cpu)
 
 struct scx_test enq_select_cpu = {
 	.name = "enq_select_cpu",
diff --git a/tools/testing/selftests/sched_ext/init_enable_count.c b/tools/testing/selftests/sched_ext/init_enable_count.c
index c4a57038a1d6..f9547539cf9c 100644
--- a/tools/testing/selftests/sched_ext/init_enable_count.c
+++ b/tools/testing/selftests/sched_ext/init_enable_count.c
@@ -66,8 +66,7 @@ static enum scx_test_status run_test(bool global)
 	}
 	close(pipe_fds[0]);
 
-	link = bpf_map__attach_struct_ops(skel->maps.init_enable_count_ops);
-	SCX_FAIL_IF(!link, "Failed to attach struct_ops");
+	SCX_ATTACH(skel, link, init_enable_count_ops);
 
 	/* Signal all pre-forked children to exit. */
 	close(pipe_fds[1]);
@@ -87,8 +86,7 @@ static enum scx_test_status run_test(bool global)
 	SCX_GE(skel->bss->init_task_cnt, num_pre_forks);
 	SCX_GE(skel->bss->exit_task_cnt, num_pre_forks);
 
-	link = bpf_map__attach_struct_ops(skel->maps.init_enable_count_ops);
-	SCX_FAIL_IF(!link, "Failed to attach struct_ops");
+	SCX_ATTACH(skel, link, init_enable_count_ops);
 
 	/* SCHED_EXT children */
 	for (i = 0; i < num_children; i++) {
diff --git a/tools/testing/selftests/sched_ext/maximal.c b/tools/testing/selftests/sched_ext/maximal.c
index 6c6b80e0446e..22c9be670d7d 100644
--- a/tools/testing/selftests/sched_ext/maximal.c
+++ b/tools/testing/selftests/sched_ext/maximal.c
@@ -32,8 +32,7 @@ static enum scx_test_status run(void *ctx)
 	struct maximal *skel = ctx;
 	struct bpf_link *link;
 
-	link = bpf_map__attach_struct_ops(skel->maps.maximal_ops);
-	SCX_FAIL_IF(!link, "Failed to attach scheduler");
+	SCX_ATTACH(skel, link, maximal_ops);
 
 	SCX_ASSERT_ALIVE(skel, uei);
 
@@ -42,12 +41,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct maximal *skel = ctx;
-
-	maximal__destroy(skel);
-}
+SCX_SKEL_CLEANUP(maximal)
 
 struct scx_test maximal = {
 	.name = "maximal",
diff --git a/tools/testing/selftests/sched_ext/minimal.c b/tools/testing/selftests/sched_ext/minimal.c
index 89f7261757ff..9ca4980d7710 100644
--- a/tools/testing/selftests/sched_ext/minimal.c
+++ b/tools/testing/selftests/sched_ext/minimal.c
@@ -11,42 +11,21 @@
 #include "minimal.bpf.skel.h"
 #include "scx_test.h"
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct minimal *skel;
-
-	skel = minimal__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(minimal__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(minimal)
 
 static enum scx_test_status run(void *ctx)
 {
 	struct minimal *skel = ctx;
 	struct bpf_link *link;
 
-	link = bpf_map__attach_struct_ops(skel->maps.minimal_ops);
-	if (!link) {
-		SCX_ERR("Failed to attach scheduler");
-		return SCX_TEST_FAIL;
-	}
+	SCX_ATTACH(skel, link, minimal_ops);
 
 	bpf_link__destroy(link);
 
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct minimal *skel = ctx;
-
-	minimal__destroy(skel);
-}
+SCX_SKEL_CLEANUP(minimal)
 
 struct scx_test minimal = {
 	.name = "minimal",
diff --git a/tools/testing/selftests/sched_ext/numa.c b/tools/testing/selftests/sched_ext/numa.c
index b060c3b65c82..f9d281d473ef 100644
--- a/tools/testing/selftests/sched_ext/numa.c
+++ b/tools/testing/selftests/sched_ext/numa.c
@@ -30,8 +30,7 @@ static enum scx_test_status run(void *ctx)
 	struct numa *skel = ctx;
 	struct bpf_link *link;
 
-	link = bpf_map__attach_struct_ops(skel->maps.numa_ops);
-	SCX_FAIL_IF(!link, "Failed to attach scheduler");
+	SCX_ATTACH(skel, link, numa_ops);
 
 	/* Just sleeping is fine, plenty of scheduling events happening */
 	sleep(1);
@@ -42,12 +41,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct numa *skel = ctx;
-
-	numa__destroy(skel);
-}
+SCX_SKEL_CLEANUP(numa)
 
 struct scx_test numa = {
 	.name = "numa",
diff --git a/tools/testing/selftests/sched_ext/peek_dsq.c b/tools/testing/selftests/sched_ext/peek_dsq.c
index a717384a3224..a7b7ca42d142 100644
--- a/tools/testing/selftests/sched_ext/peek_dsq.c
+++ b/tools/testing/selftests/sched_ext/peek_dsq.c
@@ -35,19 +35,7 @@ static void *workload_thread_fn(void *arg)
 	return NULL;
 }
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct peek_dsq *skel;
-
-	skel = peek_dsq__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(peek_dsq__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(peek_dsq)
 
 static int print_observed_pids(struct bpf_map *map, int max_samples, const char *dsq_name)
 {
diff --git a/tools/testing/selftests/sched_ext/prog_run.c b/tools/testing/selftests/sched_ext/prog_run.c
index 369c744ac06e..25c9cf6593db 100644
--- a/tools/testing/selftests/sched_ext/prog_run.c
+++ b/tools/testing/selftests/sched_ext/prog_run.c
@@ -11,19 +11,7 @@
 #include "prog_run.bpf.skel.h"
 #include "scx_test.h"
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct prog_run *skel;
-
-	skel = prog_run__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(prog_run__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(prog_run)
 
 static enum scx_test_status run(void *ctx)
 {
@@ -82,12 +70,7 @@ static enum scx_test_status run(void *ctx)
 	return status;
 }
 
-static void cleanup(void *ctx)
-{
-	struct prog_run *skel = ctx;
-
-	prog_run__destroy(skel);
-}
+SCX_SKEL_CLEANUP(prog_run)
 
 struct scx_test prog_run = {
 	.name = "prog_run",
diff --git a/tools/testing/selftests/sched_ext/select_cpu_dfl.c b/tools/testing/selftests/sched_ext/select_cpu_dfl.c
index 7e342c0cec65..a6e6a463994e 100644
--- a/tools/testing/selftests/sched_ext/select_cpu_dfl.c
+++ b/tools/testing/selftests/sched_ext/select_cpu_dfl.c
@@ -50,8 +50,7 @@ static enum scx_test_status run(void *ctx)
 	pid_t pids[NUM_CHILDREN];
 	int i, status, nforked = 0;
 
-	tctx->link = bpf_map__attach_struct_ops(tctx->skel->maps.select_cpu_dfl_ops);
-	SCX_FAIL_IF(!tctx->link, "Failed to attach scheduler");
+	SCX_ATTACH(tctx->skel, tctx->link, select_cpu_dfl_ops);
 
 	for (i = 0; i < NUM_CHILDREN; i++) {
 		pids[i] = fork();
diff --git a/tools/testing/selftests/sched_ext/select_cpu_dfl_nodispatch.c b/tools/testing/selftests/sched_ext/select_cpu_dfl_nodispatch.c
index 9b5d232efb7f..0ce91ab9e59e 100644
--- a/tools/testing/selftests/sched_ext/select_cpu_dfl_nodispatch.c
+++ b/tools/testing/selftests/sched_ext/select_cpu_dfl_nodispatch.c
@@ -13,19 +13,7 @@
 
 #define NUM_CHILDREN 1028
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct select_cpu_dfl_nodispatch *skel;
-
-	skel = select_cpu_dfl_nodispatch__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(select_cpu_dfl_nodispatch__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(select_cpu_dfl_nodispatch)
 
 static enum scx_test_status run(void *ctx)
 {
@@ -34,8 +22,7 @@ static enum scx_test_status run(void *ctx)
 	pid_t pids[NUM_CHILDREN];
 	int i, status;
 
-	link = bpf_map__attach_struct_ops(skel->maps.select_cpu_dfl_nodispatch_ops);
-	SCX_FAIL_IF(!link, "Failed to attach scheduler");
+	SCX_ATTACH(skel, link, select_cpu_dfl_nodispatch_ops);
 
 	for (i = 0; i < NUM_CHILDREN; i++) {
 		pids[i] = fork();
@@ -57,12 +44,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct select_cpu_dfl_nodispatch *skel = ctx;
-
-	select_cpu_dfl_nodispatch__destroy(skel);
-}
+SCX_SKEL_CLEANUP(select_cpu_dfl_nodispatch)
 
 struct scx_test select_cpu_dfl_nodispatch = {
 	.name = "select_cpu_dfl_nodispatch",
diff --git a/tools/testing/selftests/sched_ext/select_cpu_dispatch.c b/tools/testing/selftests/sched_ext/select_cpu_dispatch.c
index 80283dbc41b7..cb20cd308ae2 100644
--- a/tools/testing/selftests/sched_ext/select_cpu_dispatch.c
+++ b/tools/testing/selftests/sched_ext/select_cpu_dispatch.c
@@ -13,19 +13,7 @@
 
 #define NUM_CHILDREN 1028
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct select_cpu_dispatch *skel;
-
-	skel = select_cpu_dispatch__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(select_cpu_dispatch__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(select_cpu_dispatch)
 
 static enum scx_test_status run(void *ctx)
 {
@@ -34,8 +22,7 @@ static enum scx_test_status run(void *ctx)
 	pid_t pids[NUM_CHILDREN];
 	int i, status;
 
-	link = bpf_map__attach_struct_ops(skel->maps.select_cpu_dispatch_ops);
-	SCX_FAIL_IF(!link, "Failed to attach scheduler");
+	SCX_ATTACH(skel, link, select_cpu_dispatch_ops);
 
 	for (i = 0; i < NUM_CHILDREN; i++) {
 		pids[i] = fork();
@@ -55,12 +42,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct select_cpu_dispatch *skel = ctx;
-
-	select_cpu_dispatch__destroy(skel);
-}
+SCX_SKEL_CLEANUP(select_cpu_dispatch)
 
 struct scx_test select_cpu_dispatch = {
 	.name = "select_cpu_dispatch",
diff --git a/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.c b/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.c
index 5e72ebbc90a5..f4fbe33d267c 100644
--- a/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.c
+++ b/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.c
@@ -11,27 +11,14 @@
 #include "select_cpu_dispatch_bad_dsq.bpf.skel.h"
 #include "scx_test.h"
 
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
+SCX_SKEL_SETUP(select_cpu_dispatch_bad_dsq)
 
 static enum scx_test_status run(void *ctx)
 {
 	struct select_cpu_dispatch_bad_dsq *skel = ctx;
 	struct bpf_link *link;
 
-	link = bpf_map__attach_struct_ops(skel->maps.select_cpu_dispatch_bad_dsq_ops);
-	SCX_FAIL_IF(!link, "Failed to attach scheduler");
+	SCX_ATTACH(skel, link, select_cpu_dispatch_bad_dsq_ops);
 
 	sleep(1);
 
@@ -41,12 +28,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct select_cpu_dispatch_bad_dsq *skel = ctx;
-
-	select_cpu_dispatch_bad_dsq__destroy(skel);
-}
+SCX_SKEL_CLEANUP(select_cpu_dispatch_bad_dsq)
 
 struct scx_test select_cpu_dispatch_bad_dsq = {
 	.name = "select_cpu_dispatch_bad_dsq",
diff --git a/tools/testing/selftests/sched_ext/select_cpu_dispatch_dbl_dsp.c b/tools/testing/selftests/sched_ext/select_cpu_dispatch_dbl_dsp.c
index aa85949478bc..ab038cc0a69c 100644
--- a/tools/testing/selftests/sched_ext/select_cpu_dispatch_dbl_dsp.c
+++ b/tools/testing/selftests/sched_ext/select_cpu_dispatch_dbl_dsp.c
@@ -11,27 +11,14 @@
 #include "select_cpu_dispatch_dbl_dsp.bpf.skel.h"
 #include "scx_test.h"
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct select_cpu_dispatch_dbl_dsp *skel;
-
-	skel = select_cpu_dispatch_dbl_dsp__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(select_cpu_dispatch_dbl_dsp__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(select_cpu_dispatch_dbl_dsp)
 
 static enum scx_test_status run(void *ctx)
 {
 	struct select_cpu_dispatch_dbl_dsp *skel = ctx;
 	struct bpf_link *link;
 
-	link = bpf_map__attach_struct_ops(skel->maps.select_cpu_dispatch_dbl_dsp_ops);
-	SCX_FAIL_IF(!link, "Failed to attach scheduler");
+	SCX_ATTACH(skel, link, select_cpu_dispatch_dbl_dsp_ops);
 
 	sleep(1);
 
@@ -41,12 +28,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct select_cpu_dispatch_dbl_dsp *skel = ctx;
-
-	select_cpu_dispatch_dbl_dsp__destroy(skel);
-}
+SCX_SKEL_CLEANUP(select_cpu_dispatch_dbl_dsp)
 
 struct scx_test select_cpu_dispatch_dbl_dsp = {
 	.name = "select_cpu_dispatch_dbl_dsp",
diff --git a/tools/testing/selftests/sched_ext/select_cpu_vtime.c b/tools/testing/selftests/sched_ext/select_cpu_vtime.c
index 1e9b5c9bfff1..7afd84afe541 100644
--- a/tools/testing/selftests/sched_ext/select_cpu_vtime.c
+++ b/tools/testing/selftests/sched_ext/select_cpu_vtime.c
@@ -11,19 +11,7 @@
 #include "select_cpu_vtime.bpf.skel.h"
 #include "scx_test.h"
 
-static enum scx_test_status setup(void **ctx)
-{
-	struct select_cpu_vtime *skel;
-
-	skel = select_cpu_vtime__open();
-	SCX_FAIL_IF(!skel, "Failed to open");
-	SCX_ENUM_INIT(skel);
-	SCX_FAIL_IF(select_cpu_vtime__load(skel), "Failed to load skel");
-
-	*ctx = skel;
-
-	return SCX_TEST_PASS;
-}
+SCX_SKEL_SETUP(select_cpu_vtime)
 
 static enum scx_test_status run(void *ctx)
 {
@@ -32,8 +20,7 @@ static enum scx_test_status run(void *ctx)
 
 	SCX_ASSERT(!skel->bss->consumed);
 
-	link = bpf_map__attach_struct_ops(skel->maps.select_cpu_vtime_ops);
-	SCX_FAIL_IF(!link, "Failed to attach scheduler");
+	SCX_ATTACH(skel, link, select_cpu_vtime_ops);
 
 	sleep(1);
 
@@ -44,12 +31,7 @@ static enum scx_test_status run(void *ctx)
 	return SCX_TEST_PASS;
 }
 
-static void cleanup(void *ctx)
-{
-	struct select_cpu_vtime *skel = ctx;
-
-	select_cpu_vtime__destroy(skel);
-}
+SCX_SKEL_CLEANUP(select_cpu_vtime)
 
 struct scx_test select_cpu_vtime = {
 	.name = "select_cpu_vtime",
diff --git a/tools/testing/selftests/sched_ext/total_bw.c b/tools/testing/selftests/sched_ext/total_bw.c
index 2af01cee90cc..2e75d88537fa 100644
--- a/tools/testing/selftests/sched_ext/total_bw.c
+++ b/tools/testing/selftests/sched_ext/total_bw.c
@@ -315,11 +315,7 @@ static enum scx_test_status run(void *ctx)
 	int i;
 
 	/* Test scenario 2: BPF program loaded */
-	link = bpf_map__attach_struct_ops(test_ctx->skel->maps.minimal_ops);
-	if (!link) {
-		SCX_ERR("Failed to attach scheduler");
-		return SCX_TEST_FAIL;
-	}
+	SCX_ATTACH(test_ctx->skel, link, minimal_ops);
 
 	fprintf(stderr, "BPF program loaded, reading total_bw values\n");
 	if (fetch_verify_total_bw(loaded_bw, test_ctx->nr_cpus) < 0) {
-- 
2.56.0

