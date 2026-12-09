Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842196;
	b=Qlg6KQCPcw/toSreBRyab3l6TnMOaPGWvmz0ORNLCEnr/YDk7P8Scgw5Qu/gRZBwuax7
	 Z7rgnYcGK6tvcdNRhc3q9+FGZ5ZQPY+VcFNvexZLewMTJkfHVn6Azn4XXCTbICCYiassm
	 OzxDIHiGdaWsCd4vgwVmn/BYJeuzc34MY9l3eVoao1EJ6boQsBMw5RWqJoo8s2lPGWXLs
	 V4ZXlVshcioVr5j2Nd8O2Ks1XAF8TfjK7P2LNUqKsAbYyVLDOmlKGl7RWoNwCFJm7eD6s
	 YJC+HKD3w7SUPMIo1bLS0CFIN/xImu8Gz5QuDxOCjfXnnpZjR9HtIjanSQyWySrzr4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842196;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=26OsL4bisG0vnp2n9nTLMGHqF4iTZebtQOHe1xMzjog=;
	b=CHp1NnprumVDbzj07+4u4rHhElrEJAF0AfPXz0S9UZKNMC25bbJUSbgscA/mIc9pjOQK
	 wlwR872fMm4Gu4nYFzQ11QoHntCBVhEfQaKNN//VkANAV8ou+dxMJ/fNyBys+UPcdhBr4
	 9rhA44Zh1LckIAE5DZG6ASbmyluw/6HdDxXfL08Z/AnpceUJ++/a0p5GO/ktxhMqalZ3j
	 aHFICVCIFYFNKgLZSQlkhp1adZQiuIHyvRugam6mnwi5I3e2jwKJLSHhF24WJ2fbHp/yZ
	 VXLkspMwESts+z/p0U3jtTXzAM9j5LRZzlKR/DdvzL5woi8l3kKur5RloN74RDq/xqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BgJ8ao2B;
	arc=none smtp.remote-ip=91.218.175.38
