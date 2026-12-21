Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831805;
	b=XwSOWPeD3HUH6ddfy4j5QHVYnogAwI21cgdWP5pdm9rUJ7ws5j514/rF2sQ/v5iUR5QL
	 yih/aSbnFs5QstyvjRF9uNrgiy2s8VoCzc1PqPHvTjf7/TRJq5/6cY28fvuuBKFT6H4pV
	 2yyW+l/thBLH5dX5sOPHJMZXemulIQyfvAMVSHtkMFZ8TNNUiSMF0o4vwXcgh0mqSpEC0
	 GNyP5c2fsA4rVgTcoZ3crwcf4Zx6boSm5jIZVZeMJNOg9dT6GaWy7D1q+6eR/rCqt3D3+
	 mqeeBpi1KlogXozoibnv7BxIFQEgy0vDNJbA3aKg/Xk8TTsnHWdwt3iYzFiDv8EsMGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IaftF+ok11ud5s5ZqYh/jK34smqUhQbYNtZ5yFHT3qA=;
	b=hWb9xr86uUDkAtFk4yz2/4dC6o9nr2VaqZFptmHuOfir6Eezl4yoFA/OdwA5FGa1/rj+
	 R8dOsMFILMHDGF4+x61Ar1M2PXcAKYA7bGVhEFqumt1sGOUitUFVh7Fjn91VYEglu4jfx
	 keZtBAbQ/9GnzSMOwzkvKyhcoE1GQonvS2fUKgCMHyKjvMxqVGsQxmOvn4T3/45TLwLVw
	 xIRO7srtJhxcTMqvANGYGdPpB8ltBV8EKEjMnp7s7+YYkEIkPjbCBdyXAFA4L8L7+1sRk
	 dl3XM9/UAeUTNG2WNTIOs8BrBwdKJTh/EJRvVD+X+dckYS3xlxRBKromsThrcooMCHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MyYx/X/W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E801606A333
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 05:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyYx/X/W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4805B1F000D9;
	Mon, 21 Dec 2026 05:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831805;
	bh=IaftF+ok11ud5s5ZqYh/jK34smqUhQbYNtZ5yFHT3qA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MyYx/X/WCJvY3YzECItiZRSyoZg56AHJgb8SFxZUPx87F1bdbE74/OugxqT7LX2X+
	 riRHWRTwxLgGmTdrfRHMkxs5U6PTEJTA1DV9Bf4jm2XwcjtlbNlWIsK7hysN3Kybqa
	 PAO/XkSU9h21AeWPzo/xcowhuOzjfd00Y8jEV1Wpq3M0g8U1cB0No3oBHGF2IhUtrs
	 Ck6F7Y9iP6+JRMwkqoTbJg9TdEPhLRyYhl61gYA6RzC4lpxPEv3ViS5/v8X2l7iLXy
	 gPVgE5VrF5JU/iaU8qETl3A9lVmeLG9kuDWsudN2kTPiOvaZ6XmKoEFlvDdsa5IB4I
	 uk/b/jjKFLSOA==
Message-ID: <sashiko-outbox-280989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/7] sched_ext: Add scx_bpf_sched_id() and
 scx_task_sched_id()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261221052824.545151-2-changwoo@igalia.com>
References: <20261221052824.545151-1-changwoo@igalia.com>
 <20261221052824.545151-2-changwoo@igalia.com>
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
Date: Mon, 21 Dec 2026 05:43:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched_ext: unconditional RCU kfunc calls in
  scx_task_sched_id()
--

commit 199caeaea5685e7a01c7d353fccda2efe1c30c70
Author: Changwoo Min <changwoo@igalia.com>

sched_ext: Add scx_bpf_sched_id() and scx_task_sched_id()

This commit adds the scx_bpf_sched_id() kfunc and the scx_task_sched_id()
BPF helper, and maintains p->scx.sched unconditionally so schedulers can
identify their own instance and which scheduler owns a task.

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
Should scx_task_sched_id() avoid calling bpf_rcu_read_lock() and
bpf_rcu_read_unlock() unconditionally?

Because bpf_rcu_read_lock() and bpf_rcu_read_unlock() lack
KF_SPINLOCK_SAFE, the verifier rejects scx_task_sched_id() while a BPF
spinlock is held (via kfunc_spin_allowed()) and inside rbtree callbacks
(via check_kfunc_call()), even though in_rcu_cs() is already true.

Both kfuncs are also out-of-line (without KF_FASTCALL) and are never
elided by the verifier or JIT, so hot non-sleepable sched_ext callbacks
pay two out-of-line kfunc calls on every invocation despite already
running in an RCU read-side critical section.

Could scx_task_sched_id() omit the RCU lock/unlock and require sleepable
callers to hold bpf_rcu_read_lock() instead (or provide a separate
variant for sleepable programs)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221052824.5451=
51-1-changwoo@igalia.com?part=3D1
