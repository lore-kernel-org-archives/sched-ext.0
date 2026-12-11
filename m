Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002630;
	b=s3w7dZGZu3G30h3NAG1qFZty62TTzXaZZZwtlTxYSgxeBJ8rlIzCX2FeSXkWK0SfJlJi
	 TosEEZVxE8SAKrtVQSwg21PWRiFDzdkYumS0B5YaKr6OyYtDWY7pFbJBYuleX0RBS951E
	 LR8E6AaB5OTc2ZGCtKewi+dbyk7+nnN/SonszYIkm+A0f32MU2J5TXYeQ1JmNYOnXIqFD
	 GJu1Thf+kzl8G+Pnq7aS1vLvmWg4pG9cseG5qoCoab3j0GWdwUuuKReIBSpBFU9HviE6D
	 gt1fV8sQkUkzC1jnYOKHHoeK1pNGBr26/50zsg+Zarp86rGiageMaVFqhH02TTQp66w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/8l5Ml/Q7eXlYI4pgCxaAOFd1C2MCdLiwGYGWRUQ7F4=;
	b=iZ1EfTMCYw1MLBQoJwrLreBWuSXcLnEvQz7JwehN1669w6AJFZWWAiEnHMw/Kwl7lRx9
	 fh4dpCA+ga/D9RBkAH3mJ7MLBzGljYyOpXsTtNZ1r5S1VXqlqPFGrYVx7+IzUOFufE3Qq
	 aDDlMA3blcebz9SRfp+7WJBXhoKy/hFso4wsnxc3RR+lXPNtiP0xU/vtt5DO0QSzzkba2
	 Eqh3NOe4Jz0HBx7PoCD+gXfhPnYjYV+1JioqpeQAGPMiln4/1DYqjDYRY11HHutn4755u
	 GtIXMIHFdJUOsL4Z9aXzA58KAA+N09E2YZebR0v2x5o7H980qESQTggmfbymcWfGLiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKBF94ib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09ADD606A31D
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 15:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKBF94ib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29E831F01564;
	Fri, 11 Dec 2026 15:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002629;
	bh=/8l5Ml/Q7eXlYI4pgCxaAOFd1C2MCdLiwGYGWRUQ7F4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BKBF94ibw3WJrsUCNQYFctpSLhqsIUN4GYxjpDZ4BnNV+g5h4r8Q7z+hPwYZMNbWB
	 jbFZ6/7pJXf39l2PBe//qPDSOPO8Qj/98BI+3P9/+5pyHEl18xT3HkAUa14+sr8vAe
	 h2WNOttmB/3xd1gJJ8n2YbNPMUpdjTKTTp6EG7tKu0lfkni9v3GkYro0ZnTecC+yaY
	 6KpWYbqunBURhDHVgc9+wDqYGJdnJNAeaQUEG/r7aDHi7LAfEHEiHVNWDNjt4/wlgN
	 pD1qZA1fjFjOQwUoVMpaub7G1V//3RkVdJbmawSDC7f/l0+NV+1St0Kyvs6uI5vFCK
	 nQwFJfDrveDlQ==
Message-ID: <sashiko-outbox-263811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/20 v4] sched/fair: Rework feec() to use cost instead
 of spare capacity
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-19-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-19-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 15:23:48 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] sched/fair: find_energy_efficient_cpu() ignores capacity when
  fits =3D=3D -1
- [High] sched/fair: cross-PD equal-energy ties drop prev_cpu and stack
  busy CPUs
- [Medium] sched/fair: find_energy_efficient_cpu() assumes monotonic OPP
  cost within PD
- [Medium] sched/fair: find_energy_efficient_cpu() leaves pd_base_cost 0
  when busy
- [Medium] sched/fair: pd_base_perf floor defeats idle-CPU uclamp_max
  capping in feec()
- [Medium] sched/fair: feec() scans all PDs and repeats
  uclamp_eff_value() before filter
- [Medium] sched/fair: update_best_cpu() favors prev_cpu before
  comparing nr_running
- [Medium] sched/fair: find_energy_efficient_cpu() drops O(1) zero-util
  early exit
- [Low] sched/fair: undisclosed semantics change to
  sched_compute_energy_tp
- [Low] sched/fair: find_pd_cost() accesses internal pd->em_table
  without RCU assert
- [Low] sched/fair: repeated em_table RCU derefs in find_pd_cost() mix
  EM snapshots
- [Low] sched/fair: find_pd_cost() omits upper bound clamp at
  pd->max_perf_state
- [Low] sched/fair: uncapped pd_actual_util in
  find_energy_efficient_cpu()
--

