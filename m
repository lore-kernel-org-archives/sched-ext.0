Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001358;
	b=eYBQMvTrcIV+auU+kIV60hzPBFAr6kLkMkSJ/6uWz3m8hSpL08vtvee1/JefHookUS7T
	 xzrRYbigp58Ox5O4y4vqAkGTyBghLGnzB5sK9HMzNq9FKP9WEl3tM0Z8laU3sCLTlL7VM
	 MUct81Vs74rZD/5WqoDBrs6p9qNk4Y4FnZBfTCQr3rSaOLkzC6LVa5TJYHC24uniNhetU
	 v3ca2bddBsl5DzuiaqIz/hfGSJAAeiSkSctdgl3HPvE+enogxGF1FRckNYVBZpGpfuK0g
	 GZ+VGI4kkCzUXPg2LqklD/BMH3xy1XS80LGTCcnzu5RCsPdbhN97jr8UmGjwVR3VqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HpBrEO57LyBxNXQxS2btO0zV//kNh3F/RITASdo8fqY=;
	b=PxS/JPwSDItlFghI//oAfhDsLh7Sc0tGMT50aBJ5Dm/berebqZztIAjMl0XD0+KCed6t
	 b6sSDJrY4V9JKEGVfrkddKvD2DHOb4h9dkbpMfb5NhOZew7f+tn1Qw6BGIxdxjxs+FHF/
	 yxdKldXcxTJBpL5D2NC56HTW/iDO/bApI/FNwgenBD+nX/koxu5kZ+k/4UC2NtC5HiErZ
	 XjnEDnzwFBHPmp+9CYlAKVIXsFzgyroSCeMroLkZFZfZ1pGSF2cPBPlUCIMP5lTGa4Kfv
	 F455VRCCewJG0IeD6S1rizbS1ljviDgqy0WZCyVqXOifeZig8BpzQC0mYIttveXim9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=De2aylQI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E7F606A327
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 15:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=De2aylQI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 325411F01563;
	Fri, 11 Dec 2026 15:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001358;
	bh=HpBrEO57LyBxNXQxS2btO0zV//kNh3F/RITASdo8fqY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=De2aylQISGO6wgw4Y9CMveUpmEroxWwFAmwpjFyqC/xzr0iR2HDIwq1PXLPGDnWKk
	 YzPS6gTw8Mldwb1TIXaVztyrW7DX2d2/yiy7GJhALKfRtiZPgy35+hpoRqyYLARF45
	 aiaFOtQ3+ExCffJxIIlPvMhtrKT4vHEF7fp9gY17neNF7kNS7VQTBPZolNjMDTZvej
	 /fEuPwpN+RpDfeaBN/pyG5QN9SD6KCerk8SPUr/mC2qwrFKEdC0x9Fuf2U6Bcy/Cxj
	 iH4CoLTO/z95qN1FPC/o90gzpNq44boz198zOwwGb7JR+5TCYswDya1OPFpfiB6hKf
	 7CYyjVjxw2PaQ==
Message-ID: <sashiko-outbox-263768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/20 v4] sched/eevdf: Try to push short slice task on a
 better CPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-14-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-14-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 15:02:37 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] sched/fair: fair_push_task() lacks is_cpu_allowed() check after
  CPU selection
- [High] sched/fair: repeated fair_push_task() scans under rq lock
  without backoff
- [Medium] sched/fair: off-by-one loop bound in fair_push_tasks() skips
  waiting task
- [Medium] sched/fair: fair_push_tasks() breaks rq->cfs_tasks MRU order
  for load balance
- [Medium] sched/eevdf: higher-class preemption blocked in
  check_pushable_short_task()
- [Medium] sched/fair: check_pushable_short_task() omits
  normal_policy()/idle checks
- [Low] sched/fair: fair_push_task() triggers double rq clock update and
  warning
--

commit 8432a5af36176ef007048787d79a15692ae6e8aa
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/eevdf: Try to push short slice task on a better CPU

This commit implements check_pushable_short_task() and wires it into
fair_check_pushable_task() so eligible short-slice tasks can be pushed to
another CPU.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index cd29f0dc9be1c..94f43faefee6d 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10163,8 +10163,28 @@ static inline bool  __check_pushable_fair_task(s=
truct rq *rq, struct task_struct
>  	return true;
>  }
> =20
> +static inline bool check_pushable_short_task(struct rq *rq, struct task_=
struct *p)
> +{
> +	struct sched_entity *pse =3D &p->se;
> +	struct cfs_rq *cfs_rq =3D &rq->cfs;
> +
> +	if (cfs_rq->h_nr_runnable <=3D 1)
> +		return false;
> +
> +	if (!entity_eligible(cfs_rq, pse))
> +		return false;
> +
> +	if (pse->slice < cfs_rq_max_slice(cfs_rq))
> +		return true;
> +
> +	return false;
> +}

[Severity: Medium]
Can a short-slice fair task still be pushed when it is preempted by a
higher scheduling class?

When a single fair task is preempted by an RT or DL task,
put_prev_task_fair() clears cfs_rq->curr and calls
fair_queue_push_tasks(rq), but has_pushable_tasks() returns false because
cfs_rq->h_nr_runnable is 1.  Even with multiple equal-slice fair tasks
queued, cfs_rq_max_slice(cfs_rq) only considers fair entities, so
pse->slice < cfs_rq_max_slice(cfs_rq) is false and the task is left
waiting locally instead of being pushed.

