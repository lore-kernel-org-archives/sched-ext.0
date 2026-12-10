Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934806;
	b=Udu+K29jYcG+DvXZhAOrsSTAv0cEIrUAstGMiZ4BCWU+xUb46bF+wGmtYdV9liFBYvQ5
	 kA7bxtxb4EgsljlQpfYI6Q1ZLKR2dSqma9OtcSdGCtzXC/EDELxiJ67fOlKOKEG6awJnU
	 RJyCaCUZ30sA2Rs5sTWZjjn43dKMETeEayck3FHcCgxa5T+0ExCf61Cm7pR+uKnepQlNf
	 pKLItmaYicyjKkljP/z1lMAnY5xfpU1B40d7/tJejV9l2BKTUPmimeNiKbHVDpoutideg
	 F+ZUn+GXeRF1BD6EkdsUulDgbpOTvCS+hB3RuvtCJ/BmY97U9zQsmuJsQ96UEKBI0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934806;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bF5kPTmvMKWzWyN2yMLbo+yT60ZlSnYsDOj8GHuuojw=;
	b=Ie6pxNws0BSllY25vHtnCtoGgcyP/E1JsfqUr08BQ8a7OPagg1a2g4V2R/htQJN32kI3
	 lgrS7JHWciThoSapZzNzJkH4wu9CFZcu9818MFZnihWage/XRpVT9DHWLPUNcfaIvCVll
	 03szcHNs7/5uCejmMO8NgM5b5iUl7cqdwVwGtQEtoa+ziQKoTgkkdsp7WYsgDmJVgr2HG
	 sIo9l2W/nNx10XI4EKULCC9JHmC01ksD9KL6+IrWN12LCkXcZlmTQJjaH5LVv1l3GwW/h
	 6vyqM6bH3Cxu9liHPQNNpEb2VmlHMfdhAYQRAe1nylPEWVJU0YTBnyFY2Rgvq1X77jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=va0ufIe2;
	arc=none smtp.remote-ip=95.215.58.119
Received: from mta1.migadu.com (out-119.mta1.migadu.com [95.215.58.119])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108D4606A339
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 20:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108D4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=va0ufIe2
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ZsASJflyLX70Httn+0UkKK0LICEZZSqX0/V3Kzw8i6E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796934803; v=1; x=1797539603;
 b=va0ufIe2cUKfABvr5p7kQ4ObEVVDNn5yP8SgqBeBMGkVW78uPKQAGD5JFCiKX6NUGRbLYFtF
 j6U7+1dctw8wIbKTzxbHU3i42KoSXqEPh++GbRtkGoql/pQDlkFVW42AK2Fqakidy2h9N4Q3MPb
 lQWwSHWovsMahPtVVm/7bDOM=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 33773fc88624b3b6;
	Thu, 10 Dec 2026 20:33:22 +0000
X-Mizu-Trace-ID: 33773fc88624b3b6
X-Migadu-Flow: FLOW_OUT
From: Ihor Solodrai <ihor.solodrai@linux.dev>
To: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Alan Maguire <alan.maguire@oracle.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Song Liu <song@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sched-ext@lists.linux.dev
Subject: [PATCH bpf-next v4 1/6] resolve_btfids: Include libbpf_internal.h in main.c
Date: Thu, 10 Dec 2026 13:32:52 -0700
Message-ID: <20261210203257.11814-2-ihor.solodrai@linux.dev>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210203257.11814-1-ihor.solodrai@linux.dev>
References: <20261210203257.11814-1-ihor.solodrai@linux.dev>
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

resolve_btfids links libbpf statically and can call its internal
functions, but main.c can't include libbpf_internal.h, because it
poisons kernel integer typedefs such as u32. Both also define
pr_debug() and pr_info(), and btf_colors.c wraps libbpf_sha256().

A later patch calls libbpf's kfunc prototype matcher from main.c as
well. Include libbpf_internal.h in main.c instead of adding another
wrapper.

Skip the poison if LIBBPF_ALLOW_KERNEL_TYPEDEFS is defined and define
it in main.c before the include.

No functional change.

Suggested-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Ihor Solodrai <ihor.solodrai@linux.dev>
---
 tools/bpf/resolve_btfids/btf_colors.c | 11 -----------
 tools/bpf/resolve_btfids/btf_colors.h |  4 ----
 tools/bpf/resolve_btfids/main.c       |  9 +++++++--
 tools/lib/bpf/libbpf_internal.h       |  2 ++
 4 files changed, 9 insertions(+), 17 deletions(-)

diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
index 5d307d70e7f2..d5c01fcdcd05 100644
--- a/tools/bpf/resolve_btfids/btf_colors.c
+++ b/tools/bpf/resolve_btfids/btf_colors.c
@@ -2,17 +2,6 @@
 #include <bpf/libbpf_internal.h>
 #include "btf_colors.h"
 
-/*
- * Functions in this file mainly exist to refer to functions from libbpf_internal.h,
- * which can't be included in main.c because of the u32 poison and pr_warn macro conflicts.
- */
-
-void btf_sha256(const void *data, size_t len,
-		__u8 out[BTF_SHA256_DIGEST_LENGTH])
-{
-	libbpf_sha256(data, len, out);
-}
-
 /*
  * Marks `root_id` and local types reachable from it with `color`.
  * `colors` is indexed by source ID; worklist has room for every local type.
diff --git a/tools/bpf/resolve_btfids/btf_colors.h b/tools/bpf/resolve_btfids/btf_colors.h
index 56a85a242d6b..9cea757cb356 100644
--- a/tools/bpf/resolve_btfids/btf_colors.h
+++ b/tools/bpf/resolve_btfids/btf_colors.h
@@ -11,10 +11,6 @@ enum btf_color {
 	BTF_COLOR_SHARED = BTF_COLOR_MAIN | BTF_COLOR_LOC,
 };
 
-#define BTF_SHA256_DIGEST_LENGTH	32
-
-void btf_sha256(const void *data, size_t len,
-		__u8 out[BTF_SHA256_DIGEST_LENGTH]);
 void btf_mark_reachable(struct btf *btf, __u32 root, enum btf_color color,
 			__u8 *colors, __u32 *worklist);
 
diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
index 919b301e88f3..bd65fb4cf51d 100644
--- a/tools/bpf/resolve_btfids/main.c
+++ b/tools/bpf/resolve_btfids/main.c
@@ -93,12 +93,15 @@
 #include <linux/limits.h>
 #include <bpf/btf.h>
 #include <bpf/libbpf.h>
+#define LIBBPF_ALLOW_KERNEL_TYPEDEFS
+#include <bpf/libbpf_internal.h>
 #include "btf_colors.h"
 #include "fmodret.h"
 #include <subcmd/parse-options.h>
 
 #define BTF_IDS_SECTION	".BTF_ids"
 #define BTF_LINK_MODULE_NAME_MAX	64
+#define BTF_SHA256_DIGEST_LENGTH	SHA256_DIGEST_LENGTH
 #define BTF_ID_PREFIX	"__BTF_ID__"
 
 #define BTF_STRUCT	"struct"
@@ -248,6 +251,9 @@ static int eprintf(int level, int var, const char *fmt, ...)
 #define pr_fmt(fmt) fmt
 #endif
 
+/* replace libbpf_internal.h's */
+#undef pr_debug
+#undef pr_info
 #define pr_debug(fmt, ...) \
 	eprintf(1, verbose, pr_fmt(fmt), ##__VA_ARGS__)
 #define pr_debugN(n, fmt, ...) \
@@ -1205,8 +1211,7 @@ static int patch_btf_link(struct object *obj, const struct btf_link *link)
 	}
 	memset(data->d_buf, 0, data->d_size);
 	memcpy(data->d_buf, link->module, strlen(link->module) + 1);
-	btf_sha256(raw_btf_data, raw_btf_size,
-		   (u8 *)data->d_buf + module_name_len);
+	libbpf_sha256(raw_btf_data, raw_btf_size, (u8 *)data->d_buf + module_name_len);
 	size = (u8 *)data->d_buf + module_name_len + BTF_SHA256_DIGEST_LENGTH;
 	if (obj->efile.encoding == ELFDATA2LSB) {
 		size[0] = raw_btf_size;
diff --git a/tools/lib/bpf/libbpf_internal.h b/tools/lib/bpf/libbpf_internal.h
index e90b5336bac0..bb18508cce88 100644
--- a/tools/lib/bpf/libbpf_internal.h
+++ b/tools/lib/bpf/libbpf_internal.h
@@ -35,7 +35,9 @@
 #endif
 
 /* make sure libbpf doesn't use kernel-only integer typedefs */
+#ifndef LIBBPF_ALLOW_KERNEL_TYPEDEFS
 #pragma GCC poison u8 u16 u32 u64 s8 s16 s32 s64
+#endif
 
 /* prevent accidental re-addition of reallocarray() */
 #pragma GCC poison reallocarray
-- 
2.56.0

