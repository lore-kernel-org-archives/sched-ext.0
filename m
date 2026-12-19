Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646449;
	b=pCwwd4SBSjlqoZ91vO3069r0rHCNUHHyqAgw+jjtVhihChyV0KP4t3Zs2LCQ0Z1bq5gy
	 2O7gv9YAWCRbSEOBJ3crAnybU1qdP7YkYYsJmZ3Rb1WPIpfETgKUmpOR01YpQvm+ED7gj
	 Qpf0ZGqsu8I6kk8VXyK+Z/dDqiB3ZnEj7Ypi4f33wWlwdEpwXrBbTLlBc8qNf3G5pLMZx
	 qQgU328aM9zCwhf+sDc4CVA289VPPuJlVyDAJUJhR9681g5B7x1xEqFpm1bc2FMIrInd1
	 pTzukAVSGXgJhiu6qiKBH3Loype7u+Y7QpYvRfEdYpLShBEAUGPJR0HwnINxjNrw3aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646449;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yBi5IVgedH8ZaPDD9aP3jKp7TzLyVyWuNNDdos0KtN4=;
	b=TgCPGgpCpxVmdmY0CKXY3r7hKQjd4PcBFLb+Rm2d/8JH3dN7JZ0NRCNJzNu/Zgbb8vGG
	 yzkhI8TPM2Qa2uBHN/Egb/N8kdM3lKBcjj8v/ssLCyKOTd4KtDWXpAsrD7PhDC3v5Jt6D
	 xaONv1RrDxip3340vCWBbNVHYiQGYAdvmn16b2hiJC79YthdElfuVGKKnTavuLihUZ9Mm
	 fJAPDANM6M5xuQxmsGmsZ8j9EXAuUp9eu/p5UrWuSos3lV13mYCJLPSkwCEJbNuc9phWq
	 /GNmeTgBnWH2TItP/U+Lj7TX1ZqoGsllyvkPIgMXQcmudj3fLl7YpSI8OLYxHdGOoTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmxUhHj0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0200F606A32D
	for <sched-ext@lists.linux.dev>; Sat, 19 Dec 2026 02:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmxUhHj0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1E461F000D9;
	Sat, 19 Dec 2026 02:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797646448;
	bh=yBi5IVgedH8ZaPDD9aP3jKp7TzLyVyWuNNDdos0KtN4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DmxUhHj0JvMnqCAyVDYstJcpKHbWz0ZkpuZIrjlOiGrB10BMdBJvfO5UGttYydeIm
	 2yojnoTD1W+pId8DKwOGK4RASA+ryzCI4M1VL5OCSRz0CuRSJVHKI3PsZ2dqYuc7fB
	 mgYhm9IKaUGudwCg+JXOFBsgVbxLVsMmsYHpqEsioa1HRC7vKqdkQn27u7bMwam6Vd
	 H5LFGEdDOp94gF2BMVmbYY5BQL0D0sQQEty1Q5cnVQgRW/pNOz8MM+jV+AJnDK3mMz
	 rJ8idBynmeRH92Yo6xpV+pBGFOlceGDkzV+czMY3afKYJotaLYX5PcQyl+R59m53g9
	 dT/5MTHh7Z+Xw==
Message-ID: <sashiko-outbox-278906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC][PATCH] sched/proxy: Replace proxy_reset_donor() with
 proxy_reset_idle_donor()
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Stultz" <jstultz@google.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261219015402.2067499-1-jstultz@google.com>
References: <ayTduu5ftLA6KXVt@gpd4>
 <20261219015402.2067499-1-jstultz@google.com>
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
Date: Sat, 19 Dec 2026 02:14:08 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] sched/proxy: unlocked rq->donor TOCTOU in yield_to() causes
  crash
- [Medium] sched/proxy: spurious idle put/set cycle in __schedule() for
  idle donor
- [Medium] sched/proxy: proxy_reset_idle_donor() violates sched_ext
  cpu_acquire/rq_is_open
- [Medium] sched/proxy: sched_proxy_block_task() enters idle donor
  before dequeueing task
- [Medium] sched/proxy: proxy_reset_idle_donor() skips RT/DL pull
  balancing in __schedule
