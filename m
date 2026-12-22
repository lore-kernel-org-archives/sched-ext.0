Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922166;
	b=jxzA+dzeBRqHdJqpzdcmsqnsaDdqT6UoaH70H9PJ9/r4K4qM68TViIcC5a8cV+IHCVeP
	 2cg3AXqw0R2EfUzAvntZOQqIqHc+ggYfHTBuiKpFP5oifpjQ5ma0byvVlJ10ZYypzCoMo
	 vWZYvtKNTQaJlOJ3tJE+LZErWastA3nxg0fObZfe7K74YB5TkI7yepZ9HgJXEJo6qq5qo
	 VWwn+WwhoQUx5kgo9ODhrVAZVsfb7J5fxLSzbuwsQfdwLmRWPbsdMpYoxYHNE1DyBOkOY
	 76A7SGNZB6emnY3C+3k9rYeMm5hu2/sHe5oI9ftBUs+Et4q2ne0U5bTqevl/tzpEwzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=42u1Fi5dp/lOAch2UJhB5zfM4gRw/tJ+v12JzqWmEZc=;
	b=HznP6qdUC6bcY03dviZplIKKL0nOICHwEK4ilTeHFN0sSP3h4Ra5gKV3IMFwaAg9OxNM
	 majltzRrBp/Imh0YnrZB6BZHbKRHRSrAx64vcgW8MJY8/EgQ/WgCOYMKltOwfJRmQxG/g
	 TSVekFXzKgiOQDHsHgQcPXKCt/KNOlGkpjXIyiD5flmujwTzwpKtTh4cdFJqgUEvXrGyw
	 QJ4RlqRAlXdqa2mb3jFjWzBsw1Q5V24gnrF0VTEguumoHtyPhCJ0qZtrQJS96E2h/Cjh7
	 C8Zqj9nG7GdPhNH5LYSfHub+ZqQ5ifU8MxWy+aD9rAbw1XyuDkgAU39IBu98vcLHzYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKmY8CSZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93D1606A333
	for <sched-ext@lists.linux.dev>; Tue, 22 Dec 2026 06:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKmY8CSZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EC341F000DB;
	Tue, 22 Dec 2026 06:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922166;
	bh=42u1Fi5dp/lOAch2UJhB5zfM4gRw/tJ+v12JzqWmEZc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jKmY8CSZSWY30ZUUSTup+Z+L1vHhXrdZj2FoK2LD5IsJHFeE9LFiSf503nZRdBfZf
	 7ItO4Av7/mFwPXp6DLWxt55nHXmYOxLg2JsY2T0yoC5wasVaOIoYndVclk1SIytnjZ
	 aHx6tlMXpkxgT/k6heEThCDimlCts94sIPlvPMUDvXfNOYDhuzJ3r6a3psO+AsA5Mm
	 7Rxqmad54ZeEg13yQvBe2IRarZBXGuX3sJmRXhxsDc3WQcMCALjaPJbDlZ7zaTLVtf
	 CWgvAj+Lthm9X2RqW6U5n68jkPHJNadYKekZ/uXovP3Wyizuu3ZYCoJDFUuQdE+cCV
	 yNmEcJzaC1eUQ==
Message-ID: <sashiko-outbox-283891@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] sched_ext: Sync cgroup weight when disabling cpu.idle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keisuke Nishimura" <keisuke.nishimura@inria.fr>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261222063641.340607-1-keisuke.nishimura@inria.fr>
References: <20261222063641.340607-1-keisuke.nishimura@inria.fr>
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
Date: Tue, 22 Dec 2026 06:49:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched_ext: cpu_idle_write_s64() omits weight sync when
  enabling cpu.idle
- [Medium] sched_ext: cpu_idle_write_s64() weight sync is no-op without
  FAIR_GROUP_SCHED
--

commit b50e9b3fb8287613f990ccdf2cf28d7913735c64
Author: Keisuke Nishimura <keisuke.nishimura@inria.fr>

sched_ext: Sync cgroup weight when disabling cpu.idle

This commit calls scx_group_set_weight() in cpu_idle_write_s64() when
disabling cpu.idle so tg->scx.weight matches tg->shares.

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 4d6353082339c..5d6664d526ff7 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -10328,14 +10328,22 @@ static s64 cpu_idle_read_s64(struct cgroup_subs=
ys_state *css,
>  static int cpu_idle_write_s64(struct cgroup_subsys_state *css,
>  				struct cftype *cft, s64 idle)
>  {
> +	struct task_group *tg =3D css_tg(css);
>  	int ret;
> =20
>  	guard(mutex)(&cpu_weight_mutex);
> =20
> -	ret =3D sched_group_set_idle(css_tg(css), idle);
> -	if (!ret)
> -		scx_group_set_idle(css_tg(css), idle);
> -	return ret;
> +	ret =3D sched_group_set_idle(tg, idle);
> +	if (ret)
> +		return ret;
> +
> +	scx_group_set_idle(tg, idle);
> +
> +	/* Leaving idle resets the fair group weight to the default. */
> +	if (!idle)
> +		scx_group_set_weight(tg, sched_weight_to_cgroup(tg_weight(tg)));

[Severity: Medium]
Should scx_group_set_weight() also be called when enabling cpu.idle?

sched_group_set_idle() updates tg->shares on both transitions: entering
idle sets it to scale_load(WEIGHT_IDLEPRIO) (weight 1), and leaving idle
resets it to NICE_0_LOAD (weight 100).  Gating the sync on !idle leaves
tg->scx.weight at its stale pre-idle value while the cgroup is idle.

BPF schedulers that implement ops.cgroup_set_weight() without
ops.cgroup_set_idle() (such as scx_flatcg) will keep scheduling the idle
cgroup at its pre-idle weight instead of 1.  Calling scx_group_set_weight()
unconditionally keeps both transitions in sync.

[Severity: Medium]
Does this weight reset work when CONFIG_EXT_GROUP_SCHED=3Dy and
CONFIG_FAIR_GROUP_SCHED=3Dn?

Under !CONFIG_FAIR_GROUP_SCHED, sched_group_set_idle() is a no-op stub and
tg_weight(tg) returns sched_weight_from_cgroup(tg->scx.weight).

Passing sched_weight_to_cgroup(tg_weight(tg)) to scx_group_set_weight()
then round-trips back to the unchanged tg->scx.weight, so disabling
cpu.idle leaves tg->scx.weight and cpu.weight at their pre-idle value
instead of resetting them to CGROUP_WEIGHT_DFL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222063641.3406=
07-1-keisuke.nishimura@inria.fr?part=3D1
