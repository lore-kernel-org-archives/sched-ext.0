Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831863;
	b=5cCLcBXanjWBRxmIVNpKqdey8MvbOhaLKCIiBnoay6wzfPqAP3egq9DctexI8KgluajC
	 /Hf/TqJuq872vL0hACEJ1WbF8fYv+gwNw6Hs9JZntOJtsnOdDSyX6+hPzh3MC2Ao0hJIZ
	 bigaCA2g/2AzFB+6o/egjrYADYStQn3zcqRkwdv6kAJNA/PeUUAvhPQzmkKoEfLY4R3S8
	 Nq7tTskn+jk34oYaExsUH5Y7Ywj2ISdw0XL2O0ru8tK3S4Mh1Lz4AKW8ydLgbe7vw7xsr
	 2vqY5fsVMQGbUH0x3tIauuGWpffGrRJuqdxn37Sfx3JMKQOCKXlPjBM8THEdeTXyz6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831863;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z1vQzRMJGxGq4JTMfbTOpYO1xEKjTb/gKkHDduPkGf8=;
	b=fmCw9Z8G0hpuUeDlwdiCWLstYlyeioMO1V/KZwnPALSfxO72nlRG8iCZLa5nqqqaO67V
	 TSWGOcdiBIadgntBw+1RnmeOnlxGqwfB5jzSFrJ+4ZbR5u4ogse+R5f9tHGH13F4Oay/C
	 tnUHJRtplXr5ouhzNG+5eTrWwmnp2ILcI4WauAfI/57JYL1vLsp8kTVaDHDtNSODEImF2
	 nqfH/Ouij5jwWxEazumy755w1F3JilKkFP34zNKMDOR5McRFTPEWc6Pj5xjuHv2GAGgzW
	 9feXzbjKUPStAgaH5rKekTgHmVteZJrrnFTmSAE22ygy6EY3DksIlvE4pVa287TCI7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lw65W3a7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9C9606A31A
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 05:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lw65W3a7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98051F000D9;
	Mon, 21 Dec 2026 05:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831863;
	bh=Z1vQzRMJGxGq4JTMfbTOpYO1xEKjTb/gKkHDduPkGf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lw65W3a7rKnbfeI85ab5QNXLCfHc0aQzEZmdpPyKyKdXK9qmHXVwimOBXypzgDI7A
	 EbfoOlSTVB87/ooE3SbJZsGfuNEx/FOmM3cHtA7JofQUb0rHuKzJr+7ra89j8S3406
	 NAcLH00hyRWnC1cCMmT00MT4J+ZN1wkhHfNFgxSCtvKU2N7mlJPkyR5zgslENya1ww
	 Kr6tDOC+I/orh3xLTJPehnOC746k/KkWzqFJaXmO4m2ZxORjrxWYtms90dc765yI4b
	 PaQiVCTK/LmiI0jPgOxBH6Jf/HUVbYtyaZPbvY5YxMXifLCQA32ZPH9SkcRCaCgIgA
	 XGQtACYCRQemA==
Message-ID: <sashiko-outbox-280991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/7] sched_ext: scx_qmap: Cache task_ctx in
 p->scx.bpf_priv
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261221052824.545151-6-changwoo@igalia.com>
References: <20261221052824.545151-1-changwoo@igalia.com>
 <20261221052824.545151-6-changwoo@igalia.com>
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
Date: Mon, 21 Dec 2026 05:44:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched_ext: scx_qmap: lookup_task_ctx() skips owner and slab
  bounds checks
--

commit c6e46f1df7bf115fe7833e7ba3e957fbd4c41f48
Author: Changwoo Min <changwoo@igalia.com>

sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv

This commit caches each task's arena task_ctx pointer in p->scx.bpf_priv,
tagged with the scheduler id, so lookup_task_ctx() and qmap_dump_task() can
avoid a task storage lookup on the fast path.

> diff --git a/tools/sched_ext/scx_qmap.bpf.c b/tools/sched_ext/scx_qmap.bp=
f.c
> index 3951f1f6e3c6a..d14ff226ade76 100644
> --- a/tools/sched_ext/scx_qmap.bpf.c
> +++ b/tools/sched_ext/scx_qmap.bpf.c

[ ... ]

> @@ -256,12 +257,51 @@ static s32 pick_direct_dispatch_cid(struct task_str=
uct *p, s32 prev_cid,

[ ... ]

> + * The arena never crosses a 4G boundary, so all its pointers share the =
upper
> + * 32 bits. Ids are never reused, so a value another sched tagged the sa=
me
> + * way, even one that has since unloaded, never matches. A value set some
> + * other way can match by chance, and the lookup then returns a wrong sl=
ot in
> + * this sched's own arena. An arena pointer is a user space address, who=
se
> + * most significant bit is always zero. Bit 31 of the tag is the most
> + * significant bit of p->scx.bpf_priv, and setting it to 1 makes the cac=
hed
> + * value an invalid user space address, for foolproofing.

[ ... ]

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

[Severity: Low]
Can lookup_task_ctx() return an out-of-slab or unmapped arena pointer when a
non-qmap sub-scheduler's p->scx.bpf_priv collides with task_ctx_key?

p->scx.bpf_priv is an opaque u64, and qmap_sub_attach() accepts non-qmap ch=
ild
sub-schedulers.  When qmap_core_sched_before() or qmap_dump_task() inspects=
 a
sub-scheduler's task without checking scx_task_sched_id(p), a foreign bpf_p=
riv
whose upper 32 bits match (u32)task_ctx_key passes the check.

Contrary to the comment above, an arbitrary lower 32 bits does not only sel=
ect
a wrong task_ctx slot: most of the 4 GiB arena window is unmapped, so the
returned pointer can hit unmapped arena pages (triggering
bpf_prog_report_arena_violation()) or unrelated qa globals.

Checking scx_task_sched_id(p) in locked cross-scheduler callers and validat=
ing
that the reconstructed pointer falls within qa.task_ctxs would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221052824.5451=
51-1-changwoo@igalia.com?part=3D5