Received: from mta0.migadu.com (out-38.mta0.migadu.com [91.218.175.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ED7606A32D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 18:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03ED7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BgJ8ao2B
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=3bdUiF3hQ8b48LeW7aMXQ2O6Ev9YNez1qrtKfSr5ewk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796842194; v=1; x=1797446994;
 b=BgJ8ao2BdRV2BJMLcNN+OrI+/RIUF1W4LCWDhHI2p9pWeCxqVm9rsf3i6tAhJ+iErOz2ffSK
 ci2YsaLEPgF3nwvUF0FDbVx+96C8W9WDRRaHnxC6rhG6dYBNeX1ubyEts5p8hLNl6jVtkzvb2UP
 0DXYse+yZz60fuo06bx440X0=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 7e111ff66e974c2e;
	Wed, 09 Dec 2026 18:49:54 +0000
X-Mizu-Trace-ID: 7e111ff66e974c2e
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	sched-ext@lists.linux.dev,
	"Jose E . Marchesi" <jose.marchesi@oracle.com>,
	David Faust <david.faust@oracle.com>
Subject: [PATCH bpf-next 3/3] selftests/bpf: Run the arena tests with GCC's __arena keyword
Date: Wed,  9 Dec 2026 10:49:14 -0800
Message-ID: <20261209184915.3323180-4-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209184915.3323180-1-vineet.gupta@linux.dev>
References: <20261209184915.3323180-1-vineet.gupta@linux.dev>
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

The remaining arena tests, and __skip_without_arena, check only for
clang's __BPF_FEATURE_ADDR_SPACE_CAST, so under GCC they build as empty
stubs or report SKIP.

Introduce GCC support by also accepting __BPF_FEATURE_ARENA. GCC defines
it only if its assembler supports addr_space_cast, so the tests that
spell the instruction in inline asm build too.

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 .../selftests/bpf/progs/arena_atomics.c       | 23 +++++++++++--------
 .../selftests/bpf/progs/arena_data_ptrs.c     |  2 +-
 .../testing/selftests/bpf/progs/arena_htab.c  |  3 ++-
 .../testing/selftests/bpf/progs/arena_kfunc.c |  2 +-
 .../testing/selftests/bpf/progs/arena_list.c  |  6 ++---
 .../testing/selftests/bpf/progs/arena_race.c  | 12 ++++++----
 .../selftests/bpf/progs/arena_spin_lock.c     |  6 +++--
 tools/testing/selftests/bpf/progs/bpf_misc.h  |  2 +-
 .../selftests/bpf/progs/linked_arena1.c       | 10 ++++----
 .../selftests/bpf/progs/linked_arena2.c       |  2 +-
 .../selftests/bpf/progs/plain_c_arena_htab.c  |  3 ++-
 .../selftests/bpf/progs/plain_c_arena_list.c  |  6 ++---
 .../selftests/bpf/progs/verifier_loop_need.c  |  2 +-
 13 files changed, 45 insertions(+), 34 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/arena_atomics.c b/tools/testing/selftests/bpf/progs/arena_atomics.c
index 869742da1524..e06dcdd576fa 100644
--- a/tools/testing/selftests/bpf/progs/arena_atomics.c
+++ b/tools/testing/selftests/bpf/progs/arena_atomics.c
@@ -21,14 +21,15 @@ struct {
 #endif
 } arena SEC(".maps");
 
-#if defined(ENABLE_ATOMICS_TESTS) && defined(__BPF_FEATURE_ADDR_SPACE_CAST)
+#if defined(ENABLE_ATOMICS_TESTS) &&				\
+	(defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA))
 bool skip_all_tests __attribute((__section__(".data"))) = false;
 #else
 bool skip_all_tests = true;
 #endif
 
-#if defined(ENABLE_ATOMICS_TESTS) &&		  \
-	defined(__BPF_FEATURE_ADDR_SPACE_CAST) && \
+#if defined(ENABLE_ATOMICS_TESTS) && \
+	(defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)) && \
 	(defined(__TARGET_ARCH_arm64) || \
 	 defined(__TARGET_ARCH_x86) || \
 	 (defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
@@ -225,7 +226,8 @@ int fetch_r0(const void *ctx)
 {
 	if (pid != (bpf_get_current_pid_tgid() >> 32))
 		return 0;
-#if defined(ENABLE_ATOMICS_TESTS) && defined(__BPF_FEATURE_ADDR_SPACE_CAST)
+#if defined(ENABLE_ATOMICS_TESTS) &&				\
+	(defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA))
 	asm volatile (
 	"r1 = %[fetch_src_r0_value] ll;"
 	"r1 = addr_space_cast(r1, 0, 1);"
@@ -279,9 +281,10 @@ __u64 __arena_global uaf_reread;
 /*
  * __BPF_FEATURE_ADDR_SPACE_CAST is required by the asm below, which spells
  * addr_space_cast textually. That and the mnemonic both arrived in LLVM 19.
+ * GCC defines __BPF_FEATURE_ARENA only if its assembler has the mnemonic.
  */
 #if defined(ENABLE_ATOMICS_TESTS) && !defined(__TARGET_ARCH_arm64) && \
-	defined(__BPF_FEATURE_ADDR_SPACE_CAST)
+	(defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA))
 /*
  * An access to the arena that faults ends the prog where its subprog can unwind. Where it cannot
  * the access is skipped, and the registers of an atomic insn are what they have to be: that is what
@@ -452,7 +455,7 @@ int uaf(const void *ctx)
 	if (pid != (bpf_get_current_pid_tgid() >> 32))
 		return 0;
 #if defined(ENABLE_ATOMICS_TESTS) && !defined(__TARGET_ARCH_arm64) && \
-	defined(__BPF_FEATURE_ADDR_SPACE_CAST)
+	(defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA))
 	struct bpf_rb_node *node;
 	struct uaf_node *n;
 	void __arena *page;
@@ -518,8 +521,8 @@ __u64 __arena_global load_acquire64_result;
 SEC("raw_tp/sys_enter")
 int load_acquire(const void *ctx)
 {
-#if defined(ENABLE_ATOMICS_TESTS) &&		  \
-	defined(__BPF_FEATURE_ADDR_SPACE_CAST) && \
+#if defined(ENABLE_ATOMICS_TESTS) && \
+	(defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)) && \
 	(defined(__TARGET_ARCH_arm64) || \
 	 defined(__TARGET_ARCH_x86) || \
 	 (defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
@@ -572,8 +575,8 @@ __u64 __arena_global store_release64_result;
 SEC("raw_tp/sys_enter")
 int store_release(const void *ctx)
 {
-#if defined(ENABLE_ATOMICS_TESTS) &&		  \
-	defined(__BPF_FEATURE_ADDR_SPACE_CAST) && \
+#if defined(ENABLE_ATOMICS_TESTS) && \
+	(defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)) && \
 	(defined(__TARGET_ARCH_arm64) || \
 	 defined(__TARGET_ARCH_x86) || \
 	 (defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
diff --git a/tools/testing/selftests/bpf/progs/arena_data_ptrs.c b/tools/testing/selftests/bpf/progs/arena_data_ptrs.c
index bf3048ab2d7a..21548977cae9 100644
--- a/tools/testing/selftests/bpf/progs/arena_data_ptrs.c
+++ b/tools/testing/selftests/bpf/progs/arena_data_ptrs.c
@@ -14,7 +14,7 @@ struct {
 
 bool skip;
 
-#if defined(__BPF_FEATURE_ADDR_SPACE_CAST)
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 
 struct elem {
 	struct elem __arena *next;
diff --git a/tools/testing/selftests/bpf/progs/arena_htab.c b/tools/testing/selftests/bpf/progs/arena_htab.c
index 80cc14bb1c0f..f721133839cd 100644
--- a/tools/testing/selftests/bpf/progs/arena_htab.c
+++ b/tools/testing/selftests/bpf/progs/arena_htab.c
@@ -25,7 +25,8 @@ char arr2[1000];
 SEC("syscall")
 int arena_htab_llvm(void *ctx)
 {
-#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(BPF_ARENA_FORCE_ASM)
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA) || \
+	defined(BPF_ARENA_FORCE_ASM)
 	struct htab __arena *htab;
 	char __arena *arr = arr1;
 	__u64 i;
diff --git a/tools/testing/selftests/bpf/progs/arena_kfunc.c b/tools/testing/selftests/bpf/progs/arena_kfunc.c
index 757aa0618571..f3ce5ad34706 100644
--- a/tools/testing/selftests/bpf/progs/arena_kfunc.c
+++ b/tools/testing/selftests/bpf/progs/arena_kfunc.c
@@ -247,7 +247,7 @@ int arena_arg_bad_reg(void *ctx)
 	return 0;
 }
 
-#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && \
+#if (defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)) && \
 	defined(__BPF_FEATURE_STACK_ARGUMENT)
 SEC("syscall")
 __arch_x86_64
diff --git a/tools/testing/selftests/bpf/progs/arena_list.c b/tools/testing/selftests/bpf/progs/arena_list.c
index 235d8cc95bdd..fbe5f4abf97e 100644
--- a/tools/testing/selftests/bpf/progs/arena_list.c
+++ b/tools/testing/selftests/bpf/progs/arena_list.c
@@ -32,7 +32,7 @@ int cnt;
 bool skip = false;
 const volatile bool nonsleepable = false;
 
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 long __arena arena_sum;
 int __arena test_val = 1;
 struct arena_list_head __arena global_head;
@@ -49,7 +49,7 @@ void bpf_rcu_read_unlock(void) __ksym;
 SEC("syscall")
 int arena_list_add(void *ctx)
 {
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 	__u64 i;
 
 	list_head = &global_head;
@@ -71,7 +71,7 @@ int arena_list_add(void *ctx)
 SEC("syscall")
 int arena_list_del(void *ctx)
 {
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 	struct elem __arena *n;
 	int sum = 0;
 
diff --git a/tools/testing/selftests/bpf/progs/arena_race.c b/tools/testing/selftests/bpf/progs/arena_race.c
index 54dbd662ca70..eb587d49df60 100644
--- a/tools/testing/selftests/bpf/progs/arena_race.c
+++ b/tools/testing/selftests/bpf/progs/arena_race.c
@@ -53,7 +53,8 @@ static __always_inline void wait_for_release(void)
 SEC("syscall")
 int alloc_old(void *ctx)
 {
-#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(BPF_ARENA_FORCE_ASM)
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA) || \
+	defined(BPF_ARENA_FORCE_ASM)
 	__u64 __arena *p;
 	char __arena *base = arena_base(&arena);
 
@@ -74,7 +75,8 @@ int alloc_old(void *ctx)
 SEC("syscall")
 int free_page(void *ctx)
 {
-#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(BPF_ARENA_FORCE_ASM)
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA) || \
+	defined(BPF_ARENA_FORCE_ASM)
 	__u64 __arena *p;
 	__u64 marker;
 
@@ -99,7 +101,8 @@ int free_page(void *ctx)
 SEC("syscall")
 int try_realloc(void *ctx)
 {
-#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(BPF_ARENA_FORCE_ASM)
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA) || \
+	defined(BPF_ARENA_FORCE_ASM)
 	__u64 __arena *p;
 
 	realloc_ptr = bpf_arena_alloc_pages(&arena, ptr, 1, NUMA_NO_NODE, 0);
@@ -116,7 +119,8 @@ int try_realloc(void *ctx)
 SEC("tp_btf/sys_enter")
 int BPF_PROG(deferred_free_prog, struct pt_regs *regs, long id)
 {
-#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(BPF_ARENA_FORCE_ASM)
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA) || \
+	defined(BPF_ARENA_FORCE_ASM)
 	if (!deferred_free || bpf_get_current_pid_tgid() != trigger_pid_tgid ||
 	    id != trigger_syscall)
 		return 0;
diff --git a/tools/testing/selftests/bpf/progs/arena_spin_lock.c b/tools/testing/selftests/bpf/progs/arena_spin_lock.c
index 9e91e562a4ea..d712cc128ca9 100644
--- a/tools/testing/selftests/bpf/progs/arena_spin_lock.c
+++ b/tools/testing/selftests/bpf/progs/arena_spin_lock.c
@@ -20,7 +20,8 @@ struct {
 
 int cs_count;
 
-#if defined(ENABLE_ATOMICS_TESTS) && defined(__BPF_FEATURE_ADDR_SPACE_CAST)
+#if defined(ENABLE_ATOMICS_TESTS) &&				\
+	(defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA))
 arena_spinlock_t __arena lock;
 int test_skip = 1;
 
@@ -42,7 +43,8 @@ int prog(void *ctx)
 {
 	int ret = -2;
 
-#if defined(ENABLE_ATOMICS_TESTS) && defined(__BPF_FEATURE_ADDR_SPACE_CAST)
+#if defined(ENABLE_ATOMICS_TESTS) &&				\
+	(defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA))
 	unsigned long flags;
 
 	if ((ret = arena_spin_lock_irqsave(&lock, flags))) {
diff --git a/tools/testing/selftests/bpf/progs/bpf_misc.h b/tools/testing/selftests/bpf/progs/bpf_misc.h
index ab9ded6297f2..e0f7623fa486 100644
--- a/tools/testing/selftests/bpf/progs/bpf_misc.h
+++ b/tools/testing/selftests/bpf/progs/bpf_misc.h
@@ -166,7 +166,7 @@
 #define __success		__test_tag("test_expect_success")
 #define __description(desc)	__test_tag("test_description=" desc)
 #define __skip(reason)		__test_tag("test_skip=" reason)
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 #define __skip_without_arena
 #else
 #define __skip_without_arena	__skip("compiler does not support the arena address space")
diff --git a/tools/testing/selftests/bpf/progs/linked_arena1.c b/tools/testing/selftests/bpf/progs/linked_arena1.c
index 5027b4ac2887..bde5efa9320c 100644
--- a/tools/testing/selftests/bpf/progs/linked_arena1.c
+++ b/tools/testing/selftests/bpf/progs/linked_arena1.c
@@ -12,11 +12,11 @@ struct {
 
 /*
  * Dereferencing an arena global needs the compiler to emit an
- * addr_space_cast, which only clang does. Keep the variables so the arena
- * is still populated and the skeleton still has its arena member, but skip
- * the test elsewhere.
+ * addr_space_cast. Without one, keep the variables so the arena is still
+ * populated and the skeleton still has its arena member, but skip the test
+ * elsewhere.
  */
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 bool skip_tests __attribute((__section__(".data"))) = false;
 #else
 bool skip_tests = true;
@@ -28,7 +28,7 @@ extern long __arena_global b_val; /* defined in linked_arena2.c */
 SEC("syscall")
 int sum1(void *ctx)
 {
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 	return a_val + b_val;
 #else
 	/*
diff --git a/tools/testing/selftests/bpf/progs/linked_arena2.c b/tools/testing/selftests/bpf/progs/linked_arena2.c
index db37198854a3..e0ac54254e82 100644
--- a/tools/testing/selftests/bpf/progs/linked_arena2.c
+++ b/tools/testing/selftests/bpf/progs/linked_arena2.c
@@ -10,7 +10,7 @@ extern long __arena_global a_val; /* defined in linked_arena1.c */
 SEC("syscall")
 int bump2(void *ctx)
 {
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 	a_val += 10;
 	b_val += 20;
 	return a_val + b_val;
diff --git a/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c b/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
index 7122815667e9..b842c6424b9c 100644
--- a/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
+++ b/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
@@ -192,7 +192,8 @@ __skip("GCC calls htab_init(): a global function gets an arena pointer as a scal
 #endif
 int arena_htab_llvm(void *ctx)
 {
-#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(BPF_ARENA_FORCE_ASM)
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA) || \
+	defined(BPF_ARENA_FORCE_ASM)
 	struct htab __arena *htab;
 	char __arena *arr = arr1;
 	__u64 i;
diff --git a/tools/testing/selftests/bpf/progs/plain_c_arena_list.c b/tools/testing/selftests/bpf/progs/plain_c_arena_list.c
index 996488b6eabc..0ffe3ac3f178 100644
--- a/tools/testing/selftests/bpf/progs/plain_c_arena_list.c
+++ b/tools/testing/selftests/bpf/progs/plain_c_arena_list.c
@@ -114,7 +114,7 @@ int cnt;
 bool skip = false;
 const volatile bool nonsleepable = false;
 
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 long __arena arena_sum;
 int __arena test_val = 1;
 struct arena_list_head __arena global_head;
@@ -130,7 +130,7 @@ SEC("syscall")
 __success
 int arena_list_add(void *ctx)
 {
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 	__u64 i;
 
 	list_head = &global_head;
@@ -153,7 +153,7 @@ SEC("syscall")
 __success
 int arena_list_del(void *ctx)
 {
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 	struct elem __arena *n;
 	int sum = 0;
 
diff --git a/tools/testing/selftests/bpf/progs/verifier_loop_need.c b/tools/testing/selftests/bpf/progs/verifier_loop_need.c
index b871dc8fd517..1db22a6584ab 100644
--- a/tools/testing/selftests/bpf/progs/verifier_loop_need.c
+++ b/tools/testing/selftests/bpf/progs/verifier_loop_need.c
@@ -188,7 +188,7 @@ __naked void constant_argument(void)
 	     "if r0 == 0 goto +3; r1 = r0; r2 = 0; call %[bpf_ringbuf_discard];");
 }
 
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
 /* Nothing checks where a pointer to arena points to */
 OK("an address in arena is not followed")
 NOT_WALKED
-- 
2.53.1-Meta

