Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000004;
	b=wYxRr0wQTeaph2HxyUFacIKGeJK8Kd75UQU7S6tYdJtzFr69Xu8ekBPxdl8g0xqpx67Q
	 Si36wuYJyoC/cran9OtGB0zxwMJy6FISaYd4bJ3cvrME9BSglOJZspTBqbExNV8QcCc9P
	 CG+TjrBjLbnDAQt0cb9QeLpG6jdL0ACtuTlC6IsEv3/WqxBudE1hnc7VNgwBWuWBgCPzB
	 14xZUbnkqeLPyloEN0lXi23XW3T1OIcWR5eFJMS26186fCMpBNP3qhsNs5nRDp5cx10dc
	 djNpIScBziu5xRRGeJtAcijk3WuETzFY+mHIlGH/rSi6kXAqbZQiN53VqG95JJMflWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sm6lUlcl63DZudwZR8WrivShZH2aIt0VqlZFcf0mfWk=;
	b=EyIRvsFpdWuRHH3+U/6/3AywIn77RcorSClLEXIwHSq6Vlttz2c9DWYlrrRceOVcZpAW
	 wCbhrhFqf+MbwSRhDToKHh4iojhTKbwY3E4OW4axf90CNcXHUrjixyDguUBCOvbBZfKnE
	 CL6kiPfHfNVLjMq5ybb2M4zaQ5bokzQDNpXNDDXxGfwOrUshXjzTonmw5A6TtU4DpzR14
	 WT8dIGDbKmLAyxNZNSFMyw74b8KdCemj3+DISut4hn/+a7HJMK1HQCnYxDQYapWDIdl2a
	 +eYvkN3HpM+gDTCTaX8J9JZEYP/vqH3SkzwOAdcJeCZED0aP16iKAActR296QIR40eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzaxtN7j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F2D606A330
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzaxtN7j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DA051F01562;
	Fri, 11 Dec 2026 14:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000004;
	bh=sm6lUlcl63DZudwZR8WrivShZH2aIt0VqlZFcf0mfWk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SzaxtN7jjTV+4D29mnXZbBOxk5IzrIun6r8MxSv6Ga8EdvJjIbJLiqth3AZY4Z7OY
	 wbgPh3GharuTlNP2t5t9eYEgedLB4N0zp/5nJN5xjYOA1a9eSvm7euCaGGz56pdNHA
	 bkRm/GXxq9Y/0tzUwAyZbxJAAWeAV9BVXwDMyVC2MqLnwd9nSPLz6Gv5Jja8aaP4PQ
	 aNCD0hOyZ8yFn169fWFOjvc7mAuPfge6w1daO1x/lf6HtYoO1iot0trBgkHqPqSa8U
	 1/rv+rCyeTlwIxZyXeUjxjry7JoZY2it3wQkIA11YA9PQLvl4oxl7r3j1SPur87TtG
	 rrlD0FjoYLrkQ==
Message-ID: <sashiko-outbox-263710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/20 v4] sched/fair: Prepare select_task_rq_fair() to
 be called for new cases
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-9-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-9-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 14:40:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/fair: EAS base cost includes queued task uclamp on
  prev_cpu
--

commit dbfefeb8a0f42a2a533008745a21a14c7964a2fa
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/fair: Prepare select_task_rq_fair() to be called for new cases

This commit updates select_task_rq_fair() so callers outside of wakeup,
exec, and fork (such as push callbacks) can use EAS and the fast path, and
adds sync_task_load_avg() to skip syncing load averages for tasks that are
already queued.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 4021ff44a1be8..3d34a708a22ce 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c

[ ... ]

> @@ -10109,46 +10121,55 @@ static int find_energy_efficient_cpu(struct tas=
k_struct *p, int prev_cpu)

[ ... ]

>  static int
> -select_task_rq_fair(struct task_struct *p, int prev_cpu, int wake_flags)
> +select_task_rq_fair(struct task_struct *p, int prev_cpu, int select_flag=
s)
>  {
> -	int sync =3D (wake_flags & WF_SYNC) && !(current->flags & PF_EXITING);
> +	int sync =3D (select_flags & WF_SYNC) && !(current->flags & PF_EXITING);
> +	int want_sibling =3D !(select_flags & (WF_EXEC | WF_FORK));

[ ... ]

> +	/*
> +	 * We don't want EAS to be called for exec or fork but it should be
> +	 * called for any other case such as wake up or push callback.
> +	 */
> +	if (!is_rd_overutilized(rcu_dereference_root_domain(this_rq()->rd)) && =
want_sibling) {
> +		new_cpu =3D find_energy_efficient_cpu(p, prev_cpu);
> +		if (new_cpu >=3D 0)
> +			return new_cpu;
> +	}

[Severity: Medium]
When select_task_rq_fair() calls find_energy_efficient_cpu() for an
already-queued task, does the baseline energy estimate for prev_cpu's
performance domain still include that task's uclamp constraints?

Previously, find_energy_efficient_cpu() was only called under WF_TTWU, when
p is dequeued and its UCLAMP_MIN and UCLAMP_MAX contributions have been
removed from cpu_rq(prev_cpu).  For a queued task pushed from a callback,
p remains active in cpu_rq(prev_cpu)->uclamp.

When compute_energy(&eenv, pd, cpus, p, -1) -> eenv_pd_max_util() computes
the domain's base energy without p, cpu_util() discounts p's utilization,
but effective_cpu_util() reads the live uclamp_rq_get() values directly
from cpu_rq(prev_cpu).

If p has a higher UCLAMP_MIN than other tasks in prev_cpu's performance
domain (or a co-located task has a lower UCLAMP_MAX than p), the baseline
frequency and energy for prev_cpu's domain are inflated.  This understates
the cost of keeping p there and biases EAS against migrating it elsewhere.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D8