commit c44691601f5e054b5bbd9a6d876fd700844c0271
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/fair: Rework feec() to use cost instead of spare capacity

This commit reworks find_energy_efficient_cpu() to select candidate CPUs
within a performance domain by lowest OPP cost and performance tie-breakers
rather than maximum spare capacity, computing energy deltas directly from
OPP costs instead of em_cpu_energy().

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 1272226c7c3ed..a2992dd75fef5 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c

[ ... ]

> @@ -9808,124 +9814,161 @@ static inline void eenv_task_busy_time(struct e=
nergy_env *eenv,

[ ... ]

> +/* Find the cost of a performance domain for the estimated utilization */
> +static inline void find_pd_cost(struct em_perf_domain *pd,
> +				unsigned long max_util,
> +				struct energy_cpu_stat *stat)
> +{
> +	struct em_perf_table *em_table;
> +	struct em_perf_state *ps;
> +	int i;
> +
> +	/*
> +	 * Find the lowest performance state of the Energy Model above the
> +	 * requested performance.
> +	 */
> +	em_table =3D rcu_dereference_all(pd->em_table);

[Severity: Low]
Should this lookup live in include/linux/energy_model.h instead of
dereferencing pd->em_table directly in kernel/sched/fair.c?

Previously em_cpu_energy() encapsulated pd->em_table access and checked
lockdep_assert(rcu_read_lock_any_held()).  Moving the dereference into
fair.c makes it the only caller outside the Energy Model code that reaches
into pd->em_table, and drops the RCU lockdep check.

[Severity: Low]
Can calling rcu_dereference_all(pd->em_table) inside find_pd_cost() mix two
different Energy Model tables within a single PD evaluation?

CPU0                                CPU1
find_energy_efficient_cpu()
  find_pd_cost(pd->em_pd,
               pd_base_perf, ...)
                                    em_dev_update_perf_domain()
                                      rcu_assign_pointer(pd->em_table,
                                                         new_table)
  find_pd_cost(pd->em_pd,
               target_perf, ...)    <-- reads new_table
  min_stat.cost - pd_base_cost      <-- subtracts across two tables

When a runtime EM update races with the per-PD loops, the cost delta
subtraction and the cached min_stat.min_perf/max_perf bounds can be mixed
across old and new tables, leading to a suboptimal CPU choice for that
wakeup.  Dereferencing pd->em_pd->em_table once per PD and passing
em_table->state into find_pd_cost() would keep each PD on one RCU snapshot.

> +	i =3D em_pd_get_efficient_state(em_table->state, pd, max_util);
> +	ps =3D &em_table->state[i];
> +
> +	/* Save the cost and performance range of the OPP */
> +	stat->max_perf =3D ps->performance;

[Severity: Low]
When em_pd_get_efficient_state() saturates at pd->max_perf_state, can
setting stat->max_perf to ps->performance cause find_energy_efficient_cpu()
to skip equal-cost CPUs in the same PD?

If table[pd->max_perf_state].performance is lower than pd_actual_cap (for
example, after em_update_performance_limits() lowers pd->max_perf_state, or
during a DT capacity update before em_adjust_new_capacity() completes), the
first fitting CPU with target_perf above table[max_ps].performance caches
that smaller max_perf.  Later CPUs in the same PD that also saturate at
max_ps then hit target_perf > min_stat.max_perf and are skipped instead of
being compared by update_best_cpu().  Setting stat->max_perf to ULONG_MAX
when i =3D=3D pd->max_perf_state would match how min_perf is clamped to 0 at
the lower bound.

[ ... ]

> +	/* Favor previous CPU */
> +	if (target->cpu =3D=3D prev)
> +		return true;
> +	if (min->cpu =3D=3D prev)
> +		return false;
> +
> +	/*  Select the one with the least number of running tasks otherwise */
> +	if (target->nr_running < min->nr_running)
> +		return true;
> +	if (target->nr_running > min->nr_running)
> +		return false;

[Severity: Medium]
Does returning early for prev before comparing nr_running prevent spreading
load off a congested non-idle prev_cpu?

In find_energy_efficient_cpu(), target_stat.nr_running is explicitly
decremented for prev_cpu when p is queued, but that value can never be
compared because update_best_cpu() always returns for prev first.  When all
lowest-cost candidate CPUs in a PD are non-idle, a heavily queued prev_cpu
always beats a less loaded sibling at the same OPP, increasing queueing
latency.

[ ... ]

> @@ -9991,34 +10031,50 @@ static int find_energy_efficient_cpu(struct task=
_struct *p, int prev_cpu)

[ ... ]

>  	sync_task_load_avg(p);
> -	if (!task_util_est(p) && p_util_min =3D=3D 0)
> -		return target;
> -
> -	eenv_task_busy_time(&eenv, p, prev_cpu);
> +	task_util =3D max(1UL, task_busy_time(p, prev_cpu));

[Severity: Medium]
Is removing the O(1) early return for zero-utilization unboosted tasks
intentional here?

Previously, waking tasks with task_util_est(p) =3D=3D 0 and p_util_min =3D=
=3D 0
returned prev_cpu immediately.  With task_util clamped to 1UL and no fast
path for an idle prev_cpu, every such wakeup (such as very short periodic
kworkers or long-sleeping tasks under NO_UTIL_EST) now runs the full
multi-PD loop, reading remote runqueue cachelines and scanning EM tables
with p->pi_lock held and IRQs disabled, and the commit message does not
mention this behavioral or latency change.

[ ... ]

> +		/* Estimate utilization and cost without p */
>  		for_each_cpu(cpu, cpus) {
> -			struct rq *rq =3D cpu_rq(cpu);
> +			unsigned long target_perf;
> =20
> -			eenv.pd_cap +=3D cpu_actual_cap;
> +			/* Accumulate actual utilization w/o task p */
> +			pd_actual_util +=3D find_cpu_actual_util(cpu, p);
> +
> +			/* Get the max utilization of the CPU w/o task p */
> +			target_perf =3D find_cpu_max_util(cpu, p, -1);
> +			target_perf =3D min(target_perf, pd_actual_cap);
> +			pd_base_perf =3D max(pd_base_perf, target_perf);
> +		}

[Severity: Medium]
Does running this utilization and EM cost loop before filtering by
sched_domain_span(sd), p->cpus_ptr, and check_cpu_with_task() add
unnecessary wakeup overhead?

Previously, PDs with no allowed or fitting CPUs skipped
eenv_pd_busy_time() and compute_energy() completely, whereas now every
affinity-restricted or heavy-task wakeup reads remote runqueue state and
queries the EM for disqualified PDs.  Separately, check_cpu_with_task() and
find_cpu_max_util() now call out-of-line uclamp_eff_value() repeatedly per
candidate CPU instead of hoisting p_util_min and p_util_max once before the
PD loop.

[Severity: Low]
Should pd_actual_util be clamped to the PD's actual capacity (nr_cpus *
pd_actual_cap, or per-CPU pd_actual_cap) as eenv_pd_busy_time() did?

find_cpu_actual_util() clamps only to arch_scale_cpu_capacity(cpu), not
pd_actual_cap.  Under thermal or cpufreq pressure, uclamp_max-capped tasks
can keep cpu_overutilized() false while accumulating utilization above
pd_actual_cap; when a waking task raises the OPP, multiplying the cost
increase by the uncapped pd_actual_util overestimates delta_nrg and can
steer the task to a less efficient PD.

> +
> +		/* Idle system costs nothing */
> +		if (pd_base_perf) {
> +			find_pd_cost(pd->em_pd, pd_base_perf, &target_stat);
> +			pd_base_cost =3D target_stat.cost;
> +			pd_base_perf =3D target_stat.min_perf;
> +		}

[Severity: Medium]
Can pd_base_cost be left at 0 when the PD is actually busy?

When existing runnable tasks on the PD are capped with uclamp_max =3D=3D 0,
sugov_effective_cpu_perf() returns 0 so pd_base_perf stays 0 while
pd_actual_util is non-zero.  Skipping find_pd_cost() leaves pd_base_cost at
0 instead of the lowest OPP's cost, so delta_nrg later adds
pd_actual_util * min_stat.cost and charges the waking task for the baseline
energy of already-running tasks even when the OPP does not increase.
Gating this check on (pd_base_perf || pd_actual_util) would avoid that.

[ ... ]

> @@ -10026,113 +10082,100 @@ static int find_energy_efficient_cpu(struct t=
ask_struct *p, int prev_cpu)

[ ... ]

> +			/* Get the performance of the CPU w/ the waking task */
> +			target_perf =3D find_cpu_max_util(cpu, p, cpu);
> +			target_perf =3D min(target_perf, pd_actual_cap);
> +			target_perf =3D max(target_perf, pd_base_perf);

[Severity: Medium]
Does flooring target_perf with pd_base_perf undo the idle-CPU uclamp_max
capping done in find_cpu_max_util()?

When a CPU goes idle, uclamp_idle_value() sets UCLAMP_FLAG_IDLE while
retaining the previous UCLAMP_MAX, so the first loop's
find_cpu_max_util(cpu, p, -1) folds that idle CPU's uncapped decaying
blocked utilization into pd_base_perf.  Even though find_cpu_max_util(cpu,
p, cpu) then caps the idle CPU to p's uclamp_max, max(target_perf,
pd_base_perf) pulls target_perf back up to the uncapped OPP, overestimating
the OPP and energy cost whenever no other CPU needs that higher OPP.