- [Medium] sched/proxy: proxy_reset_idle_donor() causes phantom PELT
  idle clock jump
- [Medium] sched/proxy: proxy_reset_idle_donor() poisons sched_ext idle
  cpumasks
- [Medium] sched/proxy: proxy_reset_idle_donor() falsely sets LLC
  has_idle_cores on SMT
- [Low] sched/proxy: missing Fixes trailer for commit introducing
  proxy_reset_donor()
--

commit cf3f7c31d73f4164c04da2aad35693855020c020
Author: John Stultz <jstultz@google.com>

> sched/proxy: Replace proxy_reset_donor() with proxy_reset_idle_donor()
>
> Again, I'm headi1ng out until Jan, so not expecting anyone
> to look at this, but wanted to share while I had it.
>
> This is against tip/sched/urgent only to not collide with
> Tejun's fix there (not as an actual signal for urgency).
>
> thanks
> -john
>
> I've recently been getting AI review issues raised around
> complications caused by proxy_reset_donor().
>
> proxy_reset_donor() tries to handle the case where a blocked
> rq->donor wakes up, and might be return-migrated to another
> cpu. That means it can't continue donating to the current
> running process, so we need to replace rq->donor with something
> else.
>
> Early in the proxy-exec series, we swapped it to idle, because
> that matched what we do in the find_proxy_task() logic called
> under __schedule().
>
> But K Prateek noted this was non-optimal since we might as
> well swap rq->curr's scheduler context to be the same task.
> So proxy_reset_donor() currently sets rq->donor =3D rq->curr,
> which seemed very sensible.
>
> However, this straightforward approach ends up opening a lot of
> complications in the class schedulers. This all fundamentally
> stems from the fact that we're setting the scheduling context to
> a task that was never returned from pick_next_task().
>
> For example, a fair task (while holding a lock) might be
> throttled, and on the throttled_limbo_list. With proxy we can
> run that fair task on behalf of a lock waiter, but if the donor
> wakes and stops donating, calling set_next_task() on rq->curr
> means it will be re-added to the rq->cfs_tasks. So when the task
> gets unthrottled, it will hit a double list_add.
>
> With sched_ext I'm told we also can get into trouble since we're
> bypassing dispatch_one() and calling ops_dequeue() and
> ops.running() without calling ops.cpu_acquire().
>
> And similar trouble seems possible with throttled DL tasks.
>
> We could maybe try to add something to reproduce the class'
> pick_next_task() eligibility checks, but I feel like the
> simpler fix at this time is to just go back to switching
> rq->donor =3D rq->idle and setting resched.
>
> We do need to re-add the yield protection, we had earlier
> since the idle class doesn't support yeild.
>
> And as Andrea pointed out in discussions, this does mean
> we effecively charge idle for the time between the switch
> and when the rq's cpu actually gets back into __schedule()
>
> Signed-off-by: John Stultz <jstultz@google.com>

[Severity: Low]
This fixes class-scheduler bugs introduced when proxy_reset_donor() began
setting rq->donor to rq->curr without pick_next_task() eligibility checks.
Should this include:

  Fixes: f13beb010e4a ("sched: Have try_to_wake_up() handle return-migratio=
n for PROXY_WAKING case")

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 4fa1c4b37a67d..7014393fdb716 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -3831,21 +3831,15 @@ void update_rq_avg_idle(struct rq *rq)
>  }
> =20
>  #ifdef CONFIG_SCHED_PROXY_EXEC
> -static void zap_balance_callbacks(struct rq *rq);
> -
> -static inline void proxy_reset_donor(struct rq *rq)
> +static inline void __proxy_reset_idle_donor(struct rq *rq)
>  {
> -	WARN_ON_ONCE(rq->donor =3D=3D rq->curr);
> +	put_prev_set_next_task(rq, rq->donor, rq->idle);
> +	rq_set_donor(rq, rq->idle);
> +}

[Severity: Medium]
Can setting rq->donor to rq->idle while rq->curr is still non-idle trigger
a spurious idle put/set cycle in __schedule()?

