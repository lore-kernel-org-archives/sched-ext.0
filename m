Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855237;
	b=Li7uyylj6D1gsWs565ohaqm9sVbOx/uAqB5kmx1btnbjsLow/BiTZ5PG1PT61cCm4/zL
	 lifqreqFMyUqsCHpTBlAXdpXUub3mvixj+rPhG7DPDltkkjOhexEIy1mDQgv6XwNQy4S0
	 poppvYi8Q4PbUP3y+YBpCMCoLJttJtT9Pm1rxp9XrHSdVffyQSgP7bLSwrcAGuxRBb8/C
	 8lk675rzUyuRIO5nYU39u8hl+T8FOCjJF8o0pS1wVwPfOZuuaPcMguUVTwFFpyHT1xQKQ
	 kJLS1n11QVgdqclhcugZofoYJDwQibj9w8/rkPmZ93MS9RwC0frnjf3zMkdThmj+ceg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855237;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x4ZAoyHMlBIYog6WUn+/lPd//FU9nJApjFqb8/AmC74=;
	b=4B3PQlTd7tYcbf7zxSVSCtv3UptjJWPx9MIuKXbU9IvibLz4cnx3RHn5fopaNXXn2Zv6
	 6K6pxKTFq/NwLfGocV4ciF4Ow/rLCpAcyYI7JYh8c+xrxWJBu5P7u6NM4Uzq6syznDa4I
	 aU6BO9TROawXsysVn9Euhu2nnnSSXHjj6FOFJk/nF9skS+4A4K/MHbbTuga1G3LjruZR4
	 F5Ev+MG85uInVieGp3exj7T2ySIVojLzQFw6VZZ/5Sv8W73XjndTR3cyORdn1YNHtBb7t
	 wEKrJkIrFTIzaIIO4BqV1Bd5glchM1kpefWf9djtbJMV5CIuj0Ae5s2xbURdjOpI8KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hDFhbca8;
	arc=none smtp.remote-ip=91.218.175.247
Received: from mta0.migadu.com (out-247.mta0.migadu.com [91.218.175.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10685606A31D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 22:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10685606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hDFhbca8
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=qMxXMWaQU+iRZlH8IZy47wCGYOEAVQlMHZBU4cFDIjI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796855235; v=1; x=1797460035;
 b=hDFhbca8ZcDAZJuFhEYRFJpRPeTdyHt9kidfZ8Htavi1MIfidZKUw8sk/Qc0ZaSVAwemQYBU
 i7wEQBJnvnOqm6XEYXj26m9vS6gWZrxrNqDInxj6/RBcc9Kii3ctT9Y11EY92XEFrOMJafMW7J1
 LJBEcRwcDYS9UODVt8WXQ0eU=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 40cf4d02d2ff76e3;
	Wed, 09 Dec 2026 22:27:15 +0000
X-Mizu-Trace-ID: 40cf4d02d2ff76e3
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
Subject: [PATCH bpf-next v2 2/3] sched_ext: Use GCC's __arena keyword for the BPF arena
Date: Wed,  9 Dec 2026 14:26:25 -0800
Message-ID: <20261209222629.36046-3-vineet.gupta@linux.dev>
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
__BPF_FEATURE_ADDR_SPACE_CAST.

Introduce GCC support in sched_ext by defining __arena as the keyword
plus the "arena" type tag, unless it is already defined. libarena and
bpf_testmod.h use the same definition, so the headers can come in any
order. __arena_global is __arena too, because GCC places arena objects
in .addr_space.1 itself. The GCC branch comes first, because libarena
also defines __BPF_FEATURE_ADDR_SPACE_CAST for GCC.

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 .../sched_ext/include/scx/bpf_arena_common.bpf.h | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/tools/sched_ext/include/scx/bpf_arena_common.bpf.h b/tools/sched_ext/include/scx/bpf_arena_common.bpf.h
index 2043d66940ea..cf238f281fa7 100644
--- a/tools/sched_ext/include/scx/bpf_arena_common.bpf.h
+++ b/tools/sched_ext/include/scx/bpf_arena_common.bpf.h
@@ -14,7 +14,21 @@
  */
 #endif
 
-#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) && !defined(BPF_ARENA_FORCE_ASM)
+#if defined(__BPF_FEATURE_ARENA) && !defined(BPF_ARENA_FORCE_ASM)
+/*
+ * GCC spells the arena address space as the keyword __arena, and places
+ * arena globals in .addr_space.1 itself. A macro is not expanded inside
+ * its own definition, so __arena stays the keyword. libarena and
+ * bpf_testmod.h define __arena the same way, so the headers can come in
+ * any order.
+ */
+#ifndef __arena
+#define __arena __arena __attribute__((btf_type_tag("arena")))
+#endif
+#define __arena_global __arena
+#define cast_kern(ptr) /* nop for bpf prog. emitted by GCC */
+#define cast_user(ptr) /* nop for bpf prog. emitted by GCC */
+#elif defined(__BPF_FEATURE_ADDR_SPACE_CAST) && !defined(BPF_ARENA_FORCE_ASM)
 #ifndef __arena
 #define __arena __attribute__((address_space(1)))
 #endif
-- 
2.53.1-Meta

