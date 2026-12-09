Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832114;
	b=W+esSOU2wuIqcxFGOu7vn3xHbFa+hmvQJq6sEIss5a7/7t9tvMA9380NgXLjab94euPc
	 jHm/+tTduqznALRGlRrbe+nM/wqVTh5oPEUJeaQodSYdCv3wCup7TSY7FXZMlB1jDw3uk
	 I9TtwWwz8adTkp736wOGL7pSUBebElDULGW2sU+tssfQBvYZv9TysP/offoYXje86jG3V
	 e70lfpfnJwya6FeZ5bDto8EJKsFXFMSX4g1hGSXP5fMrVcPzRqvXlBA0M03tp8/vdrW5E
	 t+YdoIOf+7lp4Q4/pGyGIO87aCui25GCxEAcD54lyvKCu276bFjZh/njCeCTQg1MLEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fTJ/jnZ8gOo1UoiTywiW5JzdJSXQajzIZFS8ZriBkQ4=;
	b=27QjwMbaOBTrVmp2vrwZX1dJ8mPa9eMi7Y9RL+8GIVdP1vwhbhQ5H+rEhg6GuCJIECxV
	 K2V0W8nVXLxMqHQJNxK6/rV7uVTUJhJOr5PyQ9o7WlWV/tzjNJrt0rFr+n/uhhNeerlSI
	 60M9VgXmeZzc1XuvsMrCIOqXwWEyAq0we+RM0QYSklKLe7rPKFFhSxfUiipFCDHqOln4K
	 DPBy2lz2KuaI9mv+eZ3bfmt7y4FMGtf7QrsAfbNWuFQq5X16MCL5ZcGzOWsx0kBF8H5n9
	 PahMjjPWPNMec/HHV8D5wh5jptIuxAmX4vOjbUCGfXaiZVrnkbTPhPsc2Q1bUcSC+Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O42OgYZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAA5606A31D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 16:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O42OgYZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66AB41F0092B;
	Wed,  9 Dec 2026 16:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832114;
	bh=fTJ/jnZ8gOo1UoiTywiW5JzdJSXQajzIZFS8ZriBkQ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O42OgYZ8tox3pzyd765MvckwEVsnrGsxE3zwIH+YC4fNWSaSObQxHnnscONSDZfVD
	 XMtHyqjR6hpO2xP2JirlodFUU1rA+iGWnxzWDsZfibOtE1sfGqx6Mf73MUNmixYnYT
	 GqFvUA5CkQ1/SS+nuIQ2N6zsdyeaz/CE7muJO4YrVpL0KOiC5W1pl2sXy3lieCKrxZ
	 M1aUv7lbQdzZXI3S7P6SxNlQuKwx9gJg33Yb9MLqfXPr+y9xZbTXilXyLoNgbe9mlI
	 FnAM3imITjL05RLzOqYOpQtVEtV7Yz1EX1fyIQ7ksuJlQA+oYm6nTNefHuNtDpAStx
	 /0NnebFQCuR3g==
Message-ID: <sashiko-outbox-259123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/7] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261209154450.1281432-5-changwoo@igalia.com>
References: <20261209154450.1281432-1-changwoo@igalia.com>
 <20261209154450.1281432-5-changwoo@igalia.com>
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
Date: Wed, 09 Dec 2026 16:01:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] sched_ext: scx_bpf_task_set_priv() staging check matches nested
  ops
--

commit fb3b3968f391ee02ceedb345be5623bfb5afa638
Author: Changwoo Min <changwoo@igalia.com>

sched_ext: Add p->scx.bpf_priv for O(1) task context lookup

This commit adds p->scx.bpf_priv and the scx_bpf_task_set_priv() kfunc so
BPF schedulers can store an opaque per-task value for O(1) lookup, staging
values set during ops.init_task() in p->scx.bpf_priv_oob until
p->scx.sched switches.  It also unifies task pinning for
scx_bpf_task_set_priv() and select_cpu_from_kfunc() in scx_kf_pin_task().

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index dacdbe1900c8d..718957226d66c 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c

[ ... ]

> @@ -10911,6 +10915,80 @@ __bpf_kfunc bool scx_bpf_task_set_lazy_resched(s=
truct task_struct *p, bool lazy,
>  	return true;
>  }
> =20
> +/* BPF schedulers and BPF arena need a 64-bit kernel */
> +#ifdef CONFIG_64BIT

[ ... ]

> +__bpf_kfunc bool scx_bpf_task_set_priv(struct task_struct *p, u64 priv,
> +				       const struct bpf_prog_aux *aux)
> +{
> +	struct scx_sched *sch;
> +	unsigned long irq_flags;
> +	bool pi_locked, ret =3D false;
> +
> +	guard(rcu)();
> +	sch =3D scx_prog_sched(aux);
> +	if (unlikely(!sch || !scx_kf_allowed_ctx(sch)))
> +		return false;
> +
> +	/*
> +	 * From @sch's ops.init_task() for @p, installed when @p switches to @s=
ch.
> +	 * An interrupt on this CPU sees the same current, so take only task
> +	 * context, where nothing else can call this while the op runs.
> +	 */
> +	if (current->scx.kf_init_task =3D=3D p && in_task()) {
> +		p->scx.bpf_priv_oob =3D priv;
> +		return true;
> +	}

[Severity: High]
Can a nested scheduler callback running while ops.init_task() sleeps or is
preempted clobber p->scx.bpf_priv_oob?

bpf_scx_check_member() allows ops.init_task() to sleep, and __scx_init_task=
()
leaves preemption enabled while current->scx.kf_init_task is set.  Inside
__schedule(), in_task() remains true and current is unchanged until
context_switch() finishes, so a nested callback on the outgoing scheduler
hits the staging check during self-migration:

scx_cgroup_task_migrating(to, p)        /* current =3D=3D p, on sch_old */
  __scx_init_task(to, p, ...)
    current->scx.kf_init_task =3D p
    to->ops.init_task(p, ...)
      <sleep or preemption>
        __schedule()                    /* in_task() is still true */
          sch_old->ops.stopping(p, ...)
            scx_bpf_task_set_priv(p, old_priv)
              p->scx.bpf_priv_oob =3D old_priv  <-- clobbers staged value

Because this branch runs before scx_kf_pin_task() and without checking the
initializing scheduler, sch_old's update to p->scx.bpf_priv is silently
dropped while returning true, and old_priv is staged instead.  When p
switches to the new scheduler, scx_set_task_sched() installs old_priv into
p->scx.bpf_priv, breaking cross-scheduler isolation and letting the incoming
scheduler dereference a foreign arena pointer.

Recording the initializing scheduler alongside kf_init_task and requiring
!scx_locked_rq() && !current->scx.kf_tasks[0] &&
current->scx.kf_init_sched =3D=3D sch before staging into p->scx.bpf_priv_o=
ob
would prevent nested ops from matching this path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209154450.1281=
432-1-changwoo@igalia.com?part=3D4
