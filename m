Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001719;
	b=NvveZgfyImAqpXs40fSxy4TEZ3PIGau8bLCf2TWftKlu1SmhG58NcsoI8ZKER2OU4/Yy
	 WMVJnP+fNZwU5nIULhFDEnxRl5hLEeYbkpKOylfox0QtB6mG8EwMN7M+s2MrXcnHJp+sK
	 MVVUvXjOkksHuvKZJP1BHn1fD5fqBWExltnm15xPwVYmrefSByAdSAJ+LcgqNcr0t8YNT
	 iyziMmrLbwvL/9tI9qZgWM09HWj3W2z8dgrEigvM/TmMB1roGJqZ1rZkqW3k+RQJOGrr0
	 UBjTPjRAR1vn4hOwjl9KY9uJTG66mbFyRi6nZ49niKGXyT5oe+oCLvEs05rpamPJGzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001719;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wAZKqihLN8/MSgODHIws7K+6ntVB+gDWFJPAyQO/EuM=;
	b=rNXLs9GmPuuD75iwX+v8R6ZlMt76hpFU0uX3wl81w0i0To7yqupBaHfSEr6n5jWELSnx
	 W1r0k5YTVTknSYXN1Gdqyqrn2qfde7SiYy/kTqTs50lFXXC+Xi8Nec9MRI/oD4zblMNuP
	 SPB6hrHSnx4p15PDEgj6vbCfLpUuEkPo6XpzjxOmAMWE+SVHycaAK6YvUQqZ51jw8VfbQ
	 +uNNmTTHY5ANrA+GjIC2ACL2fh0YYViYEWBaeMkwe3px7ForSZgDTvxssmd8axrBn2eNz
	 nGo7DGmH4P2RcuAijU2Gx+aAK3+C60VHK44m6HMjI1jcf0Ui34t6wiXZkC07Pp0spJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irYiNiZ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4D6606A329
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 15:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irYiNiZ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A777D1F01562;
	Fri, 11 Dec 2026 15:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001719;
	bh=wAZKqihLN8/MSgODHIws7K+6ntVB+gDWFJPAyQO/EuM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=irYiNiZ0953pYQUTZS2xX3T//nGkDOorQh0Gk67bb/j5hiNvV8n3NjEP0TEcnMyoX
	 EVrzLbZR0zY4AW+2DO8MKcea3cyzcbGfB6MoOHsFbGeZj+0yDKc5Ds9/Fc8bfq0Irl
	 QAcCLthsYUVTJ48wG7bMkNk8rQ+VnfN7NVjTRQETXOqTV4UAgyBbLJMxCXP1Kcan4S
	 z+wcRs+y8TuWyqrDELr7nDEvcE1c9aYr/yX4fOtF7K2aEO7rcBRhesaHiRqA5bvyZO
	 xB6aTKGLj/z/wj3QhrBl1aWfst06Cgh4JHuaO2b1kncFzE7DIqXZbdMGXWmKk+3BbQ
	 yz1EULiOhNRww==
Message-ID: <sashiko-outbox-263782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for
 fair
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-16-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-16-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 15:08:39 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] sched/fair: tick_push_task() lacks on_rq, throttled, and
  blocked checks
- [Medium] sched/fair: task_tick_fair() skips misfit/overutilized on
  failed push
- [Medium] sched/fair: tick_push_task() can migrate a delayed task
  instead of curr
- [Medium] sched/fair: unthrottled select_task_rq_fair() in
  tick_push_task()
- [Medium] sched/fair: tick_push_task() queues stopper every tick
  without veto check
- [Low] sched/fair: missing __must_hold() on task_tick_fair() breaks
  context analysis
--

commit 1d0543adac3d063599728d86844b3b3a799a3420
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/fair: Add force push task mechanism for fair

This commit adds tick_push_task() to check from task_tick_fair() whether a
lone running fair task should be pushed to a better CPU via
active_load_balance_cpu_stop(), skipping misfit and overutilized status
updates when a push is queued.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 3125942848557..9599645b8cb5d 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10284,6 +10284,77 @@ static inline void fair_queue_push_tasks(struct =
rq *rq)
>  	queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push=
_tasks);
>  }
> =20
> +static int active_load_balance_cpu_stop(void *data);
> +
> +/*
> + * See if the alone task running on the CPU should migrate on a better t=
han
> + * the local one.
> + */
> +static inline bool tick_push_task(struct task_struct *p, struct rq *rq, =
struct rq_flags *rf)
> +	__must_hold(__rq_lockp(rq))

[Severity: Low]
Does task_tick_fair() also need __must_hold(__rq_lockp(rq))?

kernel/sched/Makefile enables CONTEXT_ANALYSIS_fair.o :=3D y, and
task_tick_fair() has neither __must_hold(__rq_lockp(rq)) nor an
unconditional lockdep_assert_rq_held(rq).  Calling tick_push_task() from
task_tick_fair() triggers a Clang -Wthread-safety-analysis warning and
breaks builds with CONFIG_WARN_CONTEXT_ANALYSIS=3Dy and -Werror.

[ ... ]

> +	if (WARN_ON(!task_current_donor(rq, p)))
> +		return false;
> +
> +	if (p->nr_cpus_allowed <=3D 1)
> +		return false;
> +
> +	if (is_migration_disabled(p))
> +		return false;

[Severity: Medium]
Can tick_push_task() run on a dequeued throttled or proxy-blocked donor?

