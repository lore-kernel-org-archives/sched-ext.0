Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000446;
	b=pZZR2qCiV1eSaj7bXm2fJvA2Y8xBMP9bKM5CpqxpyFO+9A6rGAo3vgQQuTH/EksR5dOy
	 lblfjNlEd1SwblKUCp08VUm1tURQ7t3WO09BPCE4iK/xtufSvkEAN/91N3K7mT3lLanjJ
	 0lc1LsWCJcTcHh2TmpJWrne4c7ZbB8PEGnIrlXhy4R5foMYbvyjVr/2In3yOOOIWx5MRg
	 umKSk4CrxsUzLYmT2mjw2qKNNaCsF0q1TzEi4PE7jF5Vvuz8Wn3XfPz/pg7K/IRX5wV7C
	 V2NMeAiplGmaeUHjEFVCBGzoae6MdWZ3HuNBvJ8uVODVfpns4w8cCKcyYZzcAmekDMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+3VWhk+7vkYXYrGfqI8cs6uX6iHrhb9It7in4b9I0DE=;
	b=bysu1Fye8Z2eYocpVWew/BYQViTGXsw8+VQ4VFlBhZaSNZC6R74cLauWjmyHfqNeROLm
	 O4NIpPZCJxpWTajlmv16jcnPx7/kFr+yKkwO4AhBR6zlMZGF13RfIQpB46lJ+nwCbpEbh
	 n0AEU6BKwf3Y1EMc3dXL7qq4RxUJb9jkY9Te4ufo2sr1B5V8VIwmKFp4y9MLNjWv1YBPH
	 LcdL7DW+1kDtHtriYmJLTEhKocWCmnoM6/GZpEi/iL5mXRaIFPQj5XN9YeKFKDqC780nk
	 ryN4bbfAYhQ+hCFolx0+LssCb10tHO9Vw+7k60a8b1A6LqGcxkP2jzwkS6mU/qyLkqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOU5DT72;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19520606A31D
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOU5DT72
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BA401F01563;
	Fri, 11 Dec 2026 14:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000445;
	bh=+3VWhk+7vkYXYrGfqI8cs6uX6iHrhb9It7in4b9I0DE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bOU5DT72aKh5zyFZyGzKClT6dyKYxwPGmQRf61sq1sZShsFGU5oW+sHjxgraNRl21
	 gwWi0ypT5aTb5XKVW8dVheeKn5MnLw1LEWQvnDLFT0CzQhyEpRLKA5DDmMSlmTjVGp
	 iJ2cCgOxVgEY6ImkZRnqnjHpOfdCIkcCYandlq7Gd7dBcnhQiXjdctQrByznJNwDbm
	 ToozQLKs6vk2mTeidY0R50hVhFwPSCirR8vGs/jf3pzf0fZR0vc7eH/JlWHtQ4bo+C
	 FMcjI/rxyeITG3HOGdovtedhEQxqzGeevpU1BXmFZKha2FYefZczHc0GS0vaPtiZvN
	 rSwyR5I+pqROg==
Message-ID: <sashiko-outbox-263728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/20 v4] sched/fair: Support not wakeup case in
 select_idle_sibling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-10-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-10-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 14:47:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] sched/fair: remote rq->cpu cacheline bounce in
  choose_idle_rq_without()
- [Medium] sched/fair: select_idle_core() misses
  choose_idle_rq_without() check
- [Low] sched/fair: choose_idle_rq_without() omits vcpu_is_preempted()
  check
--

commit a6db8295a9d72bb1c1f6da430795b6af99bf0ed9
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/fair: Support not wakeup case in select_idle_sibling

This commit adds choose_idle_rq_without() to choose_idle_cpu() so idle CPU
selection can treat a runqueue as idle when it only runs the target task,
and renames idle_cpu_without() to idle_rq_without().

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 3d34a708a22ce..018e8103a157b 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -8223,10 +8223,32 @@ static int choose_sched_idle_rq(struct rq *rq, st=
ruct task_struct *p)
>  	return sched_idle_rq(rq) && !task_has_idle_policy(p);
>  }
> =20
> +static inline unsigned int cfs_h_nr_delayed(struct rq *rq)
> +{
> +	return (rq->cfs.h_nr_queued - rq->cfs.h_nr_runnable);
> +}
> +
> +static int idle_rq_without(struct rq *rq, struct task_struct *p);
> +static unsigned int task_running_on_cpu(int cpu, struct task_struct *p);
> +
> +static int choose_idle_rq_without(struct rq *rq, struct task_struct *p)
> +{
> +	if ((rq->nr_running - cfs_h_nr_delayed(rq)) !=3D 1)
> +		return 0;
> +
> +	if (!task_running_on_cpu(cpu_of(rq), p))
> +		return 0;

[Severity: Medium]
Can this cause remote cacheline bouncing during normal wakeup scans?

On every busy CPU scanned by __select_idle_cpu(), this reads remote
rq->cfs.h_nr_queued and rq->cfs.h_nr_runnable.  When a busy CPU has one
runnable task, cpu_of(rq) also loads remote rq->cpu, which shares a
cacheline with rq->cfs_tasks (dirtied by set_next_task_fair()).

On normal wakeups, task_running_on_cpu() also reads
p->se.avg.last_update_time before task_on_rq_queued(p) on task_cpu(p).
Passing cpu from choose_idle_cpu() and returning early on
!task_on_rq_queued(p) || cpu !=3D task_cpu(p) avoids these remote loads.

> +
> +	return idle_rq_without(rq, p);
> +}

[Severity: Low]
Should this also check vcpu_is_preempted(), matching available_idle_cpu()?

When fair_push_tasks() (from commit "sched/fair: Add push task mechanism
for fair") runs remotely via balance_callbacks() in __sched_setscheduler(),
the remote vCPU can be preempted by the hypervisor while holding a single
runnable misfit task across an rq-unlock window.

Without vcpu_is_preempted(), choose_idle_rq_without() treats that preempted
vCPU as an available idle CPU, keeping the task on a preempted vCPU instead
of selecting an unpreempted idle one.

> +
>  static int choose_idle_cpu(int cpu, struct task_struct *p)
>  {
> +	struct rq *rq =3D cpu_rq(cpu);
> +
>  	return available_idle_cpu(cpu) ||
> -	       choose_sched_idle_rq(cpu_rq(cpu), p);
> +	       choose_sched_idle_rq(rq, p) ||
> +	       choose_idle_rq_without(rq, p);
>  }

[Severity: Medium]
Does select_idle_core() also need to check choose_idle_rq_without()?

select_idle_core() open-codes available_idle_cpu() and
choose_sched_idle_rq() without checking choose_idle_rq_without().

On an asymmetric-capacity SMT system with a symmetric lower-capacity cpuset
partition, tick_push_task() (from commit "sched/fair: Add force push task
mechanism for fair") can reach select_idle_cpu() -> select_idle_core() for
a misfit task running alone on target.

Because target is not recognized as idle without p, select_idle_core()
clears has_idle_cores and leaves idle_cpu as -1.  If other CPUs are busy
and one has a longer slice, select_idle_cpu() overwrites *best with
slice_cpu and migrates p off an otherwise-idle CPU onto a busy one.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D9
