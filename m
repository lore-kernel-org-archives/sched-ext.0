Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001228;
	b=IJT3zqVKHhulcwj4gez5YIVyr4cjuC1nTAayRYdaqr3q2wYNOpvi3N7OIseqTVwCAs6X
	 aUzPejuJW/88fY8HPUFhZccDF0OMUTGzj9FAqlyPkMtdqWTi1auFeuTErp51i3FeZp3n1
	 uKJC/QUPdlRA84uVDIIuUtDEy/a7YWci1nrGtd1c4m9bJhicHWq3zKrt5ld2HMI0amXKj
	 ZWiqeaRsOXkMQvN+GcDUcCc4Rd+QsTq6tb3cbp6o+dgHV9feMfZHbpaU7JCBMPJoq3q9N
	 txayyr9qyBKmG8OmgSiVCsadeHokLDoRx5+qO8Df7h+r//XiyhUnsIDevI9lVJtwrzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=usF6jmgdKXQJs9bXD3+WTiENTphHm+2Gw851i325BkY=;
	b=sON0Eriys8u+AmLr8eXTQKCOJj3pFDLCRFpSEgCycjE92zU+yCWz4+XT2myoyJCExo/h
	 lLZHuTRE2NfL09C+otB2G/GC5p1XXTsDcXuivU1U6iFeCspyH5IJFVeYjt+Rt4IasOJq9
	 3lgjJPcNcqCUU3RL4Ky7hkiF/JbJsaidIz4COS2CFZLUiWWvpWJj9JmEpDVsx0gwF+KFd
	 aCIUDeIVBVBzn649zNY05FH0ifiBme7xZ0iY9Xub3/E7RjqaTHLPoj1St7e1c8JCVsBki
	 Kp3oRJfJQ8QfMEeuVMdYUL6sAiMPEU5Spsm2o6jpe0iCQGrMvEqmdpI3/vs0e+p9dyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQ5xH9II;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C54606A327
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 15:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQ5xH9II
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5561F01566;
	Fri, 11 Dec 2026 15:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001228;
	bh=usF6jmgdKXQJs9bXD3+WTiENTphHm+2Gw851i325BkY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GQ5xH9II/F4wjPPxcwjQDEwyYkCjWoyYQYGNqUveV9xMb9t1ZzfwFTWZxg50f7Zv9
	 ln1ZOweFctTAKs/s7S6Osmj4gV2VovKjUJWR3s8ArjxCgjNvxw6QfSmpaoOceJvniF
	 LZKsBTmzIY8mFYuAug0aO2h/iVcldmkhEcDSEQOU8RjjE4BnvyWTsW+21w9wwxdJWi
	 sHUqBCTBQsqtOI5QVxrRxruEhBo3mdXHDTRsyCR9U8Mk2Juuh2P8R+mc5X24R5aYGa
	 Ey4NsuBOgp+uenRla7+JIh0SqogdXiaCPDiOnNWzCg2c7q4Ddchty0TsMQsoSt1WGF
	 zNRp9PMvf2fFg==
Message-ID: <sashiko-outbox-263760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/20 v4] sched/fair: Optimize push task mechanism for
 fair
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-13-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-13-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 15:00:27 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] sched/fair: missing cpu_active/is_cpu_allowed check in
  fair_push_task()
- [Medium] sched/fair: unpinned rq clock update and raw unlock in
  fair_push_task()
- [Medium] sched/fair: fair_push_task() holds next_task->pi_lock across
  rq relock
- [Medium] sched/fair: missing __must_hold() on fair_push_tasks() breaks
  context analysis
- [Medium] sched/fair: off-by-one loop bound and MRU inversion in
  fair_push_tasks()
--

commit 91e6d0d8a9d19ad8d273414dfb1c2cbb08b08458
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/fair: Optimize push task mechanism for fair

This patch changes fair_push_task() to try-lock next_task->pi_lock while
holding the local rq lock instead of dropping the rq lock and calling
task_rq_lock().  It also inlines the migration steps previously done by
move_queued_task() and makes move_queued_task() static.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 3705712312dc9..cd29f0dc9be1c 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10187,40 +10187,43 @@ static void fair_push_task(struct rq *rq, struc=
t task_struct *next_task)

[ ... ]

>  	new_cpu =3D select_task_rq_fair(next_task, prev_cpu, 0);
> =20
>  	/* Task doesn't need to migrate */
>  	if (new_cpu =3D=3D prev_cpu)
> -		goto skip_push;
> +		goto no_push;
> +
> +	new_rq =3D cpu_rq(new_cpu);

[Severity: High]
Can select_task_rq_fair() return an inactive or dying CPU here?

Unlike select_task_rq(), fair_push_task() does not check
is_cpu_allowed(next_task, new_cpu) or cpu_active(new_cpu) before migrating.
During CPU hot-unplug, sched_cpu_deactivate() clears cpu_active and takes
the rq offline before cpuset_update_active_cpus() asynchronously rebuilds
sched_domains.  Because find_energy_efficient_cpu() masks with
cpu_online_mask and select_idle_sibling() scans sched_domain_span(sd)
without checking cpu_active(), select_task_rq_fair() can still pick the
outgoing CPU.

