Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842188;
	b=3DXDtm7HshkO6PezqAyfOUObv28G2oEJha36kaSeUwfYtJ0AH7Z+YhzVC/yvy/ioFXQJ
	 1xG15+Pj9+8oPyAUALF5TG6k/JMs4KqWSzB9+dNZtSrPvo0Xp58mCZtuJ0nVtuU3vT+/f
	 ZKBJ+XeqTZ1lY3WImEEw5f6yHp9PGgo5ztLBmVqxDgmZVqdQjZ2/fH1ubAdQ63WfKdz9X
	 19izLQTa3MQH/Q0JmOCmuhmik6wgnweO2agsaibhHPkQNl8pkIcPmK8jQg0CLstFTPzD+
	 exLXgkgx6daFEFi1DLiO1o88WYmSgtbFCDedJTP+EmXXHQC0JMlLHnnQzdAk9noBszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842188;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6mXfxobgBVj8s2yPITPaCnFhnr08GAqZvOWUH2vfURY=;
	b=RYdz/aZemk3Z6LoWe4JZUSgLjcdJQDHHB0G73j8HfCDC87TGfQ1M9cOBIB2hKcVjtFVc
	 f/1GY4tmYbMNF9y+siuSq0gSmhXE/P2zI38Lm1Ap3G4QemPM07/z5WzZmqdrJWLnw8Jv8
	 zKNa+/xuQWjHhhut8psX1M1kuHhFp4rel45ENOG91MdbBThEEImWeBfXbD1PxrpaKq9TV
	 BJot8owdyanRth0Pyr2a5ALnBtSlfBkMqBIzKWLHj2NUAjzCtIC82zpK5rmR6hVdx7hRe
	 61YskXq64mRweOqfMlNrMN3yP85JY1G/UdDBxkNi0n/tTi0XxQbHMPUcg7yjfYKipRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qt7t5k7K;
	arc=none smtp.remote-ip=91.218.175.30
Received: from mta0.migadu.com (out-30.mta0.migadu.com [91.218.175.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E42606A327
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 18:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E42606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qt7t5k7K
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=S+C7TNNNYv3CS43AQI3Da2AdZ4mgS0GYMxmDKt+o2a4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796842185; v=1; x=1797446985;
 b=Qt7t5k7Kte2HjrWcLdEUlwwE4UM8nC/6AHt/lvnYxT34rjyWERaoOOqI7eSLfp2+WZ5cTv0j
 1nGzrxAywvc97tYJncoVZQfFfwDKJvaa02ZPt4FCpbOXWXXN8igeKlIpL4YRavjJdkfBwKibK9a
 BUI1LppUBSbgVN59Pm7+Sss8=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4da7bfa0cc2dbcc2;
	Wed, 09 Dec 2026 18:49:45 +0000
X-Mizu-Trace-ID: 4da7bfa0cc2dbcc2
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
Subject: [PATCH bpf-next 2/3] sched_ext: Use GCC's __arena keyword for the BPF arena
Date: Wed,  9 Dec 2026 10:49:13 -0800
Message-ID: <20261209184915.3323180-3-vineet.gupta@linux.dev>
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

GCC spells the BPF arena address space as the keyword __arena, and
defines __BPF_FEATURE_ARENA in place of clang's
__BPF_FEATURE_ADDR_SPACE_CAST.

Introduce GCC support in sched_ext by defining __arena to itself, unless
it is already defined, which keeps the keyword. __arena_global is the
keyword too, because GCC places arena objects in .addr_space.1 itself.

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 tools/sched_ext/include/scx/bpf_arena_common.bpf.h | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/tools/sched_ext/include/scx/bpf_arena_common.bpf.h b/tools/sched_ext/include/scx/bpf_arena_common.bpf.h
index 2043d66940ea..51f16ff02958 100644
--- a/tools/sched_ext/include/scx/bpf_arena_common.bpf.h
+++ b/tools/sched_ext/include/scx/bpf_arena_common.bpf.h
@@ -21,6 +21,18 @@
 #define __arena_global __attribute__((address_space(1)))
 #define cast_kern(ptr) /* nop for bpf prog. emitted by LLVM */
 #define cast_user(ptr) /* nop for bpf prog. emitted by LLVM */
+#elif defined(__BPF_FEATURE_ARENA) && !defined(BPF_ARENA_FORCE_ASM)
+/*
+ * GCC spells the arena address space as the keyword __arena, and places
+ * arena globals in .addr_space.1 itself. Defining __arena to itself keeps
+ * the keyword, and makes the #ifndef __arena fallbacks elsewhere skip.
+ */
+#ifndef __arena
+#define __arena __arena
+#endif
+#define __arena_global __arena
+#define cast_kern(ptr) /* nop for bpf prog. emitted by GCC */
+#define cast_user(ptr) /* nop for bpf prog. emitted by GCC */
 #else
 
 /* emit instruction:
-- 
2.53.1-Meta

