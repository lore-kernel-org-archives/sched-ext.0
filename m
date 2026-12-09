Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855229;
	b=C7Es9t6H7q8I7QHaSSKsuzsAnyXooOG0iFlqqQEccPIEIyYNY6VwGIwzOeZOjr4O2EZW
	 W9E3yipkTr88c2C6WZzVvx9AjoMU0dbPq7z5H3mNHgUhc1K4EbOrDnvlQel/cARJVQ5jr
	 PX/Qz6fNLTqWOEtQ2qOK0bBC59OgbgqCUQ2HWsEeakCeKzvrSABCUZ/vdtA+VGDioBSeS
	 vK1kA1EstjfuczmCR+vDppdKNU1ILV8octJVEzNWa+FWEPNafivoMfnyVzl4EiXTAlotJ
	 2nmWkM9kSv2fNvE2xCMl4ANwMJ/aYmnOJZMi8TGZNe9SJbTovMZJi72Bb8jyhWCxXTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855229;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DP0vhMv52ZbuFEu+XBraxcZ2tv22/8OrZD9uBDEtfyU=;
	b=TeH+LzD6iUD+cdtDGLm+MN/qjve0uoWKxHvppeSxXTsPsSjuYwVEgCgcdACIydegMgOT
	 ijhK2Ki3Bn9O/VT/KorXX4Zu6PkBB6S5bwcm/lCZnqboow0i30MA1EWGhQmCOYsA/2wV3
	 dJJ5A59OF+3aXzZ9yHtYDUoyM4zbr29HClYYGbxuiUDeDNzJAkhh3c+GI15UaqhUsMX97
	 fH/NGolbZ7pqiC7AST4k0H88C+hkwyFtkCO2jEffRVBX3VdUelLdJNoRkG0iEzvYe/ufv
	 gUYPIhh368q6xMkVbhJ/MV5UJnGdDshp6vEjYsrRyVuz81+wk333bYL+w1d7NsRgkbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vaGJkfWz;
	arc=none smtp.remote-ip=95.215.58.160
Received: from mta1.migadu.com (out-160.mta1.migadu.com [95.215.58.160])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C337606A31A
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 22:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C337606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vaGJkfWz
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=uhOe5qWrq5HaLbr5UfvLwgs3lAeanDc5DJOjyrvaQOE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796855226; v=1; x=1797460026;
 b=vaGJkfWz6PclCErJuQrC5vwKGi61oUcX3rlPCwp1e9RXCmHAredl+HYVeAbnidmIcgQzy4fq
 HfKAk4WXGTKvX6OERL+cgsSAHr0zzKGNSNWu6TdCaQVR5JfFILafelyOyT5PxNaKvSQilACUeQT
 sI3LV+elLBnKYvNeeDHbdUag=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b8bf9397132bf225;
	Wed, 09 Dec 2026 22:27:06 +0000
X-Mizu-Trace-ID: b8bf9397132bf225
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
Subject: [PATCH bpf-next v2 1/3] bpftool, selftests/bpf: Use GCC's __arena keyword for the BPF arena
Date: Wed,  9 Dec 2026 14:26:24 -0800
Message-ID: <20261209222629.36046-2-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209222629.36046-1-vineet.gupta@linux.dev>
References: <20261209222629.36046-1-vineet.gupta@linux.dev>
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

GCC spells the BPF arena address space as the keyword __arena, and
defines __BPF_FEATURE_ARENA in place of clang's
__BPF_FEATURE_ADDR_SPACE_CAST, and ignores
__attribute__((address_space(1))).

Introduce GCC support in libarena and bpf_testmod.h as the keyword
plus the "arena" type tag (a macro is not expanded inside its own
definition, so it works).

__arena_global is __arena too, and GCC places arena globals in
.addr_space.1 itself. Unlike clang's __arena_global, which is the
address_space(1) attribute alone, it also carries the tag, because
the bare keyword cannot be spelled once __arena is a macro.
The verifier ignores the tag on a global.

With __arena defined, GCC and clang are the same to the progs. So
libarena also defines __BPF_FEATURE_ADDR_SPACE_CAST for GCC, and the
arena tests that check for it need no change.

bpftool changes in the same patch. vmlinux.h declares the arena kfuncs
with the address_space(1) attribute, and under GCC these declarations
conflict with the libarena ones:

  libarena/include/bpf_arena_common.h:59:15: error: conflicting types for 'bpf_arena_alloc_pages'; have '__arena void *(void *, __arena void *, __u32,  int,  __u64)'

