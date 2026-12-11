Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999183;
	b=MZTtqjYIVyDofT7I+ECkpWr8JowTtwQrHPWEXfvly6e09VXdZQ/I9Etg2hUM4gHa2ypI
	 nJdfl6YxrmWnT2jrfymMBwa9tV+99AK5GP0m3g1rbOIS8+tOnAkKSL39I5H8qPq3KnADU
	 Q4jZDrJTRX5xXcK+h0oCI7DTuqJOLeA0hJULk+oLUATBwkZbwk99d6PETS3iRVEV4khUT
	 hcRkHrGvHEMOVqs40aCrLVq7RtlBRGbytgrozARht/YqWMlg+UgJsBNlcGr2FfpAX0CxQ
	 WnRiT6zUYm8pJHb/gTN7fcvWlMla/ux01IvDsLTY9mwX18YaKuzRUiggEC9Lmt6eKQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OtprK0wY5QDAoZGizVn4yVRa5ha7LOGypDLq7BN6eaU=;
	b=GfT3NtT7S2zQWz87japoi1QxFDpqZm0gdwXIMUqYLYeNIUKYgl68MVfX5KMtF9ziexu/
	 rw0rfp64vza+Mxl4P6gjv0U4Wj+fBiB3KA6b6ushGGMHdwjIll+nlulrsYVfIvyCrWBH7
	 IYT2xKqBXmurdssN7Um+wHeVoeMvcxUuG9C4UklYB2zSuk3XyOFFe7QxItm1s3+zYJTWO
	 vNV8qC1tJZUqkmDaYlJ1tIkFCG56RUUXuFQ3vEBRDCcYvvjmSdHOSKzRDIW/WWuBSI/kT
	 9ZdULJiB0PKJ/qRgjqr+XPjZa3LHM5ftTOWuim+L1xBQEC9CJnAZP5ZSFBGc7Mt+zsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACrvkFpc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0374E606A31A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACrvkFpc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1A2C1F01562;
	Fri, 11 Dec 2026 14:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999182;
	bh=OtprK0wY5QDAoZGizVn4yVRa5ha7LOGypDLq7BN6eaU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ACrvkFpc0gDNkeqf+S7J3wBzQcQZEoEvIWK+ItN1OTJI1Opzst1d+dpzpoaBoXezh
	 0zAj8FEvNLB2CcyastM1UpmErga2mRpBrc3L3JeZEEiN5RMHLxanesBX/tkdI//0p9
	 53uB/PE/pJDeALyyEuWZRCUAyL/EdahzTO41ryHLQ1iMZDHyaY4rQzeBAnYLOU98B/
	 nt7wl3PQV4YTU5u/1xx8de1tbFak3/krYdbfPdLl24JeBM+MZl1VY243g5sTu0VgMv
	 O598OcY/HwqOWDySo82ih8OLdrsFTdDcr6Sb1/Tjh3zMPCMUZOQMCyXqJWzUbsgcWX
	 BFCFz6RHEzVTA==
Message-ID: <sashiko-outbox-263673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/20 v4] sched/eevdf: Reset lag at wakeup when
 migrating and prev has been idle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-5-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-5-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 14:26:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] sched/eevdf: idle_seq in __dequeue_task() mishandles idle
  transitions
- [Medium] sched/eevdf: throttled task migration compares cross-CPU
  idle_seq counters
- [Medium] sched/eevdf: remote idle_seq read causes false sharing on
  cfs_rq cacheline 0
- [Low] sched/eevdf: class switch across CPUs compares stale cross-CPU
  vlag_seq
--

commit 2483ea4a7ffad111f71b9d87eab725c28bafa5e9
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/eevdf: Reset lag at wakeup when migrating and prev has been idle

This commit adds clear_entity_remote_lag() and calls it from
migrate_task_rq_fair() so waking tasks migrating to another CPU clear their
lag when the previous CPU has been idle in the meantime.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 6a7c7f1ce7724..b0bfa5d987602 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -914,6 +914,27 @@ bool update_entity_lag(struct cfs_rq *cfs_rq, struct=
 sched_entity *se)