task_tick_fair() guards entity_tick() with if (se->on_rq) because rq->donor
can already be dequeued while still on the CPU, yet it falls through
unconditionally to tick_push_task().  Under CONFIG_CFS_BANDWIDTH,
throttle_cfs_rq_work() dequeues the current donor and drops rq->__lock
before schedule():

throttle_cfs_rq_work()
  dequeue_task_fair(rq, p, ...)       /* p->se.on_rq =3D 0 */
  p->throttled =3D true
  task_rq_unlock(rq, p, &rf)
  <hardirq>
    sched_tick() -> task_tick_fair()
      tick_push_task(p, rq, rf)       <-- p is throttled and !on_rq

If another runnable fair task q is queued on rq, rq->nr_running -
cfs_h_nr_delayed(rq) is 1, so tick_push_task() selects a CPU for p and
queues active_load_balance_cpu_stop(), which then migrates the unrelated
task q there.  Under CONFIG_SCHED_PROXY_EXEC, a blocked donor also passes
task_current_donor() even though can_migrate_task() rejects blocked tasks.

Should tick_push_task() check task_is_runnable(p), !task_is_throttled(p),
and !task_is_blocked(p), matching __check_pushable_fair_task()?

> +	/* If there are several tasks, wait for being put back */
> +	if ((rq->nr_running - cfs_h_nr_delayed(rq)) !=3D 1)
> +		return false;

[Severity: Medium]
Can active_load_balance_cpu_stop() migrate a sleeping sched_delayed task
instead of p when delayed tasks are present on rq->cfs_tasks?

Subtracting cfs_h_nr_delayed(rq) lets tick_push_task() proceed while
sleeping delayed tasks remain linked on rq->cfs_tasks behind p (which
set_next_task_fair() moved to the head).  __active_load_balance_cpu_stop()
leaves env.migration_type zero-initialized as migrate_load, so
can_migrate_task() accepts sched_delayed tasks and detach_one_task(),
walking rq->cfs_tasks from the tail, detaches and migrates the sleeping
task instead of the running task p.

[ ... ]

> +	if (!raw_spin_trylock(&p->pi_lock))
> +		return false;
> +
> +	new_cpu =3D select_task_rq_fair(p, cpu, 0);
> +
> +	raw_spin_unlock(&p->pi_lock);
> +
> +	if (new_cpu =3D=3D cpu)
> +		return false;

[Severity: Medium]
Is it safe to call select_task_rq_fair() on every HZ tick in hardirq
context under both rq->__lock and p->pi_lock with no rate limiting or
backoff?

When a lone misfit or uclamp_min-boosted task runs on a small CPU while
bigger CPUs are busy, select_task_rq_fair() runs a full cross-CPU scan
(find_energy_efficient_cpu() across performance domains and Energy Model
OPPs, or select_idle_capacity() across sd_asym_cpucapacity), returns
new_cpu =3D=3D cpu, and repeats on the very next tick.  Running that scan on
every tick with IRQs disabled and both locks held causes recurring hardirq
latency spikes, remote cpu_rq() cacheline bouncing, and lock contention.

> +	/*
> +	 * ->active_balance synchronizes accesses to
> +	 * ->active_balance_work.  Once set, it's cleared
> +	 * only after active load balance is finished.
> +	 */
> +	if (!rq->active_balance) {
> +		rq->active_balance =3D 1;
> +		rq->push_cpu =3D new_cpu;
> +	} else {
> +		return false;
> +	}
> +
> +	preempt_disable();
> +	rq_unpin_lock(rq, rf);
> +	raw_spin_rq_unlock(rq);
> +	stop_one_cpu_nowait(cpu,
> +			    active_load_balance_cpu_stop, rq,
> +			    &rq->active_balance_work);

[Severity: Medium]
Can this wake active_load_balance_cpu_stop() on every tick with no backoff
when can_migrate_task() vetoes the target CPU?

Neither tick_push_task() nor select_task_rq_fair() checks
lb_throttled_hierarchy(p, new_cpu) (or task_is_blocked(p)).  Under
CONFIG_CFS_BANDWIDTH, if the task's cgroup hierarchy is throttled on an
idle higher-capacity new_cpu while p keeps running on its current CPU,
can_migrate_task() rejects the move and __active_load_balance_cpu_stop()
clears busiest_rq->active_balance without any backoff, causing repeated
stop-class preemptions and context switches up to HZ times per second.

[ ... ]

> @@ -15764,8 +15835,10 @@ static void task_tick_fair(struct rq *rq, struct=
 task_struct *curr, struct rq_fl
>  	task_tick_numa(rq, curr);
>  	task_tick_cache(rq, curr);
> =20
> -	update_misfit_status(curr, rq);
> -	check_update_overutilized_status(task_rq(curr));
> +	if (!tick_push_task(curr, rq, rf)) {
> +		update_misfit_status(curr, rq);
> +		check_update_overutilized_status(task_rq(curr));
> +	}

[Severity: Medium]
Should update_misfit_status() and check_update_overutilized_status() be
skipped before active_load_balance_cpu_stop() actually migrates curr?

tick_push_task() returns true as soon as it queues the stopper.  If
__active_load_balance_cpu_stop() or can_migrate_task() then rejects the
migration (for instance due to lb_throttled_hierarchy(),
task_is_ineligible_on_dst_cpu(), or !cpu_active(target_cpu)),
sd->nr_balance_failed is never incremented and later ticks keep returning
true from tick_push_task().  Leaving rq->misfit_task_load and
rd->overutilized at 0 traps misfit tasks on under-capacity CPUs and
suppresses periodic and NOHZ fallback load balancing on EAS platforms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D15
