Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842839;
	b=qdpKDAz51vMUoyUT+G1tSnOJFdIBiCxYLLeAltm3p1oO7z4k9J3fuzmlw4AOy/jL/Tza
	 I6MsI9FlxraVZzJjfvZEqw8I6hInH2xZi618IInpzBCYHBBCAg/Kg4Mr8gAAGtxQIxhAa
	 GYJBo9lD3mGjeJKRIKWzjptsn9TOqyUrZ2ecs4Qzsvtj5AHyCAlK0i10nhRoD2kUSPL8D
	 Rurcp7e9ClgMzw4Si76geQRK5DbSK6P0TXAX1biHGR06aOpsZk/qEz9tDNy6/ubATxRpC
	 rygK2mLQKkVNxaLpBowJdVB5GFrRR7g+NT0/zR9M/fLjSfs7axFyRk/kzM1dsQZvEtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842839;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DB5jClyp2GT9eFf3hdyp8eSxce4z6vZaURZ+iYVPXiw=;
	b=JO2mBuUVGmL3MZvH7WvILSOu1D8AtzWjtKCXaxqDYQkTkPqe8xAwubPw+cnKzsQbLP5h
	 JTHjYCBWFU0wlb5oUWS3w22d8gloUKaIlQFVH7Pn5hbviiS1nTsMQ7y6e6wb5MODSMFFF
	 cxCqnzOKnn/LPeYWQNI+yOQaJMP8ykf1z6apGTKQmtePI9Lmkalu7MEQiy1BAo0HvAsgy
	 c5QDQ9l6ug/ETydP8Sdntkg3GzPQxC0JwRhR+ianm2g/PuSEJkO1M3JlJ6XuqPFzF/3+u
	 /3HqLRih58fHN9qKlmrXE8l88DMXjOUcNoUC9Jrpfu41D+gk/lj/UEV3BrqJQ0ROhpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtScOm6i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D00606A323;
	Wed,  9 Dec 2026 19:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtScOm6i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF8A11F0092B;
	Wed,  9 Dec 2026 19:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842838;
	bh=DB5jClyp2GT9eFf3hdyp8eSxce4z6vZaURZ+iYVPXiw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XtScOm6iJJcYUjfxlssSWQzlq0hcBRLYufzD0hEm9l7cHzn0QMmb2aVkhn3NV9PML
	 7KbryLEQWBHTFfY7rCICLle2jSAqKb+jM9eukPojgFripucn5oobGaFlx56F/rC/N9
	 bly/fc9BIb0YbuoaIDs4VrztHM7sJy1Nj1ahEsXAqkIWxsdphQEK6MhLtMyflZHoOA
	 P0VY664lI9VbHKf1uLZZiw8YlMRSaBm8M9Rfr0wD0qZPLDDPQgrTto6QDI8CDuRIEq
	 zbHR+RcxJ5XADsRymmSyV2O44SNXZfYrZsBXPg0LbWEfmLJ8r3WUSa35bepZaqCTZ3
	 xf2OOJ5pNVxig==
Message-ID: <sashiko-outbox-259412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 3/3] selftests/bpf: Run the arena tests with
 GCC's __arena keyword
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Gupta" <vineet.gupta@linux.dev>, bpf@vger.kernel.org
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261209184915.3323180-4-vineet.gupta@linux.dev>
References: <20261209184915.3323180-1-vineet.gupta@linux.dev>
 <20261209184915.3323180-4-vineet.gupta@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:00:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/bpf: hex operands in arena_address() break GNU
  binutils < 2.47
- [Medium] selftests/bpf: clang-only variable guards break GCC
  arena_atomics tests
- [Medium] selftests/bpf: clang-only atomic builtins break GCC
  arena_atomics build
--

commit a82df7d1e6df3cced5c426c40ffdc4d7dd837a43
Author: Vineet Gupta <vineet.gupta@linux.dev>

selftests/bpf: Run the arena tests with GCC's __arena keyword

This commit updates the remaining arena selftests and __skip_without_arena
to also accept GCC's __BPF_FEATURE_ARENA macro alongside clang's
__BPF_FEATURE_ADDR_SPACE_CAST so the tests build and run under GCC.