So render the kfunc attribute as __bpf_arena too, which makes the
documented __bpf_arena override cover the kfuncs as well, and give
__bpf_arena the keyword under GCC. The strict ISO C modes keep the
attribute, because GCC turns the keyword off there. Under clang the
kfunc pointers gain the "arena" type tag, which libbpf skips when it
matches kfuncs.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 .../bpf/bpftool/Documentation/bpftool-btf.rst  | 11 ++++++++---
 tools/bpf/bpftool/btf.c                        | 18 +++++++++++++++---
 .../bpf/bpftool_btf_dump_sorted.expected       |  5 +++++
 .../bpf/bpftool_btf_dump_unsorted.expected     |  5 +++++
 .../bpf/libarena/include/bpf_arena_common.h    | 17 +++++++++++++++++
 .../bpf/prog_tests/bpftool_btf_dump.c          |  6 +++---
 .../selftests/bpf/test_kmods/bpf_testmod.h     |  2 ++
 7 files changed, 55 insertions(+), 9 deletions(-)

diff --git a/tools/bpf/bpftool/Documentation/bpftool-btf.rst b/tools/bpf/bpftool/Documentation/bpftool-btf.rst
index 9fe035b80103..b9a752ca3790 100644
--- a/tools/bpf/bpftool/Documentation/bpftool-btf.rst
+++ b/tools/bpf/bpftool/Documentation/bpftool-btf.rst
@@ -123,11 +123,16 @@ a type marked ``__bpf_static_offset``, including through ``bpf_core_field_*``
 and the CO-RE bitfield helpers. Compile with ``-D__bpf_static_offset=`` to
 use these helpers with an affected compiler.
 
-Pointers carrying the ``arena`` type tag in kernel BTF are rendered with
+Pointers carrying the ``arena`` type tag in kernel BTF, and kfunc pointers
+carrying the ``address_space(1)`` attribute, are rendered with
 ``__bpf_arena``. This macro expands to
 ``__attribute__((address_space(1))) __attribute__((btf_type_tag("arena")))``,
-so programs can use the pointers without explicit casts. Define
-``__bpf_arena`` before including the header to override it.
+so programs can use the pointers without explicit casts. GCC, which
+defines ``__BPF_FEATURE_ARENA`` instead of ``__BPF_FEATURE_ADDR_SPACE_CAST``,
+gets its ``__arena`` keyword in place of the ``address_space`` attribute,
+except in the strict ISO C modes, where GCC turns the keyword off. Define
+``__bpf_arena`` before including the header to override it, for the kfunc
+prototypes too.
 
 EXAMPLES
 ========
diff --git a/tools/bpf/bpftool/btf.c b/tools/bpf/bpftool/btf.c
index c51c2efde3ed..71e8043c1ffc 100644
--- a/tools/bpf/bpftool/btf.c
+++ b/tools/bpf/bpftool/btf.c
@@ -1108,9 +1108,10 @@ static int btf_c_annotate_type_tags(struct btf *btf)
 		if (!btf_is_type_tag(t))
 			continue;
 		name = btf__name_by_offset(btf, t->name_off);
-		if (btf_kflag(t) && !strcmp(name, "address_space(1)"))
-			/* the arena attribute in older kernel BTF */
-			attr = "__attribute__((address_space(1)))";
+		if (btf_kflag(t) && (!strcmp(name, "address_space(1)") ||
+				     !strcmp(name, "__attribute__((address_space(1)))")))
+			/* the arena attribute of kfuncs, older and current spelling */
+			attr = "__bpf_arena";
 		else if (!btf_kflag(t) && !strcmp(name, "arena"))
 			/* __arena in include/linux/bpf_compiler_types.h */
 			attr = "__bpf_arena";
