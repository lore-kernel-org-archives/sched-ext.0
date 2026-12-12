Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039868;
	b=ckIssPeoBAjuKMWOIUNMZ9OKBdcZFS/BKoEFIN2/bxQA++KkFQk/5WjK4dh6b6LQVYTc
	 bzkK+je5TVSViK3uS9hzPA1pfDcO1bFSGGyrc8wmyhktviVd+HsoNErd1agrIrWP4SoJV
	 W0GGfsylN9USCAwkFXhrmB8DLrPDMLTPreeYepdBR10Z6otUQOJkxKKMcBe7aJ9vO6glh
	 4WuFAmi8DRVHXbDjaanHbyZ+QL1YmS7WtcwUUhFg/509eDHqYQN1/t8eKuJu2vasS5C2d
	 Mei32WQW3VOGDFRr60gDVYWkK+JH4BOIMn/hj1Nw0FGweb7Bi2djq0U1x2wlTpXnfgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039868;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bpFswedSxEHkw8X9hdmErd3zL2GbYLU5mdRcjkUPkrI=;
	b=zFCHut6Q2qTu8ZLEBbFrYjUh5RnI1WKLXtBSxvXDjeQndkjJUhSUftkY7dnD2YJmP//h
	 /qz+symbh5FuFiI4O1Ngj6CFka6MfUYdJlXrSoiXOmJhsAc5c/gpcPB6RMmOh8VDk5qxf
	 eIMNu/nL5kv7b8z2U/ncgywuYH1T0THpaA65VUB+jRhUr7+DGyFGH1ihSUaD1Sx1R0uKr
	 UXXvXXGg32zRjOiNUCRRfVwP8jWUbSYLomVCWydhm8Onq01e3/auSWcrMJyMp+Qug+vyj
	 awCR3AfbEv2s+vp2zVNU2d0GZo1DNUVOgyW3ESEQVHzknRD8CANu1IMftUJmA15nc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=EuGPLV+o;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7D3606A32D
	for <sched-ext@lists.linux.dev>; Sat, 12 Dec 2026 01:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C7D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=EuGPLV+o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=bpFswedSxEHkw8X9hdmErd3zL2GbYLU5mdRcjkUPkrI=;
	t=1797039867; x=2112399867; b=EuGPLV+ocKGcz4pqyjp35S4pbbY7jEtJ0cURAqTCKMY2zmA
	+rOqDBRYEGY/gMG3wb5siXHIIERvNQjiH9hOgQA3lxvgGxhadG/mllqw/8MmNLVS8ta/E75zgVTas
	BoUJg4TrvhYTObAvGvEoxpUZIJyK4AcFinjiNwaxBSoGJttA1ihGImcCfFnYzCtT2X5YBAiu3rKlM
	L+PylVXeMZKeZ9j6p2Y2HyBSRw8CM5b7dBR6nU60EyEWzzzY7w4v4qir5Nt0Ux7pN2NLLiXtrD2yA
	peAmqxgEvBvMIp3Ji4tdVmCGsfPOuBoCTp4Y01j8ef1xeNG9c5UvcXSvjbjC95Gw==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xcC9w-000000056Ic-0CVg;
	Sat, 12 Dec 2026 02:44:24 +0100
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
Subject: [PATCH v5 2/7] selftests/sched_ext: Share common test helpers in util.c
Date: Sat, 12 Dec 2026 10:44:01 +0900
Message-ID: <20261212014406.2730744-3-changwoo@igalia.com>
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

sub_core_caps.c and cgroup_nr_cpus.c each carry a cgroup id lookup, and
sub_core_caps.c also has a monotonic clock read and a wait for a task to
sleep. Move them into util.c, so that the two tests share the lookup and
new tests can use all three.

Also add scx_test_set_policy(), which switches the calling task's
scheduling policy, and scx_test_run_prog(), which runs a BPF program on
the calling task with BPF_PROG_TEST_RUN and returns its result.

Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 tools/testing/selftests/sched_ext/Makefile    |  2 +-
 .../selftests/sched_ext/cgroup_nr_cpus.c      | 26 +-----
 .../selftests/sched_ext/sub_core_caps.c       | 69 ++--------------
 tools/testing/selftests/sched_ext/util.c      | 82 +++++++++++++++++++
 tools/testing/selftests/sched_ext/util.h      |  8 ++
 5 files changed, 101 insertions(+), 86 deletions(-)

diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/selftests/sched_ext/Makefile
index fe63dbd53f56..71fa60b8462c 100644
--- a/tools/testing/selftests/sched_ext/Makefile
+++ b/tools/testing/selftests/sched_ext/Makefile
@@ -220,7 +220,7 @@ $(testcase-targets): $(SCXOBJ_DIR)/%.o: %.c $(SCXOBJ_DIR)/runner.o $(all_test_bp
 	$(eval test=$(patsubst %.o,%.c,$(notdir $@)))
 	$(CC) $(CFLAGS) -c $< -o $@
 
-$(SCXOBJ_DIR)/util.o: util.c | $(SCXOBJ_DIR)
+$(SCXOBJ_DIR)/util.o: util.c | $(SCXOBJ_DIR) $(BPFOBJ)
 	$(CC) $(CFLAGS) -c $< -o $@
 
 $(OUTPUT)/runner: $(SCXOBJ_DIR)/runner.o $(SCXOBJ_DIR)/util.o $(BPFOBJ) $(LIBCGROUP_O) $(testcase-targets)
diff --git a/tools/testing/selftests/sched_ext/cgroup_nr_cpus.c b/tools/testing/selftests/sched_ext/cgroup_nr_cpus.c
index 1475a8b3f05f..f760cf65600b 100644
--- a/tools/testing/selftests/sched_ext/cgroup_nr_cpus.c
+++ b/tools/testing/selftests/sched_ext/cgroup_nr_cpus.c
@@ -22,6 +22,7 @@
 #include "cgroup_nr_cpus.bpf.skel.h"
 #include "cgroup_util.h"
 #include "scx_test.h"
+#include "util.h"
 
 /*
  * Hierarchy under the cgroup2 root, all with the cpu controller enabled so
@@ -53,27 +54,6 @@ static int join_path(char *dst, size_t dst_size, const char *parent, const char
 	return 0;
 }
 
-static u64 cgroup_id(const char *path)
-{
-	union {
-		u64 id;
-		unsigned char bytes[8];
-	} id = {};
-	struct file_handle *handle;
-	int mount_id, ret;
-
-	handle = calloc(1, sizeof(*handle) + sizeof(id));
-	if (!handle)
-		return 0;
-	handle->handle_bytes = sizeof(id);
-	ret = name_to_handle_at(AT_FDCWD, path, handle, &mount_id, 0);
-	if (!ret && handle->handle_bytes == sizeof(id))
-		memcpy(id.bytes, handle->f_handle, sizeof(id));
-	free(handle);
-
-	return ret ? 0 : id.id;
-}
-
 /*
  * Parse a cpulist such as "0-3,8,10-11". Return the number of CPUs and the
  * lowest and highest CPU in @first and @last, or -errno on failure.
@@ -145,7 +125,7 @@ static int kfunc_nr_cpus(struct cgroup_nr_cpus_ctx *ctx, const char *path, s64 *
 	u64 cgid;
 	int err;
 
-	cgid = cgroup_id(path);
+	cgid = scx_test_cgroup_id(path);
 	if (!cgid) {
 		SCX_ERR("Failed to read cgroup ID of %s", path);
 		return -ENOENT;
@@ -334,7 +314,7 @@ static enum scx_test_status run(void *arg)
 		goto out;
 	}
 
-	ctx.skel->bss->init_cgid = cgroup_id(ctx.leaf);
+	ctx.skel->bss->init_cgid = scx_test_cgroup_id(ctx.leaf);
 	if (!ctx.skel->bss->init_cgid) {
 		SCX_ERR("Failed to read cgroup ID of %s", ctx.leaf);
 		goto out;
diff --git a/tools/testing/selftests/sched_ext/sub_core_caps.c b/tools/testing/selftests/sched_ext/sub_core_caps.c
index ce0d17434447..faa1609c2626 100644
--- a/tools/testing/selftests/sched_ext/sub_core_caps.c
+++ b/tools/testing/selftests/sched_ext/sub_core_caps.c
@@ -27,6 +27,7 @@
 
 #include "cgroup_util.h"
 #include "scx_test.h"
+#include "util.h"
 #include "sub_core_caps_root.bpf.skel.h"
 #include "sub_core_caps_sub.bpf.skel.h"
 
@@ -72,14 +73,6 @@ static pid_t gettid_sys(void)
 	return syscall(SYS_gettid);
 }
 
-static u64 now_ns(void)
-{
-	struct timespec ts;
-
-	clock_gettime(CLOCK_MONOTONIC, &ts);
-	return (u64)ts.tv_sec * 1000000000ULL + ts.tv_nsec;
-}
-
 static int pin_current(int cpu)
 {
 	cpu_set_t set;
@@ -96,27 +89,6 @@ static int switch_pid_to_ext(pid_t pid)
 	return sched_setscheduler(pid, SCHED_EXT, &sp);
 }
 
-static u64 get_cgroup_id(const char *path)
-{
-	union {
-		u64 id;
-		unsigned char bytes[8];
-	} id = {};
-	struct file_handle *handle;
-	int mount_id, ret;
-
-	handle = calloc(1, sizeof(*handle) + sizeof(id));
-	if (!handle)
-		return 0;
-	handle->handle_bytes = sizeof(id);
-	ret = name_to_handle_at(AT_FDCWD, path, handle, &mount_id, 0);
-	if (!ret && handle->handle_bytes == sizeof(id))
-		memcpy(id.bytes, handle->f_handle, sizeof(id));
-	free(handle);
-
-	return ret ? 0 : id.id;
-}
-
 static int find_smt_pair(const cpu_set_t *allowed, int *sib0, int *sib1,
 			 int *ctrl_cpu)
 {
@@ -182,33 +154,6 @@ static int find_smt_pair(const cpu_set_t *allowed, int *sib0, int *sib1,
 	return -ENOENT;
 }
 
-static bool wait_pid_sleeping(pid_t pid, u64 timeout_ms)
-{
-	char path[64], buf[256];
-	u64 deadline = now_ns() + timeout_ms * 1000000ULL;
-
-	snprintf(path, sizeof(path), "/proc/%d/stat", pid);
-	while (now_ns() < deadline) {
-		int fd = open(path, O_RDONLY);
-
-		if (fd >= 0) {
-			ssize_t n = read(fd, buf, sizeof(buf) - 1);
-
-			close(fd);
-			if (n > 0) {
-				char *rp;
-
-				buf[n] = '\0';
-				rp = strrchr(buf, ')');
-				if (rp && rp[1] == ' ' && rp[2] == 'S')
-					return true;
-			}
-		}
-		usleep(500);
-	}
-	return false;
-}
-
 static void *root_worker_fn(void *arg)
 {
 	struct worker_arg *wa = arg;
@@ -236,9 +181,9 @@ static void *root_worker_fn(void *arg)
 
 static bool wait_u64_nonzero(u64 *ptr, u64 timeout_ms)
 {
-	u64 deadline = now_ns() + timeout_ms * 1000000ULL;
+	u64 deadline = scx_test_now_ns() + timeout_ms * 1000000ULL;
 
-	while (now_ns() < deadline) {
+	while (scx_test_now_ns() < deadline) {
 		if (__atomic_load_n(ptr, __ATOMIC_ACQUIRE))
 			return true;
 		usleep(1000);
@@ -248,9 +193,9 @@ static bool wait_u64_nonzero(u64 *ptr, u64 timeout_ms)
 
 static bool wait_u32_nonzero(u32 *ptr, u64 timeout_ms)
 {
-	u64 deadline = now_ns() + timeout_ms * 1000000ULL;
+	u64 deadline = scx_test_now_ns() + timeout_ms * 1000000ULL;
 
-	while (now_ns() < deadline) {
+	while (scx_test_now_ns() < deadline) {
 		if (__atomic_load_n(ptr, __ATOMIC_ACQUIRE))
 			return true;
 		usleep(1000);
@@ -327,7 +272,7 @@ static enum scx_test_status setup(void **ctx_ptr)
 	}
 	ctx->cg_created = true;
 
-	ctx->sub_cgid = get_cgroup_id(ctx->sub_cg);
+	ctx->sub_cgid = scx_test_cgroup_id(ctx->sub_cg);
 	if (!ctx->sub_cgid) {
 		cg_destroy(ctx->sub_cg);
 		sched_setaffinity(0, sizeof(ctx->orig_mask), &ctx->orig_mask);
@@ -495,7 +440,7 @@ static enum scx_test_status run(void *ctx_ptr)
 		SCX_ERR("Sub worker handshake failed");
 		goto out;
 	}
-	if (!wait_pid_sleeping(sub_pid, WAIT_TIMEOUT_MS)) {
+	if (!scx_test_wait_pid_sleeping(sub_pid, WAIT_TIMEOUT_MS)) {
 		SCX_ERR("Sub worker did not enter sleep");
 		goto out;
 	}
diff --git a/tools/testing/selftests/sched_ext/util.c b/tools/testing/selftests/sched_ext/util.c
index c93fc5df552d..fbcc1cf6894c 100644
--- a/tools/testing/selftests/sched_ext/util.c
+++ b/tools/testing/selftests/sched_ext/util.c
@@ -3,6 +3,8 @@
  * Copyright (c) 2024 Meta Platforms, Inc. and affiliates.
  * Copyright (c) 2024 David Vernet <dvernet@meta.com>
  */
+#include <bpf/bpf.h>
+#include <bpf/libbpf.h>
 #include <errno.h>
 #include <fcntl.h>
 #include <sched.h>
@@ -12,6 +14,7 @@
 #include <string.h>
 #include <sys/prctl.h>
 #include <sys/wait.h>
+#include <time.h>
 #include <unistd.h>
 #include <zlib.h>
 
@@ -212,3 +215,82 @@ int scx_test_preempt_lazy_mode(void)
 
 	return config_preempt_lazy_mode();
 }