> diff --git a/tools/testing/selftests/bpf/progs/arena_atomics.c b/tools/te=
sting/selftests/bpf/progs/arena_atomics.c
> index 869742da15241..e06dcdd576faf 100644
> --- a/tools/testing/selftests/bpf/progs/arena_atomics.c
> +++ b/tools/testing/selftests/bpf/progs/arena_atomics.c
> @@ -21,14 +21,15 @@ struct {
>  #endif
>  } arena SEC(".maps");
> =20
> -#if defined(ENABLE_ATOMICS_TESTS) && defined(__BPF_FEATURE_ADDR_SPACE_CA=
ST)
> +#if defined(ENABLE_ATOMICS_TESTS) &&				\
> +	(defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA))
>  bool skip_all_tests __attribute((__section__(".data"))) =3D false;
>  #else
>  bool skip_all_tests =3D true;
>  #endif

[Severity: Medium]
Can arena_atomics.c compile with GCC when ENABLE_ATOMICS_TESTS is defined?

and(), or(), and xor() call clang's __c11_atomic_fetch_and(),
__c11_atomic_fetch_or(), and __c11_atomic_fetch_xor() builtins inside
#ifdef ENABLE_ATOMICS_TESTS blocks, which GCC does not implement, so
building with bpf-gcc and -DENABLE_ATOMICS_TESTS fails under -Werror.
Since stdatomic.h is already included, switching those calls to standard
C11 atomic_fetch_{and,or,xor}_explicit() would work on both compilers.

> =20
> -#if defined(ENABLE_ATOMICS_TESTS) &&		  \
> -	defined(__BPF_FEATURE_ADDR_SPACE_CAST) && \
> +#if defined(ENABLE_ATOMICS_TESTS) && \
> +	(defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_ARENA)=
) && \
>  	(defined(__TARGET_ARCH_arm64) || \
>  	 defined(__TARGET_ARCH_x86) || \
>  	 (defined(__TARGET_ARCH_riscv) && __riscv_xlen =3D=3D 64) || \

[Severity: Medium]
Will test_load_acquire() and test_store_release() pass under GCC while
their arena globals are still guarded by #if __clang_major__ >=3D 18?

Under GCC, __clang_major__ evaluates to 0, so both #else fallback blocks
are compiled:

tools/testing/selftests/bpf/progs/arena_atomics.c {
	#if __clang_major__ >=3D 18
	__u8 __arena_global load_acquire8_value =3D 0x12;
	...
	#else
	__u64 __arena_global load_acquire8_value;
	...
	#endif
}

That leaves load_acquire{8,16,32,64}_value zero-initialized, failing all
four ASSERT_EQ checks in test_load_acquire() on every architecture.  Both
fallbacks also declare the 8-, 16-, and 32-bit globals as __u64, which
breaks sub-64-bit offset-0 stores in test_store_release() on big-endian
s390.  Guarding those declarations with !defined(__clang__) ||
__clang_major__ >=3D 18 would keep the clang-17 workaround without breaking
GCC.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/verifier_loop_need.c b/too=
ls/testing/selftests/bpf/progs/verifier_loop_need.c
> index b871dc8fd5171..1db22a6584abb 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_loop_need.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_loop_need.c
> @@ -188,7 +188,7 @@ __naked void constant_argument(void)
>  	     "if r0 =3D=3D 0 goto +3; r1 =3D r0; r2 =3D 0; call %[bpf_ringbuf_d=
iscard];");
>  }
> =20
> -#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
> +#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(__BPF_FEATURE_AREN=
A)
>  /* Nothing checks where a pointer to arena points to */
>  OK("an address in arena is not followed")
>  NOT_WALKED

[Severity: Medium]
Does arena_address() still fail to assemble with GNU binutils older than
2.47 because it spells the address-space operands in hexadecimal?

tools/testing/selftests/bpf/progs/verifier_loop_need.c:arena_address() {
	...
"1:	r1 =3D addr_space_cast(r6, 0x0, 0x1);"
	...
}

As noted in commit 0a2eb9a7fa34 ("selftests/bpf: Spell the addr_space_cast
address spaces in decimal"), GNU binutils before 2.47 rejects hex operands
on addr_space_cast even though it supports the mnemonic (so GCC still
defines __BPF_FEATURE_ARENA).  Spelling them as (r6, 0, 1) matches the
other arena selftests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209184915.3323=
180-1-vineet.gupta@linux.dev?part=3D3
