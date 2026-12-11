Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001701;
	b=vHSH+wsCuxHJlQakEuj8wh7jNZ0FwIXy8j8urTV30IiIvqDOcUWq/xCiJVLkKvzaTxPw
	 URC8GGz70jLTNV3EXDiyWz9tpRpSyYdYlRnVKa1q+PzAgoWG1hp/qSxaqh7jyt2YXTdMc
	 dKeOYHoi/ZTgLkJkS3L4oQRoP9npMpj5DZX1F9YFGeIq64XPvZEGLw2oiet0R4OotmC+h
	 XbA2zAXW8Fsqb07uJshwKxWGhXNmtrDXtHqeVM8KccdD1Av4Y6WgXBvtYLqW9CmOdCpNP
	 tadANy7zPycEk4L59ZBMUhEseGcnRjGZWkjUo31yST10wuAUibZeImlA6FFxTXUoZEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pVFbHlGx7RpxbtiRO9c0aC+kPpB4Rsjhhq/IQuzvzGU=;
	b=euXVb16TD5bEAMUMM+uVaNSLoqqmAE/gxDHLTxVSSbaJtxYPp+iK3+vVlUHhsly/K/Vm
	 /znd/IYNHN3vW8kd27eI4aWa5/GPmkniSA1aocYEfEfHcgeHkHNCqDN4ZJFhsnYoKVDvB
	 Ex4BYz2j4vf00Hl60VzlIaA0KFXJgqiamgVij4br8pqLEkxXrbW6v2LYF+u5gi1js+N5o
	 gcRI5lFHRf7KW7v5Z6F2XPmMKgcF3BeZWena+FFhBt9HoCcvmT6sL38tvFGWJ7GHBTuuC
	 HAWcQM2qvu81ySVAX4KeIf0yANXGSrAaZPz9vdocIJNS9AcfWEGWX3PVzIEaT4EWgCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiyeKQOo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3815F606A31A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 15:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiyeKQOo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1A501F01562;
	Fri, 11 Dec 2026 15:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001700;
	bh=pVFbHlGx7RpxbtiRO9c0aC+kPpB4Rsjhhq/IQuzvzGU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OiyeKQOoue74hemg2pzNFcK7tWCBeVdSn30/8Ma9bd48+S8jrC55gWkuMDyz2pN/w
	 k0tpQmxtWW1isKj0eKyAyPQFSvsQzVBJmVNVA1CfuMlZjZHQhCIX026zxYI6dZoxsG
	 Kizgsvvx9WFDIe6NWFdHI6XAv50qidSrgL4aeecP1ijhomIFbnZSx/xZ6Bs8scwMjM
	 bwtcz1ogn9GHjNMfmMlpcjPOUDgzZ18ulZVmQTy7up2A4g74Vt9D04fERPVFdwfaDx
	 boVYYPXjklT694CZO9Hk+FwjXMxylnDyynwwGFUgv+Sx0kq2l6G0Z4dbEIeeYcFNQR
	 Ar+mHo3lS1bGw==
Message-ID: <sashiko-outbox-263781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/20 v4] sched/eevdf: Try to push misfit task on a
 better CPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-17-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-17-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 15:08:18 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] sched/fair: tick_push_task() bounces misfit tasks on
  equal-capacity CPUs
- [High] sched/fair: fair_push_task() lacks
  cpu_active()/is_cpu_allowed() check
- [Medium] sched/fair: has_pushable_tasks() blocks pushing lone
  preempted misfit task
- [Medium] sched/fair: off-by-one loop bound in fair_push_tasks() skips
  preempted task
- [Medium] sched/fair: tick_push_task() active balance can migrate
  delayed task
- [Medium] sched/fair: unthrottled misfit push scans in
  fair_push_tasks/tick_push_task
- [Low] sched/fair: fair_push_task() triggers WARN_DOUBLE_CLOCK on
  deactivate
--

commit f8250e0f0c365806b5f0ae78ca103a3ef26a9550
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/eevdf: Try to push misfit task on a better CPU

This commit adds check_pushable_misfit_task() and hooks it into
fair_check_pushable_task() so misfit fair tasks on non-maximum-capacity
CPUs are considered pushable on asymmetric CPU capacity systems.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 9599645b8cb5d..1272226c7c3ed 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10180,11 +10180,28 @@ static inline bool check_pushable_short_task(st=
ruct rq *rq, struct task_struct *
>  	return false;
>  }
> =20
> +static inline bool check_pushable_misfit_task(struct rq *rq, struct task=
_struct *p)
> +{
> +	int cpu =3D cpu_of(rq);
> +
> +	if (!sched_asym_cpucap_active())
> +		return false;
> +
> +	if (arch_scale_cpu_capacity(cpu) !=3D p->max_allowed_capacity &&
> +	    !task_fits_cpu(p, cpu))
> +		return true;
> +
> +	return false;
> +}

[Severity: High]
Can activating tick_push_task() for lone misfit tasks cause active-balance
ping-pong across equal-capacity CPUs?

Before this patch, fair_check_pushable_task() only called
check_pushable_short_task(), which returns false when h_nr_runnable <=3D 1,
so tick_push_task() never triggered.  With check_pushable_misfit_task(),
any lone misfit task on a lower-capacity CPU invokes
select_task_rq_fair() on every tick.

When higher-capacity CPUs are busy (so EAS is inactive or overutilized),
select_idle_capacity() breaks ties among equally misfit idle CPUs using
raw capacity_of() with no hysteresis.  Because the running CPU absorbs
timer ticks and IRQs, its capacity_of() is routinely slightly lower than
an idle equal-capacity sibling, and on 3-tier asymmetric SMT systems an
idle little core beats a mid-capacity core with a busy SMT sibling.

