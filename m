Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040808;
	b=5N+ojAhzVH/epUfMna8XmVeMccsqP+O9NqY+05yn6aSTe67f+GQo22Q6l8Ka7/pQpLZy
	 Iw7ED1KDlsQ2Dbbl1GibDW/ew98JvMT5CnJnqX0GE+UKc0nFdfgSF22pkSuwXpzekKujc
	 VE3sX6lW5vMaEC5/NObi60O3r3+1g1cz/1z3zHA2yDbOlL+2LvJ4gv/E5im3MWGUO6Z6C
	 4LZKRBPG/awIBUF5IhMlU+vKx86b2eMB9MyEm+xdIrk4sRFwT4GpP4qXto4V2RhrsOqzz
	 EzEoO0MFjYr0BFRoD5mTX1ht3Q1WU+McFXSNeN/4/w6OyBAN7ogP7QAHWjVBjCkH+Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040808;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OKSNBm4R1/Fawv/dYV7jyGUf9Tp+OIheDe7Yedfpl6E=;
	b=2dvOttRKlkbwKZSDRLzMk+b0S/KecLz/TNEg6Xr7oPLGGS3aXGcSZYeiN/hh5FGB771c
	 AeTfmVgt+XdHiON8t5xOK1JNvP8AsHJYUOv6l09oavASLPEt0+UQnr1nyX+3+d8IYzNt5
	 VN0f6qhffYjFn1AlvH2u/pnPHQ3GCtYd2bZpSPuVQfLCKm2YPs+3228hGL4tg85wLmMi9
	 o4yVjWjmK2YVRp1U10AXYZF9BZ4EXi+mmcT1aKXmO+OxgGm3EkeVSZMsnBLJpchNQbYeN
	 mSo/ZPaydKEzWhRvlVW+MEISiDkyXHyM7qv+4LOaxgJGYuPpKTYX20SZHm+uYVPU/cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hk0jvQrA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F065606A338
	for <sched-ext@lists.linux.dev>; Sat, 12 Dec 2026 02:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hk0jvQrA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290A71F00936;
	Sat, 12 Dec 2026 02:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797040808;
	bh=OKSNBm4R1/Fawv/dYV7jyGUf9Tp+OIheDe7Yedfpl6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hk0jvQrAp3s9Uymy9o98Gt8SuSubUrQ9d7S3VzY0YGQLptMNJE8B5aBpNReaiJbz+
	 /MoGTS06zt9XfQ2QALCJt+eUbRoc5oYbOTFbAYaOXB9HU1A06oxlXOg5ANaF19qCIP
	 ePbc48AVDCWZzKyQuFoFkskKKwVWQVZjZo+7HbcDRQDQDm2BcK5asJBzjGdy/DX8mo
	 flwugKoIzhxgxuLC2qNSmUQUvGTLZtLrwaH4d6DdvjAeWj52/3gZhnu0w91MGXWxZ8
	 7ewHxeisO1SNFSu5EoXovdC8gxvE6XyNfvdxzA/FytTTU1BIjoRhx3NSyVt6W6oYgk
	 ebjtLeOgJptuQ==
Message-ID: <sashiko-outbox-264879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/7] sched_ext: scx_qmap: Cache task_ctx in
 p->scx.bpf_priv
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261212014406.2730744-6-changwoo@igalia.com>
References: <20261212014406.2730744-1-changwoo@igalia.com>
 <20261212014406.2730744-6-changwoo@igalia.com>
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
Date: Sat, 12 Dec 2026 02:00:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched_ext: scx_qmap: unverified bpf_priv tag collision in
  lookup_task_ctx()
--

commit 94ef66204d7ac35a46889b04afe26a8bfc7d7030
Author: Changwoo Min <changwoo@igalia.com>

sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv

This patch caches each task's task_ctx arena pointer in p->scx.bpf_priv
tagged with the scheduler id so lookup_task_ctx() can avoid a task
storage lookup, and converts qmap_dump_task() to use lookup_task_ctx().

> diff --git a/tools/sched_ext/scx_qmap.bpf.c b/tools/sched_ext/scx_qmap.bp=
f.c
> index 3951f1f6e3c6a..0191e8e6a77c8 100644
> --- a/tools/sched_ext/scx_qmap.bpf.c
> +++ b/tools/sched_ext/scx_qmap.bpf.c

[ ... ]

> +#define TASK_CTX_TAG_BIT	(1U << 31)
> +
> +static u64 task_ctx_key;
> +
>  static task_ctx_t *lookup_task_ctx(struct task_struct *p)
>  {
>  	struct task_ctx_stor_val *v;
> +	u64 key =3D READ_ONCE(task_ctx_key);
> +	u64 priv =3D scx_bpf_task_priv(p);
> =20
>  	QMAP_TOUCH_ARENA();
> =20
> +	if (key && (u32)(priv >> 32) =3D=3D (u32)key)
> +		return (task_ctx_t *)((key & ~0xffffffffULL) | (u32)priv);
> +
>  	v =3D bpf_task_storage_get(&task_ctx_stor, p, 0, 0);

[Severity: Low]
Can lookup_task_ctx() return a forged arena pointer when p belongs to a
non-qmap child sub-scheduler?

p->scx.bpf_priv is an opaque u64 with no kernel-enforced tagging format,
and qmap_sub_attach() allows arbitrary child sub-schedulers to attach.
If one stores a value whose upper 32 bits match TASK_CTX_TAG_BIT | id,
qmap_core_sched_before() and qmap_dump_task() will match the tag.

lookup_task_ctx() then returns an unchecked pointer at an arbitrary arena
offset instead of NULL, causing callers to read unrelated arena memory or
trigger an unmapped arena read violation.

Comparing scx_task_sched_id(p) with scx_bpf_sched_id() when p's rq lock
is held (per scx_bpf_task_set_priv()), or validating that the pointer
lies within qa.task_ctxs, would avoid trusting a foreign bpf_priv value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212014406.2730=
744-1-changwoo@igalia.com?part=3D5
