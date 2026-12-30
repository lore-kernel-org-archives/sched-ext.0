Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591466;
	b=izl91XieTtWJAz0NaFUXB9DbvsjZGDKX5S5gMrqMAT9dSA2THWtICfi2CyEgVxaZlUdi
	 JndIJZ8WXxU4a/I/5HfnrLi1022VYZouU6NvNNa6rbnGJ2YxDK8Dw+1W6WZuDWU7OKT96
	 xkHcYE3uVb4ejNyUNDsOwpzmVEi2eFwcqiLIzTgCNdLrtWlcZ4BZGJe/yMz/I+2z2dVbi
	 WzcQzgZyZ09Ggz5RxcPdnSxqZ7q269awiMpnQ9/A0yq3Zgxe/+oMhWzCMSRFHpQW6Z3Pv
	 bbNsXHkRrJ1udlcbUBdtKBO8ls0F3GaMuu8mou21A01lu537E+BUk/iM/Jizcot9CFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591466;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vahktiZMzRx8WglinDuCcluyCGTbwz/n8v0bhQZga24=;
	b=lZcYZy41jTc/Ot2t3s9e3/DPl5faSv9hFZWU5/A2HdWxEdotLxmz6/nwncLi5A21gl/g
	 UkrGNwHuZQkiqao7etsL9SJv29nlJfYdVhwgml0PzP9Mthax68VWWr/yf9D0LvkSlDbUI
	 HJGovjwJpd5cNpeSCTmf5mR9LlRGBz3UflgMda8I1bp25GLwMBIYNHrlxP5nl+AmexSYN
	 2pY5NKX98F6//pzxQKtduUjg/GsXwwn1h8zg9epF4GWD4yF+nf60qV6BKALgmM6iysyi0
	 1p+F2PCxXW9FqkmD+nXt5dvVIV6L8AErmedqf+/2K2qIHGO4oLPtGLJNWtUToOakQmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AduzSvuC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3A8606A335
	for <sched-ext@lists.linux.dev>; Wed, 30 Dec 2026 00:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AduzSvuC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF611F000DA;
	Wed, 30 Dec 2026 00:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591466;
	bh=vahktiZMzRx8WglinDuCcluyCGTbwz/n8v0bhQZga24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AduzSvuCYvtWZDn5uQiPX7laseVGyj/m5/ucQTeED4Tdzc2PSQKBon5FT+EdLbq13
	 hnBNT45Gema4WH28RdyIxdQF4184eh9Nrn2+tUDUt1M0K1VQqpIhQqD74pMN6pzaw3
	 M7xDT8xjy7FvcITi6u2sCL9W10hqsKjPEmkhqafWCDfU/EIK0lR04di42nrEuQ3v8z
	 BS4nfdadpSjm2lRaDREhAHB0Le2hUzDvi0+iX7Wg9C0ZO5S1taDMHaa/c7OX1zoiJL
	 eWQk8f1s3RwbmjV9IOG8TRd21UzwZ0tZ36xWRhKEQypfCUJ3OEVeWXaROnys45oBJk
	 TVGxM08yCALxw==
Message-ID: <sashiko-outbox-292204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/2] sched_ext: Check the owner of p->scx.bpf_priv in
 scx_bpf_task_priv()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261230003149.1272512-2-changwoo@igalia.com>
References: <20261230003149.1272512-1-changwoo@igalia.com>
 <20261230003149.1272512-2-changwoo@igalia.com>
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
Date: Wed, 30 Dec 2026 00:44:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched_ext: scx_bpf_task_priv() calls kfunc on every foreign
  task lookup
- [Low] sched_ext: 32-bit sch->id truncation aliases 0 in
  scx_bpf_task_priv()
--

commit a95d10aba047b33306ddaa90a1672c2e0f2896ce
Author: Changwoo Min <changwoo@igalia.com>

sched_ext: Check the owner of p->scx.bpf_priv in scx_bpf_task_priv()

This commit stores a 32-bit scheduler ID and a sequence counter alongside
p->scx.bpf_priv, and updates scx_bpf_task_priv() to verify ownership and
consistency locklessly while caching the caller's scheduler ID.  It also
marks scx_bpf_sched_id() as KF_SPINLOCK_SAFE and adds __scx_read_mostly.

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
Can truncating sched_id to 32 bits alias the 0 sentinel or collide with
another active scheduler?

scx_alloc_sched() allocates sch->id via atomic64_inc_return() without
skipping multiples of 2^32.  When sch->id has low 32 bits equal to 0,
bpf_priv_sched_id is written as 0 alongside a non-zero bpf_priv.

In scx_bpf_task_priv(), if (!id) is only checked inside the
id !=3D (u32)own_id branch.  A caller whose static own_id is still 0 skips
the mismatch branch and receives the foreign bpf_priv pointer, while a
reattached object with a stale non-zero own_id returns 0 without
refreshing own_id.  Two active schedulers whose 64-bit IDs differ by a
multiple of 2^32 also share the same 32-bit ID and return each other's
bpf_priv.

Skipping IDs with (u32)id =3D=3D 0 in scx_alloc_sched() and checking !id
before comparing against own_id would avoid the zero-sentinel aliasing.

[ ... ]

> diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/i=
nclude/scx/compat.bpf.h
> index 83d37e51572ee..7b0d26cd65c42 100644
> --- a/tools/sched_ext/include/scx/compat.bpf.h
> +++ b/tools/sched_ext/include/scx/compat.bpf.h
> @@ -524,24 +524,85 @@ scx_exit_task_args_priv(const struct scx_exit_task_=
args *args)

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
Does this invoke scx_bpf_sched_id___new() on every lookup of a task owned
by another scheduler?

In a sub-scheduler hierarchy, looking up a task belonging to a parent,
child, or sibling scheduler hits id !=3D (u32)own_id with a non-zero id even
when own_id is already cached and valid.  Each lookup then calls
scx_bpf_sched_id(), taking an RCU read lock and resolving
scx_prog_sched() via bpf_prog_get_assoc_struct_ops() (twice for cid-form
schedulers) only to confirm cur =3D=3D own_id and return 0.

Because scx_bpf_sched_id() is marked KF_SPINLOCK_SAFE, foreign-task
lookups inside a BPF spin lock now pay this kfunc and RCU overhead inside
the critical section, extending lock hold times.  Unassociated programs
where scx_bpf_sched_id() returns 0 also keep own_id at 0 and call the
kfunc on every task with a non-zero id.

Refreshing own_id on attach instead of querying scx_bpf_sched_id() on
every mismatch would keep foreign lookups off the kfunc path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230003149.1272=
512-1-changwoo@igalia.com?part=3D1
