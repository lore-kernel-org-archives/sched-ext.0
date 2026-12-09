Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849360;
	b=jqcLwIt1Q1HMx9NzlPmsUXDJv48/rfQ+vyCIrLaXqCGSjqQB1uOIwa8d5AUIrgWilnub
	 cgEeU/MHwqh4d/XQX4sLPQjz5ij+LLsXO841a+o+GvQ5lRo8qmrI5yydvzLG4slytio2s
	 10ssdlz1gmp++GHk4+PxxY8j7nQqZnWUiD11YlRjSwRLtuGe6jLHOCyBrRT9Ffsw9djJ6
	 OQo48zqa+RdkpeMZmJ6aS9URQN2RwJ6SNMmAKmhGiCQRqkCRMSJIFgylWU/URtaItNpHs
	 Aw70O+J+TTaBCxKihXEQjSVdcb/oH9IFqtMvUO9UH7h3FvjBhd6WFWcEWxRmXUIlLxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=iHEP+nPF63HnULPauvbV5KVdd7FuS1yhtFuueO26xjo=;
	b=i/I5g7w1c2/acHTUcL9EqU03xe6gkh4qRPnWK8NA/N+458EbtR/UdnLS/fEJ3emlIeM2
	 HOJ5aDRYm4AnRSG888ogkitGZ5mSMWuPQUGuk1XAdygXz4OEwJMORcWm65PdF2DenE3VY
	 6FE3jFpx8Kkvd4UK2oszQxXunOGkGb7aJp6Ir6p3VTom4Shb1bOEMKjlCMrr8XvRuR+Sn
	 cX6GaUoBsK5ateCGyIxwS3hmmUFXobUaFppGY75HoEfEa+Ie/xfl0+HtFvhm2vILlGFB9
	 Ck3EcNC0bXjVlvPeY/SAR0PU8zc6ozxqrH2Msc4eRVlbgn5qB+I9tjJ6kPL7crRrCow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GtD/ntV5";
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42C2606A31A
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 20:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtD/ntV5
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f03983bc4cso417019e0c.1
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 12:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849359; x=1797454159; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iHEP+nPF63HnULPauvbV5KVdd7FuS1yhtFuueO26xjo=;
        b=GtD/ntV5DYL+4ouDCW49+/PVevdNTdPNcdTU6YBcmNDA7UulnHs/Yz2TtvakaN7GtZ
         ogbEUV5qbkcwMxbWOoxC+W4MzRpH1+Npy9HyDJSFWFinmqjAhfYoGUR5PZUvnzFzP5LX
         uhTgaq0qSNks1zLrFc+R8MuOcZXbBBgL9D1oYUEsFYoykrBVmxSrZ6CuckM6JMWWTaHN
         seyxRg4XmSpi8wFtInXXKB4GvnFslpb5rN5Ox6edyuor9m9YdNQp2J+CvqdikUSwZsv2
         A4LGrfyoarur29gYRqP87HUs2qOvsc6x4lVMz9pMvubMKqmbHTwG297vVi7trcrFZa38
         5+XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849359; x=1797454159;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHEP+nPF63HnULPauvbV5KVdd7FuS1yhtFuueO26xjo=;
        b=M02NzAYkmIeQEs2in1EbDUrVt16JL2yb53BoYxtN6ml7R1O951wmVNwcwF11qgbHzx
         S42I6U/IUY1HDWRkZJN0XcY/cAK5sUkYQCZAavV1/VGzIxGl07lR0I+Pr7dU6+PrFIDq
         XFHEEGtijx38/HUV0c3e5Qaq1NIdE6qDxkZvzK+N2zKRcfX5IgJ1/Jta5n8i6WyY/V7/
         kXmjEq5sB5WCzWG84dY7evAJq74Ce4tDY8Xl8WaWSo3FgjnDA/b6hLB4dRqgcRs1L/Cy
         2zolqN5pXSQfhEcLLvyKoifp3BxFU6wJn5G9D4fP29mCylPNwN0lgTOLSBEOt4gctV3g
         A1bg==
X-Forwarded-Encrypted: i=1; AL+hErHDF6cVSGh2IU+CMeBfR51q2/sZy9h2ngWEnRR6PK2T3cfO9Kz1GalVxk82V1RYxE1CcilqTdnQwzg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEZYscRvG/YgFf+WCmLceZGIZq/a1k6DnlR4cMtO9QH+aUNBrhz
	dI/ueu6UxIf0QddB4H2nCUSW3HI7LAo5gwFEZpGfzY7J2MfKRBfambjT
