Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470149;
	b=lfTnlLAurfnVKDp2hrN/DWvJuN9KOq0ETzIpsH40e2uxJVANJV7m/NDJO0wdzIFgdOvj
	 y2uIXPJZDiDopYD2PEc/jxKGKQeGfi+OGiUrKvBWl5QFKkeLNCI7NEaVdv1/fBXcPJfVK
	 cqwWmhqbNIIsSk4mF66qe7uJnUe+zAaEx25jbtjdYYCA26AD28RpEVopS917fvWJaLATU
	 UrNDdMFTFoH8u/3xtk+if2k7w98rR0LZRIiXYi7LYEbpztt71q3CMfM/hPrFnHAcuhB3Q
	 XWFMTImd6mvZqN5RqvhKIQyLVSvT46/Mglgs/ewL+b6yBq3aGaIfTB0NcAxtoFKyKHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470149;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ouU6w02t1uszhv1/xSX54SXhHNtw5/2OGcb3QOiv56c=;
	b=JXr8c0nUX98VV8injj6ofeikVrL9/ecBeYOpCmRAGaU7PAK2/49Iv5QIAj/tuAV5zdZX
	 Qv6PBp1ZWwrJO/czaFj84it2THGyZUIWeRWB8aUZByTG0FresYOzFqd2RsvB2QuIcKUzI
	 m2QAGNCgE5/Qgx+hbjhdck2r+xOtkCC//3Z+5gJiNaXaH6IY2KQItIY2AmrNBTzOZ/DQ3
	 RztZERFLNuDSPYDTlcqBtbmuiolcMDP13f9iHEJYWGggNUqkmITDIEHgPBB8EkGCsjwkA
	 MxNG7QU+qxKj3jv5XY0F386XGdOrys/1agvk8UmR6+YHJ38/CW7YnU7sDtRHXzxCh4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDZCOTCO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2841606A31F
	for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 15:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDZCOTCO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94F281F000D9;
	Mon, 28 Dec 2026 15:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470149;
	bh=ouU6w02t1uszhv1/xSX54SXhHNtw5/2OGcb3QOiv56c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DDZCOTCO6DHbmKxclfL4cQqCJ+hQdWADtIYHiFEUgCCKIiTqYX+Fx0hwGDcey1Qb/
	 4YmI6HmoUXC6AnLg3GTWR4C75zx7tmARbMhiil32gLJEv4twHUtgQTkao3vaFaXKiz
	 hqzFxWcY7e4S8XrWoOyTBq9C9oR6GllO6AnW0fWNEDCYy1v3UdN2rur0kWvCa1ufsF
	 u0XM/arTCYfLsc0nJLEBsu4/YdilbDucqgiw74OIBnT+2lwz9FUv+h5a7RghrqLELG
	 GZmwUTUTVP/ynXbLSfUGLF2g1b/fXJpSNZxJ1Kk7pTa+w1AV1G67MZxprCI0oRdk9y
	 DZba6Eb4JTpuA==
Message-ID: <sashiko-outbox-290564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] sched_ext: Check the owner of p->scx.bpf_priv in
 scx_bpf_task_priv()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261228144751.613288-2-changwoo@igalia.com>
References: <20261228144751.613288-1-changwoo@igalia.com>
 <20261228144751.613288-2-changwoo@igalia.com>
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
Date: Mon, 28 Dec 2026 15:02:29 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] sched_ext: two full atomic RMWs per lookup in
  scx_bpf_task_priv()
- [Medium] sched_ext: scx_bpf_task_priv() calls kfunc on every foreign
  task lookup
- [Low] sched_ext: 32-bit sch->id truncation aliases 0 in
  scx_bpf_task_priv()
- [Low] sched_ext: unaligned static own_id in scx_bpf_task_priv() risks
  false sharing
--

commit c25316f72a6bbf4223c164eadfaa95f8d9301fcd
Author: Changwoo Min <changwoo@igalia.com>

sched_ext: Check the owner of p->scx.bpf_priv in scx_bpf_task_priv()

This commit records the low 32 bits of the owning scheduler's id and a
sequence count alongside p->scx.bpf_priv, updated under the task's rq
lock.  scx_bpf_task_priv() reads all three with read barriers and
returns the value only when the count is even and unchanged and the id
matches the caller.

