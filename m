Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032076;
	b=eyVZNs+Z1Q69ftiKnIXCZrTz912KWumG4c/WZkKYb3M+fOIHdqysEaArWi3H0h5g0xji
	 sR88R5c6yeLnNXI+kcyif1Q2j0CZdX/B9HONjTgnmjToE41OJBuX7TaOttAVzDQl0YY9r
	 6PhO9yNl7Dqm8fQOhShSI4EOqSF7Q/rg1yad2IcK9mzYc03vHmysXeaX4ETpRriPrbSz9
	 h/aidylCkIWDr6ey+YpfSUxef1zmuuv1XnUT3AETdKttYSX6DrTg0uDmNvlpMKDiLKdG0
	 qtX2KHdMghUBK/H4EEC7L2S1xgwp5FAWYM6tGUcKhv3zyzYtEVRkGfS97oJtlfoVuCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rVPqbcl39z8Cne7Ulr89123QSlyXjWm1o1P3CJt4Ldo=;
	b=VnwI8y5MU6UiVH1qQdy7lM9zWVPoOzus4BusDWiW6LP+zVEcYqv6AWKXlYWZ60887fWE
	 i1iwI+ru3Ue7HMacQS0wtTZCpZhoKNypI+EwvqLThCG3lDdS3gSt6WQkISwZGunBbti79
	 3gU1lGHRDMhar0iJmryndlYBNuf1nvFbrr1R1mJGKTZ3Tia7qzmbu9552RWIeILYWQF+3
	 23cFcDbF3JLdp4DN22CosCbZDgwbpUsWks2Uq03q+uaiaQ5zPVgYjBA4OkMzPlzwD1F86
	 lxbYQUBp6Ld31MsH0YFVsv4ZXv8r0EYBJTGzbOjSPm7Ii/lCOxpjeMDYb7KYTQq1bMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=go7DVHxP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFE3606A31A
	for <sched-ext@lists.linux.dev>; Wed, 23 Dec 2026 13:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=go7DVHxP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439171F000D9;
	Wed, 23 Dec 2026 13:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798032076;
	bh=rVPqbcl39z8Cne7Ulr89123QSlyXjWm1o1P3CJt4Ldo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=go7DVHxP1navhKDW5j5HEC4TfPZhsd9eBqkwWgwEp/ryfxxUko+kGa7bWs9svPoW7
	 exZYNunJra64GGGHFEowkR8yk1wnZ2iXvGwqXro/BYJzsaCcLbIhbZAy9a2bsQFuiA
	 uDwgAUr2fdsyHyf+tarlfrl4DzgwzxHtG627k19b6IpIbeqAVVI5V8UjMQhH1R1nwi
	 o5nu5mv4iZ9EbYBLmD0FIsITO/A0H74VkcXLIGhVj3+/bIHgi0C5mcyIxAseEicOJi
	 aFgXFKWF1mkq3DSGPdGBgIE70VDydGG2UDT/NjrPgYeGfcMn/+5kay0wYgLtsbu1xd
	 6qpYcPRIKHkwQ==
Message-ID: <sashiko-outbox-286219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] sched_ext: scx_qmap: Cache task_ctx in
 p->scx.bpf_priv
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261223130259.311038-1-changwoo@igalia.com>
References: <e82a9c7e76c6b9a004b4fe8d0773c7e1@kernel.org>
 <20261223130259.311038-1-changwoo@igalia.com>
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
Date: Wed, 23 Dec 2026 13:21:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched_ext: scx_qmap: unverified bpf_priv write on prev in
  qmap_dispatch()
- [Low] sched_ext: scx_qmap: hot-path kfunc/RCU overhead in
  qmap_core_sched_before()
--

commit ddab05bc5862f90bdd74d51bed7042974af86ef5
Author: Changwoo Min <changwoo@igalia.com>

sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv

This commit caches each task's arena task_ctx pointer in p->scx.bpf_priv
during qmap_init_task() so lookup_task_ctx() can avoid a task storage
lookup.  It also adds lookup_own_task_ctx() to check scheduler ownership
via scx_task_sched_id() in callbacks that can see sub-scheduler tasks.

> diff --git a/tools/sched_ext/scx_qmap.bpf.c b/tools/sched_ext/scx_qmap.bp=
f.c
> index 3951f1f6e3c6a..80be6d694b082 100644
> --- a/tools/sched_ext/scx_qmap.bpf.c
> +++ b/tools/sched_ext/scx_qmap.bpf.c

[ ... ]

