Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832221;
	b=fB2XGRpvsHyywKig0ZXSAj0EPa0QqZ9OYx2GuyTnkT2kXQAj+0MOzTZjq8zirO6mjMsY
	 aNW0SeWTmmonCT/Qslzygf3aOwXr/GfaVoGylxakqvRhwFJ1azLgkdiIcWbm1ItkKqYHl
	 J2p/etjIV6AC6CanqO7nqdaqaXGjJwWaZ4278/TzY38xtv0Y9J6WRv16TZlH36h1d5N64
	 sAIcDjMva4iMgGI2SNeixJ+rsrEr3Elb+aHjkJlsQHZvEg0X7BXvoLjw/GYXEmO2InVOU
	 sMsuW2kITZITxlhYoYjpeyg5baj+1xYpcY/LdpGXOaCLy1eaGTmB6QAKF7a1oP3t82w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832221;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XovHgZiiQ0HIZcG2Hms+Drh+lSoRy3Z8O2WH7HDBqz8=;
	b=uUalbFQjjagHV4dkqqNt96IGSc3ednVOAv7UoQJUWO9C8QOkGdb481wlizQb8wkCbfZy
	 79FIh2cDbYCCdGpqUONmaND4SKTzxqoBLrV2+weOGpOmokO01T1AXo6MOhVb2YIy9wj9B
	 L9u0dJQhcV5SOVfSuTwYCLsTf3ZcJEgOfsYonATl0BrwsNGLvCl75j6Waf1Lj3CJJadk+
	 ToC/LQ3MKzhDVufgMfNyIJdVzp3wSkSXEsyyZcDc4+IooefuQuls69Ce2ttnWcimbMHVM
	 pSj4+J5oKSAJ4kLHkzFpw8yy9ggipGRJUk4DhpgL7bdV662GC54I2ML5UC7gXTdBbLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eskq4JaP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31352606A6AB
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 16:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eskq4JaP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD4581F0092B;
	Wed,  9 Dec 2026 16:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832220;
	bh=XovHgZiiQ0HIZcG2Hms+Drh+lSoRy3Z8O2WH7HDBqz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eskq4JaPQcI3kNu+s5+sr/Ujp2npw/iMb6Z2H4gzlCFiJkzSa0U+8xOL+pAfgwdJS
	 wEvhpYcXSDD872fxOad+cWoFyJY7wBg1q2WcH+wTx7wjtdmLo364R0CeWyLffDMDBs
	 SI4PXdzFaiVvh0ND9YGbCJpK8u/8Xs8paFOGelRX/HtBHBuPyAqsFPgPv0qmAZ/diE
	 CccmITRsZyf8J7Y3J0hEG9Zd0s7W84E0HVrDDNh2NtmYoH+xW+lr/+pBsbLdTea4jX
	 sCB1lM4UJD2keF8LV4doWx1Oarhjjxl2dslm/SWWsMnPg21lw2JGdwDC55al6BawsG
	 hQRsStswY2ZRQ==
Message-ID: <sashiko-outbox-259127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/7] sched_ext: scx_qmap: Cache task_ctx in
 p->scx.bpf_priv
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261209154450.1281432-6-changwoo@igalia.com>
References: <20261209154450.1281432-1-changwoo@igalia.com>
 <20261209154450.1281432-6-changwoo@igalia.com>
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
Date: Wed, 09 Dec 2026 16:03:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched_ext: scx_qmap: unverified bpf_priv tag collision in
  lookup_task_ctx()
--

commit 2fbcb33229f68243e51ff8dcc40fa626089c92db
Author: Changwoo Min <changwoo@igalia.com>

sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv

This commit caches each task's task_ctx arena pointer in p->scx.bpf_priv,
tagged with scx_bpf_sched_id() in the upper 32 bits, so lookup_task_ctx()
can avoid a task storage lookup on the fast path.

> diff --git a/tools/sched_ext/scx_qmap.bpf.c b/tools/sched_ext/scx_qmap.bp=
f.c
> index 3951f1f6e3c6a..0191e8e6a77c8 100644
> --- a/tools/sched_ext/scx_qmap.bpf.c
> +++ b/tools/sched_ext/scx_qmap.bpf.c

[ ... ]

> @@ -256,12 +257,50 @@ static s32 pick_direct_dispatch_cid(struct task_str=
uct *p, s32 prev_cid,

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
Can a non-qmap sub-scheduler's p->scx.bpf_priv value collide with
task_ctx_key and make lookup_task_ctx() return a bogus arena pointer?

p->scx.bpf_priv is an opaque u64 with no kernel-enforced tag layout, and
qmap_sub_attach() accepts non-qmap child sub-schedulers.  If one stores a
value whose upper 32 bits match (1U << 31) | scx_bpf_sched_id(),
qmap_dump_task() or qmap_core_sched_before() gets an arbitrary arena offset.

Dereferencing taskc then reads unrelated arena memory (dumping bogus state
or skewing core-sched ordering) or hits an unmapped arena page and logs an
arena read violation.

Since callbacks that see foreign tasks hold the task's rq lock, checking
scx_task_sched_id(p) =3D=3D scx_bpf_sched_id() as documented by
scx_bpf_task_set_priv() before trusting p->scx.bpf_priv would avoid the
collision.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209154450.1281=
432-1-changwoo@igalia.com?part=3D5