Pushing next_task onto that runqueue triggers the "Dying CPU not properly
vacated!" warning in sched_cpu_dying() (or WARN_ON_ONCE(!cpu_online(new_cpu=
))
in set_task_cpu()) and can strand the task on an offline CPU.  Checking
is_cpu_allowed(next_task, new_cpu) or cpu_active(new_cpu) before migrating
would avoid this.

> -	update_rq_clock(cur_rq);
> -	cur_rq =3D move_queued_task(cur_rq, &rf, next_task, new_cpu);
> +	deactivate_task(rq, next_task, 0);
> +	set_task_cpu(next_task, new_cpu);
> +	raw_spin_rq_unlock(rq);

[Severity: Medium]
Does calling deactivate_task() without DEQUEUE_NOCLOCK and unlocking with
raw_spin_rq_unlock() violate rq clock update and sched_ext clock invariants?

Callers of do_balance_callbacks() such as __schedule() -> finish_lock_switc=
h()
enter with RQCF_UPDATED still set on rq->clock_update_flags, and
fair_push_task() also reacquires rq with raw_spin_rq_lock() without clearing
it.  Passing 0 to deactivate_task() causes dequeue_task() to call
update_rq_clock(rq) again, triggering WARN_ON_ONCE(rq->clock_update_flags &
RQCF_UPDATED) when SCHED_FEAT(WARN_DOUBLE_CLOCK) is enabled.

In addition, update_rq_clock() sets SCX_RQ_CLK_VALID via
scx_rq_clock_update(), which is only cleared by rq_unpin_lock().  Unlocking
with raw_spin_rq_unlock() leaves SCX_RQ_CLK_VALID set after the rq lock is
dropped, so __scx_bpf_now() in partial sched_ext mode returns a stale cached
rq->scx.clock.  Pinning rq with rq_pin_lock(rq, &rf) before deactivate_task=
()
and unlocking with rq_unlock(rq, &rf) would clear both flags properly.

> -skip_push:
> -	task_rq_unlock(cur_rq, next_task, &rf);
> +	rq_lock(new_rq, &rf);
> +	WARN_ON_ONCE(task_cpu(next_task) !=3D new_cpu);
> +	activate_task(new_rq, next_task, 0);
> +	wakeup_preempt(new_rq, next_task, 0);
> +	rq_unlock(new_rq, &rf);
> =20
> -	/* Restore rq state */
> +	/* Restore rq lock state */
>  	raw_spin_rq_lock(rq);
> -	put_task_struct(next_task);
> +
> +no_push:
> +	raw_spin_unlock(&next_task->pi_lock);

[Severity: Medium]
Why is next_task->pi_lock still held across raw_spin_rq_lock(rq)?

Once new_rq is unlocked, next_task is never accessed again.  Keeping
pi_lock held while spinning to reacquire the old CPU's runqueue lock stalls
concurrent wakeups or task_rq_lock() callers on next_task unnecessarily;
releasing pi_lock right after rq_unlock(new_rq, &rf) avoids that coupling.

>  }
> =20
>  #define SCHED_NR_PUSH_BREAK 8

[Severity: Medium]
As reported by Shrikanth Hegde on v2 [1], does fair_push_tasks() need a
__must_hold(__rq_lockp(rq)) annotation?

fair_push_task() requires __rq_lockp(rq) to be held and
kernel/sched/Makefile enables Clang context analysis for fair.o, so calling
fair_push_task() from fair_push_tasks() without __must_hold(__rq_lockp(rq))
or lockdep_assert_rq_held(rq) fails -Wthread-safety-analysis builds under
CONFIG_WARN_CONTEXT_ANALYSIS=3Dy.

[Severity: Medium]
Is there an off-by-one loop bound and an MRU ordering inversion in
fair_push_tasks()?

kernel/sched/fair.c:fair_push_tasks() {
	int max_loop =3D min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BR=
EAK);

	while (!list_empty(tasks)) {
		if (--max_loop <=3D 0)
			return;

		p =3D list_first_entry(tasks, struct task_struct, se.group_node);

		se =3D &p->se;
		list_move_tail(&se->group_node, tasks);
	...
}

Because --max_loop <=3D 0 runs at most max_loop - 1 iterations and
set_next_task_fair() moves rq->curr to the head of rq->cfs_tasks right
before queuing fair_push_tasks(), the common case of h_nr_queued =3D=3D 2 s=
pends
its only iteration on rq->curr and returns without checking the waiting tas=
k.

Rotating rq->curr with list_move_tail() also moves the running task from the
head to the tail of rq->cfs_tasks, inverting the MRU-at-head order that
detach_tasks() expects when scanning from the tail via list_last_entry().

[1] https://lore.kernel.org/r/4976fcef-29ec-43fd-8655-32874720ee73@linux.ib=
m.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D12