> diff --git a/kernel/sched/ext/sub.h b/kernel/sched/ext/sub.h
> index 8de707c416268..b79e24e2ce1af 100644
> --- a/kernel/sched/ext/sub.h
> +++ b/kernel/sched/ext/sub.h
> @@ -12,6 +12,27 @@
> =20
>  #include "internal.h"
> =20
> +/*
> + * Follows the seqcount write protocol. Writers hold @p's rq lock, or @p=
 isn't
> + * visible yet. See sched_ext_entity's @bpf_priv for the read side.
> + */
> +static inline void scx_set_task_bpf_priv(struct task_struct *p, u64 priv,
> +					 u64 sched_id)
> +{
> +#ifdef CONFIG_64BIT
> +	u32 seq =3D p->scx.bpf_priv_seq;
> +
> +	WRITE_ONCE(p->scx.bpf_priv_seq, seq + 1);
> +	/* Also orders what ops.init_task() stored to what @priv points to */
> +	smp_wmb();
> +	WRITE_ONCE(p->scx.bpf_priv, priv);
> +	WRITE_ONCE(p->scx.bpf_priv_sched_id, (u32)sched_id);

[Severity: Low]
Can truncating sched_id to 32 bits alias the 0 sentinel in
scx_bpf_task_priv()?

scx_alloc_sched() increments scx_sched_id_cursor monotonically without
skipping multiples of 2^32, so a scheduler with (u32)sch->id =3D=3D 0 stores
0 in bpf_priv_sched_id while bpf_priv holds a live pointer.  Because
scx_bpf_task_priv() only checks !id inside id !=3D (u32)own_id, another
scheduler whose own_id is still 0 (or an unassociated program) sees
0 =3D=3D 0 and returns the foreign bpf_priv pointer.

A reattached BPF object with a stale non-zero own_id also hits the !id
return without refreshing own_id, breaking lookups for its own tasks,
and two live schedulers whose ids differ by a multiple of 2^32 collide.
Skipping (u32)id =3D=3D 0 in scx_alloc_sched() and checking !id before the
own_id comparison would prevent the zero-sentinel aliasing.

[ ... ]

> diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/i=
nclude/scx/compat.bpf.h
> index 83d37e51572ee..90aa96c9e2bc6 100644
> --- a/tools/sched_ext/include/scx/compat.bpf.h
> +++ b/tools/sched_ext/include/scx/compat.bpf.h
> @@ -524,24 +524,85 @@ scx_exit_task_args_priv(const struct scx_exit_task_=
args *args)

[ ... ]

> +static __always_inline void __scx_smp_rmb(void)
> +{
> +#if defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_s390)
> +	barrier();
> +#else
> +	volatile u64 v =3D 0;
> +	u64 r;
> +
> +	/* Use the result, or clang may emit the unordered non-fetching add */
> +	r =3D __sync_fetch_and_add(&v, 0);
> +	asm volatile("" :: "r"(r));
> +#endif
> +}

[Severity: Medium]
Does calling __scx_smp_rmb() twice per scx_bpf_task_priv() lookup add
heavy atomic barrier overhead on non-x86/s390 architectures?

On architectures other than __TARGET_ARCH_x86 and __TARGET_ARCH_s390 (or
builds that omit -D__TARGET_ARCH_*), __sync_fetch_and_add(&v, 0) lowers
to a full-barrier atomic RMW rather than a read barrier: LDADDAL on
arm64 LSE (or LL/SC with DMB ISH), amoadd.d.aqrl on riscv64, and two
full sync instructions around ldarx/stdcx. on powerpc64 (four full syncs
per lookup).

Because scx_bpf_task_priv() runs on hot scheduling paths, including
callbacks that already hold the task rq lock, this regresses the O(1)
fast path compared to the single READ_ONCE() it replaces.

[ ... ]

>  static __always_inline u64 scx_bpf_task_priv(const struct task_struct *p)
>  {
>  	struct sched_ext_entity___bpf_priv *scx =3D (void *)&p->scx;
> +	static u64 own_id;

[Severity: Low]
Can this unaligned static own_id in .bss suffer from false sharing?

Zero-initialized BPF globals are packed into a single .bss array map, so
linker layout can place this hot read-mostly variable on the same
cacheline as frequently written scheduler globals (such as vtime_now in
scx_simple.bpf.c), causing cacheline bouncing on every lookup.  Aligning
own_id to SCX_CACHELINE_SIZE, as struct cmask_rotor_slot in cid.bpf.h
does, would isolate it.

[ ... ]

> +	id =3D READ_ONCE(scx->bpf_priv_sched_id);
> +	if (unlikely(id !=3D (u32)own_id)) {
> +		u64 cur;
> +
> +		if (!id)
> +			return 0;
> +		/*
> +		 * Unset on first use, stale if this object is detached and
> +		 * attached again
> +		 */
> +		cur =3D scx_bpf_sched_id___new();
> +		if (cur !=3D own_id)
> +			own_id =3D cur;
> +		if (id !=3D (u32)cur)
> +			return 0;
> +	}

[Severity: Medium]
Will every foreign task lookup under sub-schedulers pay an out-of-line
kfunc call to scx_bpf_sched_id___new()?

When own_id is already valid, any task belonging to another scheduler
has a non-zero id !=3D (u32)own_id and falls into this branch.  Each such
lookup (for example, a cross-scheduler waker) invokes scx_bpf_sched_id(),
which takes an RCU read lock and calls scx_prog_sched() (doing two
bpf_prog_get_assoc_struct_ops() lookups for cid-form schedulers) only to
confirm cur =3D=3D own_id and return 0.

An unassociated program where scx_bpf_sched_id() returns 0 also leaves
own_id at 0 and incurs the kfunc call on every task with a non-zero id.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228144751.6132=
88-1-changwoo@igalia.com?part=3D1