>  	return avruntime - vlag !=3D se->vruntime;
>  }
> =20
> +static __always_inline
> +void clear_entity_remote_lag(struct task_struct *p)
> +{
> +	struct sched_entity *se;
> +	struct cfs_rq *cfs_rq;
> +
> +	if (READ_ONCE(p->__state) !=3D TASK_WAKING)
> +		return;
> +
> +	se =3D &p->se;
> +
> +	if (unlikely(se->vlag =3D=3D 0))
> +		return;
> +
> +	cfs_rq =3D &task_rq(p)->cfs;
> +
> +	/* CPU has been idle in between so the lag has been removed */
> +	if (se->vlag_seq !=3D READ_ONCE(cfs_rq->idle_seq))
> +		se->vlag =3D 0;
> +}

[Severity: Medium]
Can cfs_rq->idle_seq miss idle transitions or increment spuriously when it
is only updated in __dequeue_task()?

When a fair task sleeps while an RT task is runnable, rq->nr_running stays
non-zero.  If the RT task later dequeues and the CPU enters idle, idle_seq
is never bumped, so clear_entity_remote_lag() preserves stale lag.

Conversely, sched_change_begin() temporarily dequeues the sole runnable
fair task with DEQUEUE_SAVE, dropping rq->nr_running to 0 and bumping
idle_seq without entering idle.  The same spurious clear happens when
sched_balance_newidle() pulls work before the CPU goes idle.

Incrementing idle_seq in set_next_task_idle() would cover all scheduling
classes and avoid these false positives.

[Severity: Medium]
Does reading task_rq(p)->cfs.idle_seq here introduce cacheline false
sharing on hot wakeup migrations?

In struct cfs_rq, idle_seq shares the first 64-byte cacheline with the
hottest EEVDF fields (load, nr_queued, sum_w_vruntime, zero_vruntime).
Every wakeup migration with non-zero se->vlag now performs a remote read of
that cacheline even when prev_cpu is busy and idle_seq is not changing.

That bounces prev_rq->cfs cacheline 0 across cores and NUMA nodes, adding
remote cache-miss latency to try_to_wake_up() and invalidation stalls on
prev_cpu.  Moving idle_seq into struct rq's remote-read cacheline 0 (along
with nr_running, curr, and idle) would avoid this false sharing.

[Severity: Low]
Will a task switched out of fair_sched_class and back across CPUs compare
unrelated per-CPU idle_seq counters?

When a fair task sleeps on CPU0, se->vlag_seq records CPU0's idle_seq.  If
it is switched to another class (switched_from_fair()), migrates to CPU1,
sleeps, and switches back while sleeping (switched_to_fair()), neither
hook resets se->vlag or se->vlag_seq.

When it later wakes and migrates, clear_entity_remote_lag() (or
clear_entity_local_lag() on local wakeup) compares CPU0's se->vlag_seq
against CPU1's unrelated cfs_rq->idle_seq, arbitrarily clearing or keeping
stale lag.

[ ... ]

> @@ -10098,6 +10119,12 @@ static void migrate_task_rq_fair(struct task_str=
uct *p, int new_cpu)
>  	struct sched_entity *se =3D &p->se;
> =20
>  	if (!task_on_rq_migrating(p)) {
> +		/*
> +		 * Clear the positive lag of a waking task before migrating to
> +		 * the new cpu.
> +		 */
> +		clear_entity_remote_lag(p);

[Severity: Medium]
What happens when a CFS-bandwidth-throttled task is migrated across CPUs
while throttled?

When throttle_cfs_rq_work() throttles a task on CPU0, __dequeue_task()
records CPU0's idle_seq in se->vlag_seq.  If the task is migrated to CPU1
while throttled (for example via move_queued_task()), task_on_rq_migrating()
is true, so migrate_task_rq_fair() skips clear_entity_remote_lag().

If CPU1's cgroup is also throttled, enqueue_task_fair() returns early via
enqueue_throttled_task() without updating se->vlag_seq.  When CPU1 later
unthrottles in tg_unthrottle_up(), it calls enqueue_task_fair() with
ENQUEUE_WAKEUP and without ENQUEUE_MIGRATED.

clear_entity_local_lag() then compares CPU0's se->vlag_seq against CPU1's
independent cfs_rq->idle_seq, arbitrarily clearing or keeping se->vlag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D4