> @@ -256,18 +257,38 @@ static s32 pick_direct_dispatch_cid(struct task_str=
uct *p, s32 prev_cid,
>   */
>  #define QMAP_TOUCH_ARENA() do { asm volatile("" :: "r"(&arena)); } while=
 (0)
> =20
> +/*
> + * qmap_init_task() caches @p's task_ctx in p->scx.bpf_priv, so that
> + * lookup_task_ctx() takes a load instead of a task storage lookup. The =
kernel
> + * installs the value when @p switches to this sched and clears it before
> + * qmap_exit_task(). The field holds the value of the sched owning @p, a=
nd the
> + * ops called for @p run only while this sched owns it. Where qmap can s=
ee the
> + * tasks of its sub-scheds, use lookup_own_task_ctx().
> + */
>  static task_ctx_t *lookup_task_ctx(struct task_struct *p)
>  {
>  	struct task_ctx_stor_val *v;
> +	u64 priv =3D scx_bpf_task_priv(p);
> =20
>  	QMAP_TOUCH_ARENA();
> =20
> +	if (priv)
> +		return (task_ctx_t *)priv;
> +
>  	v =3D bpf_task_storage_get(&task_ctx_stor, p, 0, 0);
>  	if (!v || !v->taskc)
>  		return NULL;
>  	return v->taskc;
>  }
> =20
> +/* For a task that may belong to a sub-sched, with its rq locked */
> +static task_ctx_t *lookup_own_task_ctx(struct task_struct *p)
> +{
> +	if (scx_task_sched_id(p) !=3D scx_bpf_sched_id())
> +		return NULL;
> +	return lookup_task_ctx(p);
> +}

[Severity: Medium]
Can qmap_dispatch() write through a foreign scheduler's bpf_priv into qmap's
arena when it falls through to the prev: label?

scx_dispatch_sched() verifies prev's ownership only on entry to
ops.dispatch().  Before reaching prev:, qmap_dispatch() calls
scan_shared_dsq(false) and scx_bpf_dsq_move_to_local(), which can drop
the rq lock (e.g. via kf_switch_rq_lock() in scx_bpf_dsq_move()).

CPU0                                    CPU1
qmap_dispatch(cid, prev)
  scan_shared_dsq(false)
    scx_bpf_dsq_move(...)
      kf_switch_rq_lock()
        /* drops entry_rq lock */
                                        scx_rehome_task(to, prev)
                                          scx_disable_and_exit_task(...)
                                          scx_set_task_sched(prev, to)
                                            /* installs to's bpf_priv */
  prev:
    taskc =3D lookup_task_ctx(prev)
    taskc->core_sched_seq =3D ...  <-- corrupts qmap arena

Before this patch, qmap_exit_task() cleared task_ctx_stor so
lookup_task_ctx(prev) returned NULL.  Now it casts the new scheduler's
bpf_priv directly to (task_ctx_t *) and writes taskc->core_sched_seq into
qmap's arena, corrupting another slot or faulting on an unmapped page.

Because prev can also migrate to another CPU while the rq lock is dropped
(scx_dsp_prev_stale()), qmap_dispatch() may no longer hold prev's rq lock
at prev:, so even lookup_own_task_ctx(prev) is not safe there; querying
task_ctx_stor directly at prev: avoids trusting a foreign bpf_priv.

[ ... ]

> @@ -988,8 +1014,8 @@ static s64 task_qdist(struct task_struct *p, task_ct=
x_t *taskc)
>  bool BPF_STRUCT_OPS(qmap_core_sched_before,
>  		    struct task_struct *a, struct task_struct *b)
>  {
> -	task_ctx_t *taskc_a =3D lookup_task_ctx(a);
> -	task_ctx_t *taskc_b =3D lookup_task_ctx(b);
> +	task_ctx_t *taskc_a =3D lookup_own_task_ctx(a);
> +	task_ctx_t *taskc_b =3D lookup_own_task_ctx(b);
> =20
>  	/*
>  	 * A task delegated to a sub-scheduler has no task_ctx here. Order such

[Severity: Low]
Does calling lookup_own_task_ctx() here defeat the bpf_priv fast path in
qmap_core_sched_before()?

Under CONFIG_SCHED_CORE, qmap_core_sched_before() runs on every RB-tree
comparison in sched_core_enqueue() and across SMT siblings in
pick_next_task(), while holding the core rq lock.

Each lookup_own_task_ctx() calls scx_task_sched_id() (invoking
bpf_rcu_read_lock()/unlock() kfuncs even in rq-locked callbacks) and
scx_bpf_sched_id() (entering guard(rcu)() and scx_prog_sched(), which
misses bpf_sched_ext_ops before hitting bpf_sched_ext_ops_cid).

Across a and b, that turns two cache-hit bpf_task_storage_get() calls into
six kfunc calls, four RCU lock/unlock pairs, and four
bpf_prog_get_assoc_struct_ops() calls per comparison.

Caching scx_bpf_sched_id() once in qmap_init() and avoiding the RCU kfunc
calls in rq-locked callbacks would remove this overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223130259.3110=
38-1-changwoo@igalia.com?part=3D1
