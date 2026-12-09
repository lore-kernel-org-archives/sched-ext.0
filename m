Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855251;
	b=sMVsmSoqBZhyd69pzf4A+eFMPbovfZqSsKqB+6bll4UxaylAYzEceXbd7UPTzgnQWmxN
	 OLv/+EAmisapwcfFMihQVissh6an1Iu6thloANgc5eoPU/g44bxGrDE8Y/48Q9ShQiFtm
	 K7uxv46CrXbFoKUs0Kl6I8UwTlFEpK8CebZLwSpprAQfVqpR92Xu4YFq9nsOocBhr2W9i
	 NgXfFNEChShzccAKrIKkE7TOY67vmQw9GSs4zDVJQ+rIa7P2kEUXwoFAb6rAAX/130A45
	 4nbYBZCSwjo5Gw8DLbPO/b1FHJKbxgrmousut15WGA+kWGiFF0g6IkmI7R/PeTiZwWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855251;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ntZvCbgv2HD7AlJAQLtFd/WmOcIvJVSy5vC0oKIKxm4=;
	b=ONayOhULfMaO5A6qgnt77kIKG5Xx7PEu6VsSs4kquZr7ZoSMbN7Df6CgCB/a7lP/JU0s
	 7UGp0ASorvK3g4Vp6Z3LAj9hoyqkjvoSIfPNQZiAQm1frcgOiDA29xM8D2s+S0Qsebhy/
	 xK/1v453S4osbEg4T53ofGKvO+PNi+jLGk2aKQvfwI79/s+RKAZy3BkyEL7r7KrTnCivo
	 SW2dLX+2uNjdLKg4MnMmy7dupmcTfxxpmuO+CygXa6o7TZnBWbdr5JlTD/KeLgGpjZgOE
	 dY0CUlbxoHZ6HyQUUADIqv9Dy0e04in0CVPO6JYdP9R81CzBgpN60TwA6NCvCxZmIkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NOe8m+x5;
	arc=none smtp.remote-ip=91.218.175.2
Received: from mta0.migadu.com (out-2.mta0.migadu.com [91.218.175.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAB2606A327
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 22:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BAB2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NOe8m+x5
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=L5EO/heXNpqLR5jGk4uD5QqdRKx9nydiJRS22Bpto70=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796855248; v=1; x=1797460048;
 b=NOe8m+x5zMC9QX6FN4fpFpyaDwwJ/HkHCyQmOE8LAeVktSsxmOL+rp3JQz7lk47BzEAbS+5t
 G/uIRz65S10lHlT2TzBsiY2c8LyaHm2TqY6H0rwlNNr9i2Ei2wigCOUXXbNGiUSpc2J/04W5iPR
 wQdM8u2qUbAddYr3Xzjnb67o=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c171ff23af66a8c9;
	Wed, 09 Dec 2026 22:27:28 +0000
X-Mizu-Trace-ID: c171ff23af66a8c9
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
Subject: [PATCH bpf-next v2 3/3] selftests/bpf: Run the arena tests with GCC's __arena keyword
Date: Wed,  9 Dec 2026 14:26:26 -0800
Message-ID: <20261209222629.36046-4-vineet.gupta@linux.dev>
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

__skip_without_arena and verifier_loop_need do not include the libarena
header, and check only for clang's __BPF_FEATURE_ADDR_SPACE_CAST. So
under GCC the arena tests report SKIP, and the arena test of
verifier_loop_need is compiled out.

Also accept __BPF_FEATURE_ARENA. GCC defines it only if its assembler
supports addr_space_cast, which no released binutils does, so
verifier_loop_need keeps the check. Spell its address spaces in
decimal, as the other arena tests do, because older GNU as rejects hex
there.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 tools/testing/selftests/bpf/progs/bpf_misc.h           | 2 +-
 tools/testing/selftests/bpf/progs/verifier_loop_need.c | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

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
diff --git a/tools/testing/selftests/bpf/progs/verifier_loop_need.c b/tools/testing/selftests/bpf/progs/verifier_loop_need.c
index b871dc8fd517..9f44e24255f4 100644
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
@@ -198,7 +198,7 @@ __naked void arena_address(void)
 	"r1 = %[arena] ll;"
 	"r6 = 1;"
 	"r7 = 0;"
-"1:	r1 = addr_space_cast(r6, 0x0, 0x1);"
+"1:	r1 = addr_space_cast(r6, 0, 1);"
 	"r0 = *(u64 *)(r1 + 0);"
 	"r6 *= 3;"
 	"r7 += 1;"
-- 
2.53.1-Meta