tick_push_task() only checks "new_cpu =3D=3D cpu" before queueing
active_load_balance_cpu_stop(), without verifying that new_cpu fits the
task or has meaningfully greater capacity as update_sd_pick_busiest()
does.  This bounces the task across equal-capacity CPUs on every tick,
thrashing its caches and causing task_tick_fair() to skip
update_misfit_status() and check_update_overutilized_status() on those
ticks.

[Severity: Medium]
When a lone running misfit task shares rq->cfs_tasks with a
delayed-dequeued sleeping task, can tick_push_task() migrate the sleeping
task instead of the misfit task?

tick_push_task() allows delayed-dequeued tasks via
"(rq->nr_running - cfs_h_nr_delayed(rq)) !=3D 1" and queues
active_load_balance_cpu_stop() without specifying which task to move.
Because set_next_task_fair() moves the running misfit task to the head of
rq->cfs_tasks, the delayed-dequeued task sits toward the tail.

__active_load_balance_cpu_stop() leaves env.migration_type at 0
(migrate_load), so detach_one_task() scans from tail to head and
can_migrate_task() accepts the delayed-dequeued task.  The sleeping task
is migrated while the running misfit task stays on the lower-capacity CPU,
and task_tick_fair() has already skipped update_misfit_status() and
check_update_overutilized_status() for that tick.

[Severity: Medium]
Does checking every misfit task without rate limiting or backoff introduce
excessive select_task_rq_fair() scans under rq->__lock with IRQs disabled?

fair_push_tasks() loops up to SCHED_NR_PUSH_BREAK - 1 times per context
switch and does not stop when select_task_rq_fair() fails to find a better
CPU.  On EAS systems, a task that is misfit due to uclamp_min keeps
cpu_overutilized() false because cpu_overutilized() passes uclamp_min =3D 0,
so is_rd_overutilized() stays false while !task_fits_cpu() remains true.

In that case, every tick in tick_push_task() and up to seven times per
context switch in fair_push_tasks() runs a full find_energy_efficient_cpu()
scan across all performance domains and online CPUs with IRQs off.  When
queued from put_prev_task_fair(), those scans run in finish_lock_switch()
before a newly scheduled RT or SCHED_DEADLINE task can execute.

>  static bool fair_check_pushable_task(struct rq *rq, struct task_struct *=
p)
>  {
>  	if (check_pushable_short_task(rq, p))
>  		return true;
> =20
> +	if (check_pushable_misfit_task(rq, p))
> +		return true;
> +
>  	return false;
>  }

[Severity: High]
Can fair_push_task() migrate a misfit task onto a CPU that is already
deactivated and offline during CPU hotplug?

fair_push_task() calls select_task_rq_fair(next_task, prev_cpu, 0)
directly and migrates next_task whenever new_cpu !=3D prev_cpu, without
checking is_cpu_allowed(next_task, new_cpu) or cpu_active(new_cpu).
Neither find_energy_efficient_cpu() (which masks against cpu_online_mask)
nor select_idle_capacity() filters out !cpu_active() CPUs.

CPU0 (hotplug offline)            CPU1 (fair_push_task)
sched_cpu_deactivate(cpu)
  set_cpu_active(cpu, false)
  synchronize_rcu()
  sched_set_rq_offline(rq, cpu)
                                  select_task_rq_fair() -> cpu
                                  activate_task(cpu_rq(cpu), p, 0)
                                    <-- enqueued on offline rq
  cpuset_cpu_inactive(cpu)

Because sched_set_rq_offline() runs before cpuset_cpu_inactive() rebuilds
sched and perf domains, the idle outgoing CPU can still be selected.
Enqueuing a task onto it violates hotplug evacuation and can trigger the
WARN("Dying CPU not properly vacated!") check in sched_cpu_dying().

[Severity: Medium]
Does has_pushable_tasks() prevent pushing a lone misfit fair task when it
is preempted by a higher scheduling class?

When fair is preempted by RT, DL, or stop, put_prev_task_fair() calls
fair_queue_push_tasks(rq), which returns early if !has_pushable_tasks(rq).
Because has_pushable_tasks() requires cfs_rq->h_nr_runnable > 1, a single
runnable misfit task never queues fair_push_tasks() and stays on the
preempted CPU until periodic load balancing runs.

[Severity: Medium]
Does the off-by-one loop condition in fair_push_tasks() skip the preempted
misfit task in the two-task fair preemption case?

kernel/sched/fair.c:fair_push_tasks() {
    ...
	int max_loop =3D min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BR=
EAK);

	while (!list_empty(tasks)) {
		if (--max_loop <=3D 0)
			return;
    ...
}

Pre-decrementing with <=3D 0 runs only max_loop - 1 iterations.  When two
fair tasks are queued, set_next_task_fair() places the newly running curr
at the head of rq->cfs_tasks before queueing fair_push_tasks(), so the
sole iteration pops curr, rotates it to the tail (breaking MRU order),
skips it as current, and returns without checking the preempted task.
Changing the check to "max_loop-- <=3D 0" avoids skipping the last task (and
avoids zero iterations when h_nr_queued =3D=3D 1).

[Severity: Low]
Will fair_push_task() trigger WARN_DOUBLE_CLOCK when pushing a misfit
task?

fair_push_tasks() runs as a balance callback after __schedule() has set
RQCF_UPDATED on rq.  fair_push_task() calls deactivate_task(rq, next_task,
0) without DEQUEUE_NOCLOCK, updating rq's clock a second time, and later
re-acquires rq via raw_spin_rq_lock(rq) without clearing RQCF_UPDATED, so
a second push in the same loop hits the same warning when
WARN_DOUBLE_CLOCK is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D16