> +
> +			/*
> +			 * Needing a higher OPP means a higher cost for same
> +			 * fit level.
> +			 */
> +			if (target_stat.fits =3D=3D min_stat.fits &&
> +			    target_perf > min_stat.max_perf)
>  				continue;

[ ... ]

> +			if (target_stat.fits > min_stat.fits ||
> +			    target_perf < min_stat.min_perf)
> +				find_pd_cost(pd->em_pd, target_perf, &target_stat);
> +			else if (!update_best_cpu(&target_stat, &min_stat, prev_cpu, sd, p))
>  				continue;
> =20
> -			best_delta =3D cur_delta;
> -			best_energy_cpu =3D max_spare_cap_cpu;
> -			best_fits =3D max_fits;
> -			best_actual_cap =3D cpu_actual_cap;
> +			/* Save the new most efficient CPU of the PD */
> +			min_stat =3D target_stat;

[Severity: Medium]
Does this logic assume OPP cost increases strictly monotonically with
target_perf?

When EM_PERF_DOMAIN_SKIP_INEFFICIENCIES is not set (for example, on cpufreq
drivers without a sorted policy->freq_table such as cppc_cpufreq),
em_pd_get_efficient_state() does not skip EM_PERF_STATE_INEFFICIENT states.
In that case, target_perf > min_stat.max_perf can skip a cheaper higher
OPP, and target_perf < min_stat.min_perf unconditionally overwrites
min_stat with a more expensive inefficient lower OPP (or skips
update_best_cpu() when costs are equal).  The min_stat.cost > pd_base_cost
check below also misses cases where moving out of an inefficient base OPP
lowers cost.