When __schedule() later picks next =3D=3D rq->idle (for example, after rq->=
curr
blocks with no other runnable tasks), prev_donor and rq->donor are both
rq->idle while prev !=3D next.  The rq->donor =3D=3D prev_donor && prev !=
=3D next
branch in __schedule() then invokes put_prev_task_idle() followed by
set_next_task_idle(rq, rq->idle, SNT_PICK).

That emits a spurious idle-to-busy-to-idle pair of sched_ext
ops.update_idle() callbacks, double-counts rq->sched_goidle, and charges
non-idle time via update_curr_idle() to dl_server_update_idle().

[Severity: Medium]
Does resetting rq->donor to rq->idle skip RT and DL pull balancing on the
next __schedule()?

When an RT or DL rq->curr later blocks or lowers priority, __pick_next_task=
()
sees rq->donor->sched_class =3D=3D &idle_sched_class.  It either takes the =
fair
fast path or runs prev_balance() with start_class =3D=3D &idle_sched_class,
which executes zero iterations of for_active_class_range().

As a result, balance_dl() and balance_rt() are bypassed, leaving runnable
RT or DL tasks stranded on overloaded CPUs until another scheduling event
triggers balancing.

[Severity: Medium]
Will calling set_next_task_idle() on a busy CPU inject a phantom PELT clock
jump?

On a CPU running below max capacity (lower DVFS OPP or a smaller core),
rq->clock_pelt lags behind rq->clock_task.  When util_sum < divider,
set_next_task_idle() -> update_idle_rq_clock_pelt() snaps rq->clock_pelt
to rq_clock_task(rq) without adding the gap to rq->lost_idle_time.

Subsequent __update_load_avg_cfs_rq() updates with cfs_rq->h_curr =3D=3D NU=
LL
and runnable tasks queued consume that accumulated gap as non-running time,
collapsing util_avg (hurting schedutil and EAS/misfit placement) while
inflating load_avg and runnable_avg.

[Severity: Medium]
Can set_next_task_idle() -> update_idle_core() falsely advertise idle SMT
cores across the LLC?

__update_idle_core() assumes cpu_of(rq) is entering idle, skips checking
cpu =3D=3D core, and calls set_idle_cores(core, 1) whenever the SMT sibling=
 is
idle even though rq->curr is still running.

In an LLC with no fully idle cores, that causes waking tasks to skip
select_idle_smt(), bypass the SIS_UTIL scan cap in select_idle_cpu(), and
run full-LLC select_idle_core() scans while bouncing sd_balance_shared
until a full scan clears has_idle_cores.

> -	put_prev_set_next_task(rq, rq->donor, rq->curr);
> -	/*
> -	 * A pick that dropped the rq lock checks next_class after relocking to
> -	 * catch a higher class wakeup, see rq_modified_above(). Don't lower it.
> -	 */
> -	if (sched_class_above(rq->curr->sched_class, rq->next_class))
> -		rq->next_class =3D rq->curr->sched_class;
> -	rq_set_donor(rq, rq->curr);
> -	zap_balance_callbacks(rq);
> +static inline void proxy_reset_idle_donor(struct rq *rq)
> +{
> +	__proxy_reset_idle_donor(rq);
>  	resched_curr(rq);
>  }

[Severity: Medium]
Does transitioning directly from a higher-class donor to rq->idle violate
sched_ext's cpu_acquire and rq_is_open() invariants?

When an RT, DL, or fair donor preempted sched_ext, put_prev_task_scx() set
rq->scx.cpu_released =3D true and rq->next_class stayed above ext_sched_cla=
ss.
Because proxy_reset_idle_donor() bypasses pick_task_scx() -> dispatch_one()
and leaves rq->next_class unchanged, set_next_task_idle() invokes
scx_update_idle(rq, true, true) without a matching ops.cpu_acquire(),
advertising a CPU as idle while rq_is_open() still returns false for it.

> @@ -3890,12 +3884,13 @@ static inline bool proxy_needs_return(struct rq *=
rq, struct task_struct *p)
>  	 * Dequeue @p from its scheduling class before resetting rq->donor.
>  	 * In particular, sched_ext needs to end the donor's running session
>  	 * and clear SCX_TASK_QUEUED before put_prev_task_scx() is called by
> -	 * proxy_reset_donor(); otherwise it would reenqueue the blocked donor.
> +	 * proxy_reset_idle_donor(); otherwise it would reenqueue the blocked
> +	 * donor.
>  	 *
>  	 * Keep on_rq set until all donor references have been replaced.
>  	 */
>  	if (task_current_donor(rq, p))
> -		proxy_reset_donor(rq);
> +		proxy_reset_idle_donor(rq);
> =20
>  	if (dequeued)
>  		__block_task(rq, p);

