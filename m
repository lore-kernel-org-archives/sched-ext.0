Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000816;
	b=wyiS4l1YMoG7RiZgNPjCgQyPCaNyjQPYJ0sJq3QKkPf2agGMQY7lTe62kZIBI34jO4Xu
	 Js//2nEFtpFlfQaQJdEXihzCsggRi6kpBvP0X6Zq7SUf+a2MhqiQbcHS/8J7mUbvudXhE
	 ufWo4OND5jzcaNsRUTHkl63tfn4FX+jNCPxy+0RwVyd7VgVbUYiy8m10pj0TbZrlXPQib
	 sD9kSvJK9O5uYASOE9jw3FekM//2Cl/SMgIgD6KXpZfitJt2+5Sw3MQuCiSK9CzKVlCmF
	 CjJ9aTj5rS1ntjBy/j0ytba5qm1Ywdw4SrHTtWbvU0HgTS92qKjEJUpaPSl8MtX2D4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nhVx8CWLmSuqZjeuE6bphmWiU+aw9EQd9tPOoKXOWUA=;
	b=c2onQu8Bn92yr6U2JEjLGp89UNbnKm81URgWu2MdJGFPGnRPWo+c+FYkOmE+5KxWrAqO
	 OrBgNmlgRVTkVCPWHTg5VaeNxCnJ5KwKDWqQjSSr85D3pMrEjDGx7qEsTFjGkMtttPEh5
	 6J2FCpPTYVSxawQYjVnfxaraKSxmIj1ni5kghqyY9h3tkmEY0LBG+RsXZROYjHAToghTe
	 lRLl8M/lOCt360hPm8R4xLPP8JF2MwSgnhY65ikbGXZPNWx6HkCaD2HwuuhLGbAEuOzP+
	 qfj7mwkJtb6ku4d08bwmRrSpa+H8+t5Bzqv5b67x800Kx1nP1KtgFop0t8jDlOQFtfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4dW3UCG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED57606A32E
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4dW3UCG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A6C81F01563;
	Fri, 11 Dec 2026 14:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000816;
	bh=nhVx8CWLmSuqZjeuE6bphmWiU+aw9EQd9tPOoKXOWUA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=D4dW3UCGYUdhdNC4ugnLEotsuWTyTuZGdBVSF10J2kMkzzpXZdOZM/2tY1Bsf1L8A
	 o1LbrMxlmak7b8uFrm9fAdTdSSDfFFF7iMY2JD0oCzGYjuiryuzBWAqGFcKT+xYYig
	 aVdFu2bXQG38m20fHAa6hP3u71eNc+KpRItanHMgr2BmVtk9uKXBpl7w9K8NJ5NkFh
	 P41DhMsg2AuO+trtAwLinkxIpc/QG16L0bbfytI5KrAUPLMERQNbJOJkK58Xqvp28R
	 VfqhHgnGti/+HMFEWkB6PJn2DSihijxE+H0twhWtDAtn13SqHWkw3Sm9ruSE7msiKm
	 zdjo+1Q/q3G4Q==
Message-ID: <sashiko-outbox-263739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-12-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-12-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 14:53:35 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] sched/fair: fair_push_task() lacks is_cpu_allowed() check on
  target CPU
- [Medium] sched/fair: off-by-one --max_loop <=3D 0 skips pushable tasks
  in fair_push_tasks()
- [Medium] sched/fair: fair_push_tasks() inverts rq->cfs_tasks MRU order
  via head-to-tail scan
- [Medium] sched/fair: has_pushable_tasks() blocks pushing sole
  preempted fair task
- [Medium] sched/fair: missing Clang context analysis annotations in
  fair push path
- [Medium] sched/fair: __dequeue_task() bumps cfs_rq->idle_seq on
  DEQUEUE_SAVE
- [Medium] sched/fair: unconditional fair_queue_push_tasks() on
  non-pushable runqueues
--

commit 67ec933a4e55cee63ef85373c9a0384bb768a1e5
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/fair: Add push task mechanism for fair

This commit adds a push task mechanism to the fair scheduler using a
balance callback queued from set_next_task_fair() and
put_prev_task_fair(), along with the PUSH_FAIR sched_feature.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 00cc24580325d..3705712312dc9 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10137,6 +10137,130 @@ static int find_energy_efficient_cpu(struct tas=
k_struct *p, int prev_cpu)

[ ... ]

> +static inline int has_pushable_tasks(struct rq *rq)
> +{
> +	struct cfs_rq *cfs_rq =3D &rq->cfs;
> +
> +	return (cfs_rq->h_nr_runnable > 1);
> +}

[Severity: Medium]
Should has_pushable_tasks() allow h_nr_runnable =3D=3D 1 when a non-fair
class preempts the sole runnable fair task?

put_prev_task_fair() clears cfs_rq->curr and calls fair_queue_push_tasks()
when switching to a non-fair scheduling class, but requiring
h_nr_runnable > 1 suppresses the push when only one fair task is runnable,
leaving it waiting for periodic load balancing.

[ ... ]

> +	new_cpu =3D select_task_rq_fair(next_task, prev_cpu, 0);
> +
> +	/* Task doesn't need to migrate */
> +	if (new_cpu =3D=3D prev_cpu)
> +		goto skip_push;
> +
> +	update_rq_clock(cur_rq);
> +	cur_rq =3D move_queued_task(cur_rq, &rf, next_task, new_cpu);

[Severity: High]
Can fair_push_task() migrate next_task onto an inactive or offlined CPU
during CPU hotplug?