X-Gm-Gg: AZFdTZe4EzmttJ50bBPGqSDM8dfl7Swks4LWxw956Jc/CYEj54qWaDIa5fL+lPq9pLy
	GVNTTWI7JhT0ai7xeMqxesHiuQe5YwlUNtYaCHia0KzH8Ea4WYumTFmTn+2X28BY1dW5LNJ64LR
	Q+BjrA4Z2zBrpOr7SOCr7Hkwxvml0KwnLAwwXyx4QHDdNR1qfCLfmyEllJ22MO+8zVnyLB/H3OL
	LaWYasWLGsP4DL+afqJmvbYdoNAxvr+SSzf1hSIp9eyWUJYfqAYPZZBvOJ7kmWdZPHdIlON+Q1I
	Bx+wa9xx9/eFaUq9yQYJ5uSiTyKPHbb2Ukv2OIIQJfAYNMf16rAhti3LpzTRP5lKTyCmjSsvOqR
	TNXcenAFzF2RkGqmf+NFE1OsjFcD+jvqBho5Td8AqcMxNX0BQOhW81xKq0zo94cjEl7QvukCtcX
	UvN5vCmS477JMNvqS1Ti22GYdzELwOjqwDY5Zvnhe9vYkc5svy8l4C+R3dbMX3PU9Ll22CcbnL7
	fOb9g4FMxd1Jz4DSYMMu1TxEJJrYPL5fw5g8ccg3rQu1NfQxmWHAxbG6fmYdANxzXyf4OlJioZm
	o05qXEBgBFm6sc+H44oTI1utYeP72GWdtpIZcMAzNHC1yqJRh/hNxi6tKuZAryDERhWZwm2MEHb
	nylzDHQG9Sh7a0g6QfWJ+GIAlecBNA3gLVA==
X-Received: by 2002:a05:6122:d11:b0:5f0:4690:dcd7 with SMTP id 71dfb90a1353d-5f05315d616mr1557569e0c.3.1796849358674;
        Wed, 09 Dec 2026 12:49:18 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05302d45bsm1219361e0c.4.2026.12.09.12.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:49:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:49:09 -0800
Message-Id: <DNGHXNP2Y2HQ.26UHY4C7W53OC@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Quentin Monnet" <qmo@kernel.org>,
 "Tejun Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Andrea
 Righi" <arighi@nvidia.com>, "Changwoo Min" <changwoo@igalia.com>,
 <sched-ext@lists.linux.dev>, "Jose E . Marchesi"
 <jose.marchesi@oracle.com>, "David Faust" <david.faust@oracle.com>
Subject: Re: [PATCH bpf-next 0/3] bpf: Use GCC's __arena keyword for the BPF
 arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <20261209184915.3323180-1-vineet.gupta@linux.dev>
References: <20261209184915.3323180-1-vineet.gupta@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 10:49 AM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>  23 files changed, 110 insertions(+), 45 deletions(-)

Instead of touching every test, let's handle it the headers:

diff --git a/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h b/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
index 0eba529..67c99e1 100644
--- a/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
+++ b/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
@@ -44,6 +44,11 @@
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
diff --git a/tools/testing/selftests/bpf/progs/bpf_misc.h b/tools/testing/selftests/bpf/progs/bpf_misc.h
index ab9ded6..e0f7623 100644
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
index b871dc8..a9e36f8 100644
--- a/tools/testing/selftests/bpf/progs/verifier_loop_need.c
+++ b/tools/testing/selftests/bpf/progs/verifier_loop_need.c
@@ -188,7 +188,6 @@ __naked void constant_argument(void)
 	     "if r0 == 0 goto +3; r1 = r0; r2 = 0; call %[bpf_ringbuf_discard];");
 }
 
-#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
 /* Nothing checks where a pointer to arena points to */
 OK("an address in arena is not followed")
 NOT_WALKED
@@ -198,7 +197,7 @@ __naked void arena_address(void)
 	"r1 = %[arena] ll;"
 	"r6 = 1;"
 	"r7 = 0;"
-"1:	r1 = addr_space_cast(r6, 0x0, 0x1);"
+"1:	r1 = addr_space_cast(r6, 0, 1);"
 	"r0 = *(u64 *)(r1 + 0);"
 	"r6 *= 3;"
 	"r7 += 1;"
@@ -207,7 +206,6 @@ __naked void arena_address(void)
 	"exit;"
 	:: __imm_addr(arena) : __clobber_all);
 }
-#endif
 
 /*
  *	p = NULL; for (i = 0; i < 3; i++) { if (have) n += *p; p = &val; have = 1; }

pw-bot: cr