[Severity: Medium]
Does calling proxy_reset_idle_donor() on a busy CPU poison sched_ext's
shared idle cpumasks?

set_next_task_idle() -> scx_update_idle(rq, true, true) calls
update_builtin_idle(cpu, true), marking the busy CPU in
idle_cpumask(node)->cpu (and its SMT core in idle_cpumask(node)->smt when
siblings are idle) while rq->curr is still running.

Concurrent wakeups in pick_idle_cpu_in_node() then route tasks and kick
IPIs to this busy CPU instead of truly idle CPUs, and put_prev_task_idle()
flips the bits back in __schedule(), bouncing the shared cpumask
cachelines.

[ ... ]

> @@ -6937,7 +6931,7 @@ void sched_proxy_block_task(struct rq *rq, struct t=
ask_struct *p)
>  		return;
> =20
>  	if (task_current_donor(rq, p))
> -		proxy_reset_donor(rq);
> +		proxy_reset_idle_donor(rq);
> =20
>  	if (!p->se.sched_delayed)
>  		block_task(rq, p, state);

[Severity: Medium]
Should block_task() dequeue p before proxy_reset_idle_donor() runs, as
proxy_needs_return() does?

When called from scx_block_proxy_donor(), proxy_reset_idle_donor() invokes
set_next_task_idle() and BPF ops.update_idle(cpu, true) while p still has
SCX_TASK_QUEUED set and is counted in rq->scx.nr_running and rq->nr_running.
Only afterward does block_task() -> dequeue_task_scx() call
ops.quiescent(p), clear SCX_TASK_QUEUED, and decrement nr_running,
inverting the sched_ext callback ordering.

> diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
> index 0ec401af80d12..fc91305b81c0f 100644
> --- a/kernel/sched/syscalls.c
> +++ b/kernel/sched/syscalls.c
> @@ -1344,7 +1344,8 @@ static void do_sched_yield(void)
>  	rq =3D this_rq_lock_irq(&rf);
> =20
>  	schedstat_inc(rq->yld_count);
> -	rq->donor->sched_class->yield_task(rq);
> +	if (rq->donor->sched_class->yield_task)
> +		rq->donor->sched_class->yield_task(rq);
> =20
>  	preempt_disable();
>  	rq_unlock_irq(rq, &rf);

[Severity: High]
Can a concurrent proxy_reset_idle_donor() crash yield_to() in the same
file?

yield_to() loads curr =3D rq->donor before acquiring double_rq_lock(rq, p_r=
q)
and never reloads it after locking (or after goto again):

CPU0 (yield_to)                   CPU1 (proxy_needs_return)
lock(&p->pi_lock)
curr =3D rq->donor  /* donor D */
                                  lock(&rq->__lock)
                                  proxy_reset_idle_donor(rq)
                                    rq_set_donor(rq, rq->idle)
                                  unlock(&rq->__lock)
double_rq_lock(rq, p_rq)
curr->sched_class->yield_to_task(rq, p)  <-- stale D with rq->donor =3D=3D =
idle

The class check passes against stale D, so yield_to() dispatches into D's
class with rq->donor =3D=3D rq->idle.  For fair tasks, yield_to_task_fair()=
 ->
yield_task_fair() -> update_deadline() -> __calc_delta() divides by
rq->idle->se.h_load.weight (0 on 64-bit), crashing the kernel; for
sched_ext with CONFIG_EXT_SUB_SCHED, yield_to_task_scx() hits a NULL
pointer dereference on scx_task_sched(rq->idle).  This is reachable from
KVM guests via kvm_vcpu_yield_to().

Loading curr =3D rq->donor inside the double_rq_lock() critical section
after the task_rq(p) !=3D p_rq retry check would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219015402.2067=
499-1-jstultz@google.com?part=3D1