@@ -1269,8 +1270,19 @@ static int dump_btf_c(struct btf *btf,
 	printf("#define __bpf_static_offset\n");
 	printf("#endif\n");
 	printf("#endif\n\n");
+	/*
+	 * clang defines __BPF_FEATURE_ADDR_SPACE_CAST and takes the
+	 * address_space(1) attribute. GCC defines __BPF_FEATURE_ARENA and
+	 * takes the __arena keyword, which the strict ISO C modes turn off
+	 * while the macro stays defined. Every other case keeps the attribute.
+	 */
 	printf("#ifndef __bpf_arena\n");
+	printf("#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || \\\n");
+	printf("    !defined(__BPF_FEATURE_ARENA) || defined(__STRICT_ANSI__)\n");
 	printf("#define __bpf_arena __attribute__((address_space(1))) __attribute__((btf_type_tag(\"arena\")))\n");
+	printf("#else\n");
+	printf("#define __bpf_arena __arena __attribute__((btf_type_tag(\"arena\")))\n");
+	printf("#endif\n");
 	printf("#endif\n\n");
 	printf("#ifndef __ksym\n");
 	printf("#define __ksym __attribute__((section(\".ksyms\")))\n");
diff --git a/tools/testing/selftests/bpf/bpftool_btf_dump_sorted.expected b/tools/testing/selftests/bpf/bpftool_btf_dump_sorted.expected
index 2370a60ca7c5..4ce120bed113 100644
--- a/tools/testing/selftests/bpf/bpftool_btf_dump_sorted.expected
+++ b/tools/testing/selftests/bpf/bpftool_btf_dump_sorted.expected
@@ -18,7 +18,12 @@
 #endif
 
 #ifndef __bpf_arena
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || \
+    !defined(__BPF_FEATURE_ARENA) || defined(__STRICT_ANSI__)
 #define __bpf_arena __attribute__((address_space(1))) __attribute__((btf_type_tag("arena")))
+#else
+#define __bpf_arena __arena __attribute__((btf_type_tag("arena")))
+#endif
 #endif
 
 #ifndef __ksym
diff --git a/tools/testing/selftests/bpf/bpftool_btf_dump_unsorted.expected b/tools/testing/selftests/bpf/bpftool_btf_dump_unsorted.expected
index 540a073c410f..ee54266febd0 100644
--- a/tools/testing/selftests/bpf/bpftool_btf_dump_unsorted.expected
+++ b/tools/testing/selftests/bpf/bpftool_btf_dump_unsorted.expected
@@ -18,7 +18,12 @@
 #endif
 
 #ifndef __bpf_arena
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || \
+    !defined(__BPF_FEATURE_ARENA) || defined(__STRICT_ANSI__)
 #define __bpf_arena __attribute__((address_space(1))) __attribute__((btf_type_tag("arena")))
+#else
+#define __bpf_arena __arena __attribute__((btf_type_tag("arena")))
+#endif
 #endif
 
 #ifndef __ksym
diff --git a/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h b/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
index 0eba52961405..3dc3d8514853 100644
--- a/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
+++ b/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
@@ -37,6 +37,18 @@
 #define __arena_global __attribute__((address_space(1)))
 #define cast_kern(ptr) /* nop for bpf prog. emitted by LLVM */
 #define cast_user(ptr) /* nop for bpf prog. emitted by LLVM */
+#elif defined(__BPF_FEATURE_ARENA) && !defined(BPF_ARENA_FORCE_ASM)
+/*
+ * GCC spells the arena address space as the keyword __arena, and places
+ * arena globals in .addr_space.1 itself. A macro is not expanded inside
+ * its own definition, so __arena stays the keyword, plus the tag. The
+ * bare keyword cannot be spelled after this, so __arena_global carries
+ * the tag too. The verifier reads the tag only on pointers.
+ */
+#define __arena __arena __attribute__((btf_type_tag("arena")))
+#define __arena_global __arena
+#define cast_kern(ptr) /* nop for bpf prog. emitted by GCC */
+#define cast_user(ptr) /* nop for bpf prog. emitted by GCC */
 #else
 #define __arena __attribute__((btf_type_tag("arena")))
 #define __arena_global SEC(".addr_space.1")
@@ -44,6 +56,11 @@
 #define cast_user(ptr) bpf_addr_space_cast(ptr, 1, 0)
 #endif
 
+/* Once __arena is defined, GCC and clang are the same to the progs. */
+#ifdef __BPF_FEATURE_ARENA
+#define __BPF_FEATURE_ADDR_SPACE_CAST 1
+#endif
+
 void __arena* bpf_arena_alloc_pages(void *map, void __arena *addr, __u32 page_cnt,
 				    int node_id, __u64 flags) __ksym __weak;
 int bpf_arena_reserve_pages(void *map, void __arena *addr, __u32 page_cnt) __ksym __weak;
diff --git a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
index ce37aee5f288..3600e7eff992 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
@@ -385,7 +385,7 @@ static void test_legacy_arena(const char *btf_path)
 	if (!dump)
 		return;
 
-	ASSERT_HAS_SUBSTR(dump, "int __attribute__((address_space(1))) *arena(void)",
+	ASSERT_HAS_SUBSTR(dump, "int __bpf_arena *arena(void)",
 			  "arena_kfunc");
 	free(dump);
 }
@@ -406,9 +406,9 @@ static void test_legacy_arena_split(const char *base_path)
 	if (!dump)
 		goto out;
 
-	ASSERT_HAS_SUBSTR(dump, "int __attribute__((address_space(1))) *arena(void)",
+	ASSERT_HAS_SUBSTR(dump, "int __bpf_arena *arena(void)",
 			  "base_arena_kfunc");
-	ASSERT_HAS_SUBSTR(dump, "int __attribute__((address_space(1))) *arena_mod(void)",
+	ASSERT_HAS_SUBSTR(dump, "int __bpf_arena *arena_mod(void)",
 			  "split_arena_kfunc");
 	free(dump);
 out:
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.h b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.h
index aef780261ef4..5f836e857371 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.h
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.h
@@ -131,6 +131,8 @@ struct bpf_testmod_arena_pair {
 #if defined(__BPF__) && !defined(__arena)
 #if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && !defined(BPF_ARENA_FORCE_ASM)
 #define __arena __attribute__((address_space(1))) __attribute__((btf_type_tag("arena")))
+#elif defined(__BPF_FEATURE_ARENA) && !defined(BPF_ARENA_FORCE_ASM)
+#define __arena __arena __attribute__((btf_type_tag("arena")))
 #else
 #define __arena __attribute__((btf_type_tag("arena")))
 #endif
-- 
2.53.1-Meta