select_task_rq_fair() relies on its caller (normally select_task_rq()) to
enforce is_cpu_allowed().  find_energy_efficient_cpu() masks against
cpu_online_mask rather than cpu_active_mask, and select_idle_sibling()
does not check cpu_active().  Once sched_cpu_deactivate() clears
cpu_active and evacuates the CPU before tearing down domains, that CPU
looks idle and can be chosen here, migrating a task onto an offline
runqueue or bypassing CONFIG_PREFERRED_CPU constraints.

Checking is_cpu_allowed(next_task, new_cpu) before calling
move_queued_task() avoids this.

[ ... ]

> +static void fair_push_tasks(struct rq *rq)
> +{
> +	struct list_head *tasks =3D &rq->cfs_tasks;
> +	struct sched_entity *se;
> +	struct task_struct *p;
> +	int max_loop =3D min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH=
_BREAK);
> +
> +	while (!list_empty(tasks)) {
> +		if (--max_loop <=3D 0)
> +			return;

[Severity: Medium]
Is --max_loop <=3D 0 off by one?

With pre-decrement and <=3D 0, the loop runs only max_loop - 1 iterations.
In the common two-task case (h_nr_queued =3D=3D 2), set_next_task_fair() has
just moved rq->curr to the front of rq->cfs_tasks, so the single
iteration rejects rq->curr and returns without ever inspecting the waiting
task (and runs 0 iterations when h_nr_queued =3D=3D 1, or 7 instead of
SCHED_NR_PUSH_BREAK).  Using max_loop-- <=3D 0 or --max_loop < 0 fixes the
iteration count.

> +		p =3D list_first_entry(tasks, struct task_struct, se.group_node);
> +
> +		se =3D &p->se;
> +		list_move_tail(&se->group_node, tasks);

[Severity: Medium]
Does scanning from list_first_entry() and moving tasks with
list_move_tail() invert the MRU ordering of rq->cfs_tasks?

set_next_task_fair() moves rq->curr to the head of rq->cfs_tasks so
cache-cold tasks drift to the tail, where detach_tasks() and
detach_one_task() scan first.  Rotating from head to tail moves rq->curr
and recently run tasks to the tail on every busy pick/repick, increasing
running and cache-hot migration rejections under src_rq->__lock.  Scanning
from list_last_entry() and rotating skipped entries to the head with
list_move() preserves the ordering.

> +		if (!__check_pushable_fair_task(rq, p))
> +			continue;
> +
> +		if (!fair_check_pushable_task(rq, p))
> +			continue;
> +
> +		fair_push_task(rq, p);
> +	}
> +}

[Severity: Medium]
As reported by Shrikanth Hegde on v2 [1], does this break Clang context
analysis (CONFIG_WARN_CONTEXT_ANALYSIS=3Dy, enabled for core.o and fair.o)?

fair_push_tasks() calls fair_push_task(), which requires __rq_lockp(rq),
without annotating fair_push_tasks() with __must_hold(__rq_lockp(rq)) or
lockdep_assert_rq_held(rq).  In addition, fair_push_task() conditionally
reassigns cur_rq across move_queued_task() without
context_unsafe_alias(cur_rq) before task_rq_unlock(), and the
move_queued_task() declaration in kernel/sched/sched.h omits
__must_hold(__rq_lockp(rq)).  (The latter two are removed later by commit
"sched/fair: Optimize push task mechanism for fair", though they break
bisectability, while the missing annotation on fair_push_tasks() remains.)

> +static DEFINE_PER_CPU(struct balance_callback, fair_push_head);
> +
> +static inline void fair_queue_push_tasks(struct rq *rq)
> +{
> +	if (!sched_feat(PUSH_FAIR) || !has_pushable_tasks(rq))
> +		return;
> +
> +	queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push=
_tasks);
> +}

[Severity: Medium]
Does queueing fair_push_tasks() whenever h_nr_runnable > 1 add
unnecessary overhead to the __schedule() hot path on symmetric systems?

With PUSH_FAIR enabled by default, every busy fair switch and repick in
set_next_task_fair() installs a balance callback, bypassing the
likely(!head) fast path in __splice_balance_callbacks() and running an
indirect callback under rq->__lock with IRQs disabled that walks and
dirties up to 7 rq->cfs_tasks entries.  Even after the follow-up commits
populate fair_check_pushable_task(), symmetric SMP workloads using the
default slice pay this cost on every switch for no benefit.

Gating has_pushable_tasks() on O(1) runqueue-level checks (such as
cfs_rq_min_slice(cfs_rq) < cfs_rq_max_slice(cfs_rq) or
sched_asym_cpucap_active()) would avoid queueing the callback when no task
can be pushable.

[Severity: Medium]
As reported by Kayra Cizmeci on v2 [2], in __dequeue_task() (from earlier
commit "sched/eevdf: Reset lag at wakeup when prev CPU has been idle"),
should the cfs_rq->idle_seq increment skip DEQUEUE_SAVE?

kernel/sched/fair.c:__dequeue_task() {
    ...
	sub_nr_running(rq, 1);

	if (!rq->nr_running)
		WRITE_ONCE(cfs_rq->idle_seq, cfs_rq->idle_seq + 1);
    ...
}

Callers using scoped_guard(sched_change, p, DEQUEUE_SAVE) temporarily
dequeue and immediately re-enqueue the sole runnable task under
rq->__lock without the CPU ever going idle.  Incrementing idle_seq there
causes sleeping tasks waking on that CPU to falsely lose their EEVDF
virtual lag in clear_entity_local_lag().

[1] https://lore.kernel.org/r/a18e6fe1-e14e-46be-9779-3704ab8625a0@linux.ib=
m.com
[2] https://lore.kernel.org/r/20261004173032.18867-1-kayracizmeci@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D11