[Severity: Medium]
Should check_pushable_short_task() filter out non-normal and idle-group
tasks with normal_policy(p->policy) and !se_is_idle(pse)?

Without those checks, a shorter-slice SCHED_BATCH, SCHED_IDLE, or
idle-cgroup task can be pushed to a busy CPU with a larger rq->min_slice.
wakeup_preempt_fair() then refuses to preempt the running SCHED_NORMAL
task while still shortening its protected slice via
update_protect_slice(), and on the next reschedule the low-weight task can
bounce back to the previous CPU.

[Severity: High]
Can pse->slice < cfs_rq_max_slice(cfs_rq) trigger repeated
select_task_rq_fair() scans under rq->__lock with IRQs disabled when no
better CPU is available?

set_next_task_fair() queues fair_push_tasks() on every pick and repick
whenever h_nr_runnable > 1, and __balance_callbacks() runs it inside
__schedule() while holding rq->__lock with IRQs disabled.  A single
longer-slice task in cfs_rq->tasks_timeline (including a non-running or
sched_delayed task) makes every shorter-slice eligible task pass
check_pushable_short_task().

Because fair_push_task() returns void when new_cpu =3D=3D prev_cpu,
fair_push_tasks() does not stop or back off and can run up to
SCHED_NR_PUSH_BREAK - 1 full select_task_rq_fair() scans per schedule
while holding rq->__lock and next_task->pi_lock, increasing lock hold
times and IRQ-off latency.  Gating has_pushable_tasks() on slice
heterogeneity and stopping after a failed push would avoid these repeated
scans.

> +
>  static bool fair_check_pushable_task(struct rq *rq, struct task_struct *=
p)
>  {
> +	if (check_pushable_short_task(rq, p))
> +		return true;
> +
>  	return false;
>  }

[Severity: High]
Now that fair_check_pushable_task() can return true, can fair_push_task()
migrate and activate a task on an inactive or offline CPU?

fair_push_task() calls select_task_rq_fair() directly and unconditionally
moves next_task to new_cpu without checking is_cpu_allowed(next_task,
new_cpu) or cpu_active(new_cpu):

kernel/sched/fair.c:fair_push_task() {
	...
	new_cpu =3D select_task_rq_fair(next_task, prev_cpu, 0);

	/* Task doesn't need to migrate */
	if (new_cpu =3D=3D prev_cpu)
		goto no_push;

	new_rq =3D cpu_rq(new_cpu);

	deactivate_task(rq, next_task, 0);
	set_task_cpu(next_task, new_cpu);
	...
}

During CPU hot-unplug, sched_cpu_deactivate() clears cpu_active, waits for
synchronize_rcu(), and marks the rq offline before cpuset_cpu_inactive()
rebuilds sched_domains and perf_domains.  Because
find_energy_efficient_cpu() masks against cpu_online_mask and
select_idle_sibling() does not check cpu_active(), select_task_rq_fair()
can still return the outgoing CPU (or an offline recent_used_cpu when both
share sd_llc_id =3D=3D -1), triggering WARN_ON_ONCE(!cpu_online(new_cpu)) in
set_task_cpu() or stranding the task on an offline runqueue.  Checking
is_cpu_allowed(next_task, new_cpu) before migrating would close this hole.

[Severity: Medium]
Is the loop bound in fair_push_tasks() off by one?

kernel/sched/fair.c:fair_push_tasks() {
	...
	int max_loop =3D min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BR=
EAK);

	while (!list_empty(tasks)) {
		if (--max_loop <=3D 0)
			return;

		p =3D list_first_entry(tasks, struct task_struct, se.group_node);
	...
}

Pre-decrementing max_loop against <=3D 0 runs only max_loop - 1 iterations.
In the common two-task case (h_nr_queued =3D=3D 2), set_next_task_fair() mo=
ves
rq->curr to the front of rq->cfs_tasks just before queuing
fair_push_tasks(), so the single iteration only inspects and rejects
rq->curr and returns without ever checking the waiting short-slice task.
Using max_loop-- <=3D 0 would visit all queued tasks up to
SCHED_NR_PUSH_BREAK.

[Severity: Medium]
Does fair_push_tasks() invert the MRU ordering of rq->cfs_tasks that load
balancing expects?

On every fair pick or repick with h_nr_runnable > 1, set_next_task_fair()
moves rq->curr to the front of rq->cfs_tasks and then queues
fair_push_tasks(), which pops tasks from the head and unconditionally
calls list_move_tail(&se->group_node, tasks) even for rq->curr and
rejected tasks.  Because detach_tasks() and detach_one_task() scan
rq->cfs_tasks from the tail expecting cache-cold tasks, moving rq->curr
and recently run tasks to the tail degrades load-balance cache locality.

[Severity: Low]
Does deactivate_task(rq, next_task, 0) in fair_push_task() trigger a
double rq clock update warning when WARN_DOUBLE_CLOCK is enabled?

__schedule() already calls update_rq_clock(rq) and sets RQCF_UPDATED
before __balance_callbacks() runs fair_push_tasks().  Calling
deactivate_task() without DEQUEUE_NOCLOCK (and reacquiring rq via
raw_spin_rq_lock() without clearing RQCF_UPDATED) causes dequeue_task() to
call update_rq_clock(rq) again and hit
WARN_ON_ONCE(rq->clock_update_flags & RQCF_UPDATED).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D13
