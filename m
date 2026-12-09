Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844412;
	b=XOi2odmwzJnuopio+gLKVMZeGqVQXIQdOamkbkvCdPeykBZ5bh/1P8AXPpBS9cvE06VB
	 0un+JJjKrFTZF8x37LaGfrjmTeZF45cf6VukMasdX1CoVTXlZZw1Ruh6IlxSIliyXVaVy
	 CzCAkJkUQZ02w6pLTEzWRxeVNaedIjouEfNiWwK5DRXcDUU1As+HIoGqXlmUIhNGpRbbA
	 6yvWOMHV5teclQ44lJ8L4meCLioMAdvzYkx3W1iinTfMdS5UDdtYyJYHdDYcPEwJFPA/c
	 gIPJnA3+kdS8zHas7UsmdFRhkCMH4gLRVJ0PC3pSVIFZrA1jqloevHdbqJO7FXPZkUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844412;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=tjWCkaDGE43ug9V+BD5nB3ppkWaL2A0wyHglZ2TCpOE=;
	b=Iq/Jxs2v1TBgp8Yt0hmL0E4TOsp1iYxM71DDin6qhZ/vBsjvMACsWKEJ5qKgL+8p6gE+
	 69QNxTc43JYpziNg9mhfUv84ACggPSaZAOCJmW8n+xYgVmPbQbmb/besa47GBpYoRQ3Bj
	 /K6gcYnomndb0p8O9vlVG2QEJXs/N/cxWsJIk2AmOd18X56l2EPEG4aODuhiGVZO2JEl6
	 g87doESYwIMQRtqVehaHxT+ZD/xwEwwz+SnM1lGOu0syRuJJ5u/6DNuhPSrsXyKkzdYMF
	 B3DChYGu2JzoHMrCfiVr2ZTT9/4BsLQYuyHBK04gqcshLBc2ClNx+NDNwE/S5VRuX7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cv8czTqG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3EF606A31A;
	Wed,  9 Dec 2026 19:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cv8czTqG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB291F00A11;
	Wed,  9 Dec 2026 19:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844412;
	bh=tjWCkaDGE43ug9V+BD5nB3ppkWaL2A0wyHglZ2TCpOE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=cv8czTqGB1ne5dGwDSy3fAPQig/WqCrAtMPehQ5xpk1tic7BNy16lU1jJvvoTJMt1
	 uF2q76+gwusthFUQBa7rhnaEpCABBcikk0kmRdS71IsU4vqvMnhoBRgl2/kNXQ7TrO
	 L1XNNWjJTQ8ouvhYNlNaFQX9d6GQ/jKVuR46M/XoLMg0VKJE3077M+SnkcvE+loVvH
	 K4ngiVph8Hcz5EXmZiux8YwuHgvD9dgJxLlplV9x7MWUiMBTvCy2fwzMEpcdNDD8ne
	 IqJJUZSTG1SGtR/TjgCN7HzAoeHXsyo/17UzxguPWAnrvyRXnoHZWKYdzyKv2hjfwp
	 HUlkON8JeXs5g==
Content-Type: multipart/mixed; boundary="===============8999326515677373374=="
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <1e37a01a7f824cf130efb3520ac018c56929f5fd6c9c54c96ec52970b812d30d@mail.kernel.org>
In-Reply-To: <20261209184915.3323180-3-vineet.gupta@linux.dev>
References: <20261209184915.3323180-3-vineet.gupta@linux.dev>
Subject: Re: [PATCH bpf-next 2/3] sched_ext: Use GCC's __arena keyword for the BPF arena
From: bot+bpf-ci@kernel.org
To: vineet.gupta@linux.dev,bpf@vger.kernel.org
Cc: vineet.gupta@linux.dev,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,martin.lau@linux.dev,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,qmo@kernel.org,tj@kernel.org,void@manifault.com,arighi@nvidia.com,changwoo@igalia.com,sched-ext@lists.linux.dev,jose.marchesi@oracle.com,david.faust@oracle.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  9 Dec 2026 19:26:51 +0000 (UTC)

--===============8999326515677373374==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> sched_ext: Use GCC's __arena keyword for the BPF arena

TL;DR:
- New GCC branch lacks the !__STRICT_ANSI__ check, so with -std=c11 it may
  leave __arena as a non-keyword and break arena users
- Comment about skipping #ifndef __arena fallbacks looks inaccurate;
  __arena_global defined as __arena may end up empty

> diff --git a/tools/sched_ext/include/scx/bpf_arena_common.bpf.h b/tools/sched_ext/include/scx/bpf_arena_common.bpf.h
> index 2043d66940ea..51f16ff02958 100644
> --- a/tools/sched_ext/include/scx/bpf_arena_common.bpf.h
> +++ b/tools/sched_ext/include/scx/bpf_arena_common.bpf.h
> @@ -21,6 +21,18 @@
>  #define __arena_global __attribute__((address_space(1)))
>  #define cast_kern(ptr) /* nop for bpf prog. emitted by LLVM */
>  #define cast_user(ptr) /* nop for bpf prog. emitted by LLVM */
> +#elif defined(__BPF_FEATURE_ARENA) && !defined(BPF_ARENA_FORCE_ASM)

The bpftool change in this series tests !defined(__STRICT_ANSI__) before
emitting the keyword form, because GCC defines __BPF_FEATURE_ARENA but
disables the __arena keyword in strict ISO C modes such as -std=c11.

This branch has no such check.  With GCC -std=c11, would it be taken, with
"#define __arena __arena" then leaving an identifier that is not a
keyword?  That would break every "void __arena *" use in this header and
the __arena_global users such as scx_qmap.bpf.c.

Should this be:

#elif defined(__BPF_FEATURE_ARENA) && !defined(__STRICT_ANSI__) && !defined(BPF_ARENA_FORCE_ASM)

to match bpftool?

> +/*
> + * GCC spells the arena address space as the keyword __arena, and places
> + * arena globals in .addr_space.1 itself. Defining __arena to itself keeps
> + * the keyword, and makes the #ifndef __arena fallbacks elsewhere skip.
> + */
> +#ifndef __arena
> +#define __arena __arena
> +#endif
> +#define __arena_global __arena

Is the claim that this "makes the #ifndef __arena fallbacks elsewhere skip"
accurate?  The only "#ifndef __arena" in sched_ext is the clang branch of
this same file, which is mutually exclusive with this one.

bpf_testmod.h has another fallback, but it is not co-included with the scx
headers.  If it were, skipping it would drop the btf_type_tag("arena") that
header adds.  libarena/include/bpf_arena_common.h defines __arena
unconditionally, so including it after this header would be a macro
redefinition rather than a skip.

Also, since __arena_global is defined as __arena, would an earlier empty or
different definition of __arena (honoured by the #ifndef) silently make
__arena_global empty, so that arena globals are no longer placed in
.addr_space.1?  The clang branch keeps __arena_global independent of
__arena.  Could __arena_global be defined as the bare keyword instead?

> +#define cast_kern(ptr) /* nop for bpf prog. emitted by GCC */
> +#define cast_user(ptr) /* nop for bpf prog. emitted by GCC */
>  #else
>  
>  /* emit instruction: 


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48381327569
--===============8999326515677373374==--
