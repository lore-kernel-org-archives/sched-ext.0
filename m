Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000124;
	b=AJA/2fHilp28J9Z9DiZ+UADVubQEyXiXJU5o3wlrfQ8kpGa95Qo83OKV9nKodbk2Exce
	 f1MJaxRl+UNJ0YgzSGSRiYTsOcRNCKUEEuAzHc4baY+tpw0XJtKJKZHAP7JsgvjfcgKFd
	 0Z6lfTLTGqQHAmzwDekhMOUI1zyURgKEs9iU+1wgA1ad6P/N2qfdxo93tKlHWdNavHq+P
	 OmpPmX5+/zch9ky6PELwBdS4tf6ut7JZ/IrHHrdHkEpOlXGzG6SQxe3jKc6n7a7XSujos
	 4Vi1XJOdA6OrZqGGEIwztKdKaW89SmzMMJI+QYsU0M0ResbwJNPvymycd4Dy3Fc65kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000124;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CF6GbBddixn8YMtGaB0A+yQQpP5qwn0hItoFdFpHthw=;
	b=WMyFv0PprYdYouVzoXla6Iw0DRu9ZAkzSk9Q4cfQ7x06/a3+PVRKmLx4OnjCzNayIvsU
	 YYwyFQbX0k2c1S3osiUKUl6iKPYFoAhwhKdnP/5iQyHf2WFH3A3l6WwTM06f5Zu+OTgLO
	 GTJjAgl2Ey7h8pSYNfPxb98CErYa4Nc6BFLPZodBsGv+1wjig213+PYhXNX28/mJ0Kmaz
	 2JPbykPuP123EYyNVlpGsaiNzIRh/TBv1grWRWlYesejhnHRn/mVaaMozsmk/nOnO89US
	 Z48MKzTkspH5RbkZTXca3uw3VlGSrYwm2NzZk9LfM6K8Z1gAQx66Z1Jgs0xLIdr4dUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMqpt3AO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BB4606A31A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMqpt3AO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF4EC1F01562;
	Fri, 11 Dec 2026 14:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000123;
	bh=CF6GbBddixn8YMtGaB0A+yQQpP5qwn0hItoFdFpHthw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RMqpt3AO1XRCVOueHjZ1ljAjHNzHXdv+7wV0gu72/Z7YmDf3uLHr+/dS4ApdLj1z5
	 fp/U9NQzxL/gzfIQRSFWOt2lgyd4MqC+SBscEmNlp/kRiKlmvix51TusuTOZwuSHcG
	 SAXaVsb8n4bKRgMc9BuxT5ZNFzBr33zHtt5123JbWQ20UJ1xT8s0yCKKGCW/rv5gzv
	 EwdGGU8DFdEPWIsxZZpVmNuGqYj38rUH4PiOdsqz6xHtUKZ59HiUBtgGQ2flSzBo5k
	 r7gvl2JmIsDh7t2gzhRgTG8EW3Fe0anhzfvcKVjYImDXHOXJ98SPNnlwuLfavdteS3
	 k2jI0v+oW2RrQ==
Message-ID: <sashiko-outbox-263720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when
 selecting CPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-8-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-8-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 14:42:03 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] sched/fair: select_idle_capacity() ranks busy SMT thread above
  idle sibling
- [Medium] sched/fair: select_idle_capacity() ranks busy CPUs ahead of
  idle misfit CPUs
- [Medium] sched/fair: min-slice CPU selection ignores policy,
  PREEMPT_SHORT, and RT/DL
- [Medium] sched/fair: select_idle_capacity() calls util_fits_cpu() on
  busy CPUs
- [Medium] sched/fair: missing cookie check for busy slice_cpu selection
--

commit 8c9da289894c3de392de553131fa5f82eab4321a
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/eevdf: Add min slice check when selecting CPU