[ ... ]

> +		/* Delta energy with p */
> +		trace_sched_compute_energy_tp(p, min_stat.cpu, delta_nrg,
> +					      min_stat.max_perf,
> +					      pd_actual_util + task_util);

[Severity: Low]
Should the commit message mention that this changes what
sched_compute_energy_tp emits?

sched_compute_energy_tp is an exported GPL tracepoint whose prototype in
include/trace/events/sched.h names its parameters (p, dst_cpu, energy,
max_util, busy_time).  It now fires once per PD without the dst_cpu =3D=3D =
-1
baseline event, and passes delta_nrg, min_stat.max_perf, and unclamped
pd_actual_util + task_util instead of total PD energy, max_util, and
clamped busy_time, which will silently change the values seen by existing
consumers.

> +
> +		/*
> +		 * The probability that delta energies are equals is almost
> +		 * null. PDs being sorted by max capacity, keep the one with
> +		 * highest max capacity if this happens.
> +		 * TODO: add a margin in energy cost and take into account
> +		 * other stats.
> +		 */
> +		if (min_stat.fits =3D=3D best_fits &&
> +		    delta_nrg >=3D best_nrg)
> +			continue;
> +
> +		best_fits =3D min_stat.fits;
> +		best_nrg =3D delta_nrg;
> +		best_cpu =3D min_stat.cpu;

[Severity: High]
Is this a regression for uclamp_min-boosted tasks when no eligible PD can
satisfy uclamp_min (fits =3D=3D -1)?

Previously, find_energy_efficient_cpu() tracked actual CPU capacity across
PDs and picked the highest-capacity PD whenever fits < 0.  Now, when
multiple PDs return min_stat.fits =3D=3D -1 (for instance, when thermal
pressure caps the largest cluster below uclamp_min), this compares
delta_nrg >=3D best_nrg and selects the lowest-energy smallest cluster
instead of the highest-capacity available core.

[Severity: High]
Can discarding later PDs on delta_nrg >=3D best_nrg migrate tasks off an id=
le
prev_cpu and stack them onto a busy CPU on equal-energy ties?

Two assumptions in the comment do not hold in general: build_perf_domains()
in kernel/sched/topology.c prepends PDs in reverse CPU-ID order rather than
sorting by max capacity, and equal delta_nrg across PDs is routine on
per-CPU PD platforms such as intel_pstate hybrid systems, where a busy CPU
staying at OPP 0 and an idle CPU of the same core type both yield
task_util * cost_0.  If a busy PD precedes an idle prev_cpu PD in rd->pd,
this drops prev_cpu preference and idle/contention tie-breaking, migrating
p away from its cache-warm idle prev_cpu onto the busy CPU for zero energy
savings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D18
