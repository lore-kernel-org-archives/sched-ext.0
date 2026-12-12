Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040905;
	b=mikEwN6pyaSTF6vwTQbf4HxqY4kRrqJcE+y/4wwiw3lcVIyHehhI7tQTEenOSTzNHRPu
	 q5yqL7ZwhPrWM68A3NZQgCGgCZuNUTlU6d/VloEJZ/6TpzjnBheewnGXt1DUJS2TnN4SC
	 4AUatDH1YP0PG5bQX0BnyjUedbj5dL/7UN4w6TJan1BgSgUao9YKohjr6gVlRGQfmvXVh
	 o/T4m3Mb5OcLdiK51xlsaKo4fV61qsaQan+9cIi6WlF7/OLqWHR/FjQ0ETu4uUBOtVK4w
	 3y6G3c3xMlGFzdGXKpabmwrEC7kQjQUOqHMApRc5I9QtFCvdGFA8PVnWfD4AmCdgAug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1s58BJeHZc6BsXT6j++mjBWtQG86f4DqBgk5aP5QQS8=;
	b=SnhE/Eyd2xqtFh50JkmbtaS+wLN6460QEshWlIzThCeiyCAuQTEdRxV5LHFWqiOm/CE9
	 zbjlNzsgYDWUp/zgstPXZF07X1kUuoBuvP5WFoKiLvIZ77pLTqrOe33LbVgW70y+Sbtcp
	 +HknEjJFjifK6OqSNf4vYfomSuecnACOOFZGiTRfUCaLrwBzzEbO6Qws5rVLFYH7ItyaB
	 72zqEEN0A/baa7/uqLhWbvyyILfHnZe0hlWdIE2vksyTOZPXG0THWHn1xviuhcSTh/s5x
	 RkpqPG2vRL0p+p8d9GlMIgXOsyQBon2kskXbPYovKQejDwMff0n6vjtT1pN4Udsnikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXpjTrt8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02394606A31A
	for <sched-ext@lists.linux.dev>; Sat, 12 Dec 2026 02:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXpjTrt8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFC431F00936;
	Sat, 12 Dec 2026 02:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797040904;
	bh=1s58BJeHZc6BsXT6j++mjBWtQG86f4DqBgk5aP5QQS8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iXpjTrt8wPLlrgSCzUeLl6W9S4zLL/lKmuq+4loFJ31Kn8ExJpa7qQr6L79TvvLa5
	 /QoFePWnEaXClCYGn3gmMdE2rXZDXY5JJ4LIy9B1WlTS9JUtDz5WbjeIcHp5r5rjWn
	 lv/3he/P66zHH4UWvXI8cdRzkYZ6/Lh3WRQ+llYXC1/wGuC4L1WFOSXTfMAD9nBBFq
	 Lp3TR/cgXUEwnOi7qHPFSaIpG7uSOhRRkWBFnybMjlIq/my6IR9t5BB8av0aXLYQFK
	 OAFARno60tw8GUF09vqlMSbcckm1KJtAg1msSLLxgRTNaKS+06PfDZRz1VZsuOcCfP
	 YSSkgjafjq0jg==
Message-ID: <sashiko-outbox-264880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/7] sched_ext: Add scx_bpf_sched_id() and
 scx_task_sched_id()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261212014406.2730744-2-changwoo@igalia.com>
References: <20261212014406.2730744-1-changwoo@igalia.com>
 <20261212014406.2730744-2-changwoo@igalia.com>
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
Date: Sat, 12 Dec 2026 02:01:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched_ext: unconditional RCU kfunc calls in
  scx_task_sched_id()
--

commit d2bde555108d21cd24e8de1d53fa1185b8ae3706
Author: Changwoo Min <changwoo@igalia.com>

sched_ext: Add scx_bpf_sched_id() and scx_task_sched_id()

This commit adds the scx_bpf_sched_id() kfunc and the scx_task_sched_id()
CO-RE helper to let BPF schedulers identify the calling scheduler instance
and the scheduler owning a task, and maintains p->scx.sched unconditionally.

> diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/i=
nclude/scx/compat.bpf.h
> index 3520a749f8ce6..0ed9727abc27b 100644
> --- a/tools/sched_ext/include/scx/compat.bpf.h
> +++ b/tools/sched_ext/include/scx/compat.bpf.h
> @@ -487,6 +487,50 @@ static inline void scx_bpf_task_set_lazy_resched(str=
uct task_struct *p, bool laz

[ ... ]

> +static __always_inline u64 scx_task_sched_id(const struct task_struct *p)
> +{
> +	struct sched_ext_entity___task_id *scx =3D (void *)&p->scx;
> +	struct scx_sched___task_id *sch;
> +	u64 id;
> +
> +	if (!bpf_ksym_exists(scx_bpf_sched_id___new))
> +		return 0;
> +
> +	/* Sleepable programs aren't in an RCU read section */
> +	bpf_rcu_read_lock();
> +	sch =3D READ_ONCE(scx->sched);
> +	id =3D sch ? sch->id : 0;
> +	bpf_rcu_read_unlock();
> +	return id;
> +}

[Severity: Medium]
Should scx_task_sched_id() unconditionally call bpf_rcu_read_lock() and
bpf_rcu_read_unlock()?

Both are out-of-line kfuncs without KF_FASTCALL and are not elided by the
verifier or JIT even when in_rcu_cs() is already true.  On hot non-sleepable
sched_ext callbacks this turns the CO-RE load into two full kfunc calls,
making it slower than a single kfunc.

Both kfuncs also lack KF_SPINLOCK_SAFE and are rejected inside rbtree
callbacks by check_kfunc_call(), so calling scx_task_sched_id() under a BPF
spinlock or in an rbtree callback fails verification even though those
contexts are already in an RCU read-side critical section.

Splitting out an RCU-context helper without the extra RCU kfuncs alongside a
sleepable variant (or a single kfunc for sleepable callers) would avoid both
the hot-path overhead and the verifier rejection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212014406.2730=
744-1-changwoo@igalia.com?part=3D1