This commit adds a min-slice comparison to select_idle_cpu() and
select_idle_capacity() so waking tasks can pick a busy CPU running
longer-slice tasks when no idle CPU is found.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 37c7e3492263a..4021ff44a1be8 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -8894,11 +8894,25 @@ static inline int sched_balance_find_dst_cpu(stru=
ct sched_domain *sd, struct tas
>  	return new_cpu;
>  }
> =20
> -static inline int __select_idle_cpu(int cpu, struct task_struct *p)
> +static inline bool choose_sched_slice_rq(struct rq *rq, struct task_stru=
ct *p)
>  {
> -	if (choose_idle_cpu(cpu, p) && sched_cpu_cookie_match(cpu_rq(cpu), p))
> +	if (p->se.slice < get_rq_min_slice(rq))
> +		return true;
> +
> +	return false;
> +}

[Severity: Medium]
Should choose_sched_slice_rq() also check normal_policy(p->policy),
sched_feat(PREEMPT_SHORT), and that rq has no RT or DL tasks runnable?

wakeup_preempt_fair() refuses to preempt a non-fair donor, when
PREEMPT_SHORT is disabled, or for SCHED_IDLE and SCHED_BATCH tasks.
__update_rq_min_slice() also only inspects rq->cfs, so rq->min_slice can
still reflect a queued fair task while an RT or DL task is running.

Without those checks, a waking task can be sent to a busy CPU where it
cannot preempt current.  select_idle_capacity() open-codes the same
unchecked slice comparison instead of reusing choose_sched_slice_rq().

[ ... ]