+
+/* Returns the cgroup id of @path, or 0 on failure */
+uint64_t scx_test_cgroup_id(const char *path)
+{
+	union {
+		uint64_t id;
+		unsigned char bytes[8];
+	} id = {};
+	struct file_handle *handle;
+	int mount_id, ret;
+
+	handle = calloc(1, sizeof(*handle) + sizeof(id));
+	if (!handle)
+		return 0;
+	handle->handle_bytes = sizeof(id);
+	ret = name_to_handle_at(AT_FDCWD, path, handle, &mount_id, 0);
+	if (!ret && handle->handle_bytes == sizeof(id))
+		memcpy(id.bytes, handle->f_handle, sizeof(id));
+	free(handle);
+
+	return ret ? 0 : id.id;
+}
+
+uint64_t scx_test_now_ns(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return (uint64_t)ts.tv_sec * 1000000000ULL + ts.tv_nsec;
+}
+
+/*
+ * Wait until @pid sleeps. /proc/PID/stat starts with "PID (COMM) STATE", and
+ * COMM may contain spaces and ')', so STATE follows the last ')'. 'S' means
+ * interruptible sleep.
+ */
+bool scx_test_wait_pid_sleeping(pid_t pid, uint64_t timeout_ms)
+{
+	char path[64], buf[256];
+	uint64_t deadline = scx_test_now_ns() + timeout_ms * 1000000ULL;
+
+	snprintf(path, sizeof(path), "/proc/%d/stat", pid);
+	while (scx_test_now_ns() < deadline) {
+		int fd = open(path, O_RDONLY);
+
+		if (fd >= 0) {
+			ssize_t n = read(fd, buf, sizeof(buf) - 1);
+
+			close(fd);
+			if (n > 0) {
+				char *rp;
+
+				buf[n] = '\0';
+				rp = strrchr(buf, ')');
+				if (rp && rp[1] == ' ' && rp[2] == 'S')
+					return true;
+			}
+		}
+		usleep(500);
+	}
+	return false;
+}
+
+/* Switch the calling task to @policy at priority 0 */
+int scx_test_set_policy(int policy)
+{
+	struct sched_param param = {};
+
+	return sched_setscheduler(0, policy, &param);
+}
+
+/* Run @prog on the calling task, return its result or the run's error */
+int scx_test_run_prog(struct bpf_program *prog)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, topts);
+
+	return bpf_prog_test_run_opts(bpf_program__fd(prog), &topts) ?:
+	       topts.retval;
+}
diff --git a/tools/testing/selftests/sched_ext/util.h b/tools/testing/selftests/sched_ext/util.h
index aac34fc4ef71..c0da6de3742d 100644
--- a/tools/testing/selftests/sched_ext/util.h
+++ b/tools/testing/selftests/sched_ext/util.h
@@ -8,8 +8,11 @@
 #define __SCX_TEST_UTIL_H__
 
 #include <stdbool.h>
+#include <stdint.h>
 #include <sys/types.h>
 
+struct bpf_program;
+
 struct scx_test_gated_worker {
 	pid_t pid;
 	int start_fd;
@@ -21,5 +24,10 @@ struct scx_test_gated_worker scx_test_spawn_gated_worker(int cpu, bool set_sched
 bool scx_test_start_gated_worker(struct scx_test_gated_worker *worker);
 void scx_test_stop_gated_worker(struct scx_test_gated_worker *worker);
 int scx_test_preempt_lazy_mode(void);
+uint64_t scx_test_cgroup_id(const char *path);
+uint64_t scx_test_now_ns(void);
+bool scx_test_wait_pid_sleeping(pid_t pid, uint64_t timeout_ms);
+int scx_test_set_policy(int policy);
+int scx_test_run_prog(struct bpf_program *prog);
 
 #endif // __SCX_TEST_UTIL_H__
-- 
2.56.1

