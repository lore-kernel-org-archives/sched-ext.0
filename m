Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855052;
	b=p12P7N4LW1gBB+bOIUvLc73tDRxkfsc3up8GmgQFwKkqTStPkwZ2VFutwUB2LCQOZhPT
	 kSIivtKGROBxxNVjprahrFUomO43ztZManCLQ72yGWWLOPKXnybtKHv6K60g8nv8DTNUV
	 m3Fbq5opmljH4lhVPfu4S/wAgizBUFq6Pz6Ot3WHrSTmEY2Kwy0U3rxPL9yRYD/fifrZP
	 pWeoQ79zpcq5Kqt3LLoD2ri8DSTzBcS+sqdC6PhVAA6DI9vIgX9KZN4KKC2p55QQx0BkG
	 4ZYpNILTdIVf2efhoROYEjmuXPwr6zGo+lmLMgvXA5j6mc7HEjkgb3ZZE2xeU/MWx8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855052;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=v8AaStusg1i9eGp1EAcLSextn8EBrfnGe8gp4JU/rDY=;
	b=Ydzg1wBdkmxWiR1RFK/tP2pVAFBdCQthnvExm5Peth67N8xGzfLwWgEZ0rxM9crQB0ae
	 2E/tcbAJYOaAIudiWWqOZQiMm84yeefGE+TRGIpJj35ldzq5wVL7GCrIYxDLAn0zpM2N0
	 qKNvM8zjGgjcsEMwCIDJR5j/ebTctYo/COpijzlOHZ29PZcRLEV8reigiYX29zhL0h1zN
	 cmC2sEmSS868Ry9ypjio8nHHJT8sqhEicu1aTusHxovPM/23Vq7UrIfQvXix16mlGMBaT
	 SaI7FE8QGiODaweGTZrsvbwKAKWC7U7I287MwjUyMmW6njHymYVj8iKsWhHNLBh3ZdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="vpqC/OrL";
	arc=none smtp.remote-ip=95.215.58.124
Received: from mta1.migadu.com (out-124.mta1.migadu.com [95.215.58.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82294606A31A
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 22:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82294606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vpqC/OrL
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=pA/8HVBmGSymZruQiFKD7PS82+E7ORVI9YsZjd3nCKM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796855047; v=1; x=1797459847;
 b=vpqC/OrLTl3XTSyqxkLgLvCZj73LgZSLPloBkLIsPrbHXZRSBO+4SynGEXBG+JYxuXy5l08x
 J//bEKJBFlxgXhki7frW3psBRUtI/kNbubKc/9HfR1k69T7pE0rtPtdfRYgJGOllWLr/XKUJph1
 am7zALcKFiBo0LMxKKu97x2k=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c4ee4322aa04eee7;
	Wed, 09 Dec 2026 22:24:07 +0000
X-Mizu-Trace-ID: c4ee4322aa04eee7
X-Migadu-Flow: FLOW_OUT
Message-ID: <e2e82b2e-96ba-4d0f-9c89-ac3405034d9a@linux.dev>
Date: Wed, 9 Dec 2026 14:23:53 -0800
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next 0/3] bpf: Use GCC's __arena keyword for the BPF
 arena
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Quentin Monnet <qmo@kernel.org>,
 Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
 Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>,
 sched-ext@lists.linux.dev, "Jose E . Marchesi" <jose.marchesi@oracle.com>,
 David Faust <david.faust@oracle.com>
References: <20261209184915.3323180-1-vineet.gupta@linux.dev>
 <DNGHXNP2Y2HQ.26UHY4C7W53OC@gmail.com>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <DNGHXNP2Y2HQ.26UHY4C7W53OC@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 12:49 PM, Alexei Starovoitov wrote:
> On Wed, Dec 09, 2026 at 10:49 AM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>>   23 files changed, 110 insertions(+), 45 deletions(-)
> Instead of touching every test, let's handle it the headers:

Yes good idea, although there's a corner case or two, see below...


> diff --git a/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h b/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
> index 0eba529..67c99e1 100644
> --- a/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
> +++ b/tools/testing/selftests/bpf/libarena/include/bpf_arena_common.h
> @@ -44,6 +44,11 @@
>   #define cast_user(ptr) bpf_addr_space_cast(ptr, 1, 0)
>   #endif
>   
> +/* Once __arena is defined, GCC and clang are the same to the progs. */
> +#ifdef __BPF_FEATURE_ARENA
> +#define __BPF_FEATURE_ADDR_SPACE_CAST 1
> +#endif
> +
>   void __arena* bpf_arena_alloc_pages(void *map, void __arena *addr, __u32 page_cnt,
>   				    int node_id, __u64 flags) __ksym __weak;
>   int bpf_arena_reserve_pages(void *map, void __arena *addr, __u32 page_cnt) __ksym __weak;
> diff --git a/tools/testing/selftests/bpf/progs/bpf_misc.h b/tools/testing/selftests/bpf/progs/bpf_misc.h
> index ab9ded6..e0f7623 100644
> --- a/tools/testing/selftests/bpf/progs/bpf_misc.h
> +++ b/tools/testing/selftests/bpf/progs/bpf_misc.h
> @@ -166,7 +166,7 @@
>   #define __success		__test_tag("test_expect_success")
>   #define __description(desc)	__test_tag("test_description=" desc)
>   #define __skip(reason)		__test_tag("test_skip=" reason)
> -#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
> +#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)
>   #define __skip_without_arena
>   #else
>   #define __skip_without_arena	__skip("compiler does not support the arena address space")
> diff --git a/tools/testing/selftests/bpf/progs/verifier_loop_need.c b/tools/testing/selftests/bpf/progs/verifier_loop_need.c
> index b871dc8..a9e36f8 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_loop_need.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_loop_need.c
> @@ -188,7 +188,6 @@ __naked void constant_argument(void)
>   	     "if r0 == 0 goto +3; r1 = r0; r2 = 0; call %[bpf_ringbuf_discard];");
>   }
>   
> -#ifdef __BPF_FEATURE_ADDR_SPACE_CAST

+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)

because older GNU assembler will fail here.
But agree with the direction. I'll send a v2.

Thx,
-Vineet

>   /* Nothing checks where a pointer to arena points to */
>   OK("an address in arena is not followed")
>   NOT_WALKED
> @@ -198,7 +197,7 @@ __naked void arena_address(void)
>   	"r1 = %[arena] ll;"
>   	"r6 = 1;"
>   	"r7 = 0;"
> -"1:	r1 = addr_space_cast(r6, 0x0, 0x1);"
> +"1:	r1 = addr_space_cast(r6, 0, 1);"
>   	"r0 = *(u64 *)(r1 + 0);"
>   	"r6 *= 3;"
>   	"r7 += 1;"
> @@ -207,7 +206,6 @@ __naked void arena_address(void)
>   	"exit;"
>   	:: __imm_addr(arena) : __clobber_all);
>   }
> -#endif
>   
>   /*
>    *	p = NULL; for (i = 0; i < 3; i++) { if (have) n += *p; p = &val; have = 1; }
>
> pw-bot: cr