> @@ -8998,11 +9013,18 @@ static int select_idle_core(struct task_struct *p=
, int core, struct cpumask *cpu
>  		if (!available_idle_cpu(cpu)) {
>  			idle =3D false;
>  			if (*idle_cpu =3D=3D -1) {
> -				if (choose_sched_idle_rq(cpu_rq(cpu), p) &&
> -				    cpumask_test_cpu(cpu, cpus)) {
> +				if (!cpumask_test_cpu(cpu, cpus))
> +					continue;
> +
> +				if (choose_sched_idle_rq(cpu_rq(cpu), p)) {
>  					*idle_cpu =3D cpu;
>  					break;
>  				}
> +
> +				if (*slice_cpu =3D=3D -1 &&
> +				    choose_sched_slice_rq(cpu_rq(cpu), p))
> +					*slice_cpu =3D cpu;
> +
>  				continue;
>  			}
>  			break;

[Severity: Medium]
Is sched_cpu_cookie_match() missing here before recording slice_cpu?

__select_idle_cpu() guards slice_cpu with sched_cpu_cookie_match(), but
select_idle_core() omits it.  Under CONFIG_SCHED_CORE when has_idle_core
is stale, this can record a mismatched-cookie core and cause unnecessary
forced-idling instead of picking a cookie-matched candidate.

The same check is missing at abort_idle_cpu in select_idle_cpu() (when
retaining target) and in select_idle_capacity().  Checking
sched_cpu_cookie_match() inside choose_sched_slice_rq() and reusing it in
select_idle_capacity() would cover all three sites.

[ ... ]

> @@ -9143,24 +9175,26 @@ static int select_idle_cpu(struct task_struct *p,=
 struct sched_domain *sd, bool
>   */
>  enum asym_fits_state {
> -	ASYM_IDLE_UCLAMP_MISFIT =3D -4,
> +	ASYM_BUSY_FITS =3D -6,
> +	ASYM_IDLE_UCLAMP_MISFIT,
>  	ASYM_IDLE_COMPLETE_MISFIT,
>  	ASYM_IDLE_THREAD_FITS,
> +	ASYM_BUSY_THREAD_FITS,
>  	ASYM_IDLE_THREAD_UCLAMP_MISFIT,
>  	ASYM_IDLE_THREAD_MISFIT,
> =20
>  	/* util_fits_cpu() bias for idle core */
> -	ASYM_IDLE_CORE_BIAS =3D -3,
> +	ASYM_IDLE_CORE_BIAS =3D -4,
>  };

[Severity: Medium]
Should ASYM_BUSY_FITS and ASYM_BUSY_THREAD_FITS outrank idle misfit CPUs?

The commit message describes min-slice selection as a last level when no
idle CPU is found, matching select_idle_cpu().  Here, ASYM_BUSY_FITS (-6)
beats idle misfit cores (-5, -4) and ASYM_BUSY_THREAD_FITS (-2) beats idle
misfit threads (-1, 0).

On non-SMT asymmetric systems (where preferred_core is always true), a
busy fitting CPU is promoted to ASYM_BUSY_FITS and stacked with waking
tasks while idle smaller CPUs remain unused.  This also contradicts the
comment below stating that idle cores always take priority over busy ones.

[ ... ]

> @@ -9212,42 +9249,48 @@ select_idle_capacity(struct task_struct *p, struc=
t sched_domain *sd, int target)
>  		if (!has_idle_core && --nr <=3D 0)
>  			return best_cpu;
> =20
> -		if (!choose_idle_cpu(cpu, p))
> -			continue;
> -
>  		fits =3D util_fits_cpu(task_util, util_min, util_max, cpu);

[Severity: Medium]
Can util_fits_cpu() be kept after the idle and slice checks?

Hoisting util_fits_cpu() above choose_idle_cpu() runs it on every busy
CPU, even when task_slice < get_rq_min_slice() is false.  For boosted
uclamp tasks, get_actual_cpu_capacity() then pulls in remote tick-dirtied
rq->avg_hw and cpufreq_pressure cachelines on each busy CPU scanned.

[ ... ]

> +		} else if (fits > 0 && task_slice < get_rq_min_slice(cpu_rq(cpu))) {
> +			fits =3D ASYM_BUSY_THREAD_FITS;
> +		} else {
> +			continue;
> +		}
> =20
>  		/*
>  		 * If we are on a preferred core, translate the range of fits
> -		 * of [ASYM_IDLE_THREAD_UCLAMP_MISFIT, ASYM_IDLE_THREAD_MISFIT] to
> -		 * [ASYM_IDLE_UCLAMP_MISFIT, ASYM_IDLE_COMPLETE_MISFIT].
> +		 * of [ASYM_BUSY_THREAD_FITS, ASYM_IDLE_THREAD_MISFIT] to
> +		 * [ASYM_BUSY_FITS, ASYM_IDLE_COMPLETE_MISFIT].
>  		 * This ensures that an idle core is always given priority over
>  		 * (partially) busy core.
>  		 *
> @@ -9257,6 +9300,9 @@ select_idle_capacity(struct task_struct *p, struct =
sched_domain *sd, int target)
>  		if (preferred_core)
>  			fits +=3D ASYM_IDLE_CORE_BIAS;

[Severity: High]
Does applying ASYM_IDLE_CORE_BIAS to a busy CPU rank a busy SMT thread
ahead of its own idle sibling?

is_core_idle(cpu) skips cpu itself and only checks its SMT siblings,
assuming the caller already verified cpu is idle.  When has_idle_core is
true and an asymmetric SMT core has busy CPU0 (running a longer slice)
with idle sibling CPU1:

- For busy CPU0, is_core_idle(0) returns true, so preferred_core is true
  and fits becomes ASYM_BUSY_THREAD_FITS (-2) + ASYM_IDLE_CORE_BIAS (-4)
  =3D ASYM_BUSY_FITS (-6).
- For idle CPU1, is_core_idle(1) sees busy CPU0 and returns false, so
  CPU1 stays at ASYM_IDLE_THREAD_FITS (-3).

Because lower ranks win, select_idle_capacity() picks busy CPU0 over its
own idle sibling CPU1, stacking the waking task on the busy CPU while the
sibling stays idle.  Tracking a separate busy slice_cpu fallback (as in
select_idle_cpu()) instead of reusing asym_fits_state would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D7
