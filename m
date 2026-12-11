Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000062;
	b=bBp7K51REMy7rLWSE0fFie4E+wZ7pPGcP+ET4YFW5zh3n3+5EUmJURt1/BrygWI3pKKg
	 cfUKzIb+Z40RCImdx/wM18TBrlFEiHgCxlP40D+Bm2lO/9C0gxJ/m9EIrSeg3btqC8k4n
	 DdqzrpFdlM6eTRRnFJu1L4HpzlJmWbVtCg+W9yJt2cqpVcC2exmXi6CYf07XwmAsVRy15
	 /rMvKMo5iVWL1oeji5d/zToZcIGOSrGL2l5zEXN5TTU2psWvI1Hr5AM6QdxIW7ybq89kV
	 K4CG169Au1+xvVPbiOEO79urwLbFA5krHQHCfwKD84FlkhM7ViUR0n/k7q74oeRjylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000062;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w3gcsmL0DQBrAPKzUdseeiJcmJaAjHyYzdYytg+tH18=;
	b=fCkigNp6w2VrO2kcPiU4A84Ps3O+pFoZ1My2mYr83tl9VB3FYTijS9Nn0r0mS4G67a/n
	 qpAOmdb6sFZL24Q7DEmoijxjxMp0IsYFvYol8NdZ1uX/bjw/4LtFArYdE5KXaqg3VOyIF
	 zt1OJ+0+nURNDkbqc0FW7cYLvX536LV2De1hIJwmM3ld3dzqQj/gp2RJzGdD6D+p1knL/
	 eeLH31W4xwRyM0CQMMb/In9pEi12Yxh1LK/LL41grF4IJg/US9WeJ6gBzBvfHUtsTJImb
	 XWanjy+BRUUyemH17KEYvhOh5cX8Z4PL47eMRMZj3KRBceSVKCsvbOeZe32cc4bDHDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTbxPtWn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B02A606A31A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTbxPtWn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC7E31F01562;
	Fri, 11 Dec 2026 14:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000062;
	bh=w3gcsmL0DQBrAPKzUdseeiJcmJaAjHyYzdYytg+tH18=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eTbxPtWnJyw+6xbNok2lkJQHimBiCsU+9EtjaHDOrS/KK+WqVVBqL3/nVc/VUBGXt
	 H8BlqmiCH3WxtG+rYEu5M7qQZ/GT1ccPovg202gGiCy56+D/aVq8uOIYpBlPsTcM0x
	 OWGO4Z3eym0miFHrTpShuxXAWUKzpuW3rKTpdZCdqORpVswlSrdbFfIL9wvmlMH5nn
	 xaAZ2JjBcmsYFYjjN9B6xTKqyV8+BbokbelTbIeGK+JfXI53+adLRH4EgwJ81ozJTq
	 GTFMqJHeDFnXSJiEPaan5r5Vxdn1G7hYj+BBbbrVej6yP+vApc2KoE0TbrujRUPl7s
	 TZzlk5OOSBYYw==
Message-ID: <sashiko-outbox-263715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/20 v4] sched/fair: Support not wakeup case in feec()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-11-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-11-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 14:41:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/fair: feec() does not discount enqueued task uclamp on
  prev_cpu
--

commit 973445c9515ce6894d3052da8e742dfdd51424dc
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/fair: Support not wakeup case in feec()

This commit updates cpu_util() to handle already-enqueued tasks when
computing util_est for find_energy_efficient_cpu(), avoiding
double-counting on the current CPU and subtracting the task's contribution
when evaluating other CPUs.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 018e8103a157b..00cc24580325d 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -9633,9 +9633,9 @@ cpu_util(int cpu, struct task_struct *p, int dst_cp=
u, int boost)
>  		 * The additional check "current =3D=3D p" is required to further
>  		 * reduce the race window.
>  		 */
> -		if (dst_cpu =3D=3D cpu)
> +		if (add_task || (dst_cpu =3D=3D cpu && likely(!task_on_rq_queued(p))))
>  			util_est +=3D _task_util_est(p);
> -		else if (p && unlikely(task_on_rq_queued(p) || current =3D=3D p))
> +		else if (sub_task && unlikely(task_on_rq_queued(p) || current =3D=3D p=
))
>  			lsub_positive(&util_est, _task_util_est(p));
> =20
>  		util =3D max(util, util_est);

[Severity: Medium]
Does find_energy_efficient_cpu() also need to discount an already-enqueued
task's uclamp_min and uclamp_max constraints on prev_cpu?

While cpu_util() now removes p's utilization when evaluating dst_cpu =3D=3D=
 -1
or another CPU, eenv_pd_max_util() -> effective_cpu_util() still reads
cpu_rq(prev_cpu)'s active uclamp_min and uclamp_max via uclamp_rq_get(),
which still include p because p has not been dequeued yet.

When p has a uclamp_min boost above other runnable tasks in prev_cpu's
performance domain, compute_energy(..., -1) inflates base_energy for that
domain to p's boosted frequency.

prev_delta then cancels out the frequency-elevation cost on other busy
CPUs in prev_cpu's domain, whereas candidate domains pay that full cost in
cur_delta, biasing placement to keep boosted tasks in prev_cpu's domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D10
