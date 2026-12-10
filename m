Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908769;
	b=t2yC4v1tLUUkUQsLnPeVWqYNVtjYm53POZY3e1WN6eIgjwjlwTGDZd79rqUGmxDzS+H7
	 8H0xdk7JL7OSnpduQd3hHC0wUy5Qf+b/UVzbUOXK4cwuiI2f8829UCeklTTZfr5tpl2Fa
	 1z5Ybs7jlL7/zEVeqo44aOWYNah6OzVxv6yCjiPp2jwB81xd4dsSEoEfSBfep7hb/zL8n
	 pPZ+7TwYPRdASmK9dj7Mo6VTF3K4nWpJU1vUZza66cKFI3pLTBARr2Wvs9AE2q23k8jdb
	 G/Lxq30CIBXvPz2+vy/nRiSWmksdj0haEqKCzgA9JM87s9dFk3oEOVh2JxkoFKd8HXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908769;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x5g2EZgrqm39wABU6K5Ih0fn2zsUba641KXeUAJ7NLQ=;
	b=X2Ol+XyaSBWVGe2l/iQkRJUmAZ1+Egg30DYbBBZSY9nQCd3UYMrIVHO3PHW+STmwWKtL
	 pSxPdpiL3S34/hulyNeuIl3gSTuAud5OxRIRgj52yuc7UQ/iI6KweYpGD6vI2JTpb/5Cc
	 DkqAbLcCVz7dc5kS50SWuNxYn2dof56aIbJVPFBNyyTpIN+/mYPGr75eVVhJNfvHkRcH/
	 owy3JaFe3YLuO0HrXHmJL0kkcODAsHHCTD9JXMtrbtDlGLLBq7C2kayOttRNV9D9xc/PK
	 juYbpRlv4zgX5gtBbt0KY4RJK0W3CVPdBA+3avogd1brxhcbnXS+0OBT3wIbLgv2fVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TovH34U1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78DC606A32F
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 13:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TovH34U1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE5A1F00A06;
	Thu, 10 Dec 2026 13:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908769;
	bh=x5g2EZgrqm39wABU6K5Ih0fn2zsUba641KXeUAJ7NLQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TovH34U1qZL4dqOGxlp9wYLTID8+edqiS90zsPIxUfEpjxWfSsfaooVxzIhJKra0e
	 jd3luM2W57yHq0SfoSUEhmRm5ZmpQeVWZiYGLo0ShvfLmqzYbv4613+YjisYyA/k7X
	 SWNrSxGRwVYPBurhKnL+zVq1FYMQDU1SRete83XtAnLlYYNURmkAC5IR590FxyonvC
	 OuHggpEWbba2pOqWbkPbqDmPliUE+xWJodu1pKXOFpkCMHf8SFdvUx0TcirOlwf2yf
	 uL05FpE/tPWVlYXMAO17tSkxBnVzo52ingjs1mra6Wl0mYrP2sJKbP7X7QtVRUOXI8
	 BDwq1cP88dD8Q==
Message-ID: <sashiko-outbox-261138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] sched_ext: Don't kill scheduler on cpuset/affinity race
Reply-To: sashiko-reviews@lists.linux.dev
To: "Feng Zhimin" <fengzhimin@bytedance.com>, sched-ext@lists.linux.dev
In-Reply-To: <20261210125529.3102359-1-fengzhimin@bytedance.com>
References: <20261210125529.3102359-1-fengzhimin@bytedance.com>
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
Date: Thu, 10 Dec 2026 13:19:29 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] sched_ext: removing scx_error() disables remote affinity and
  ISA enforcement
- [Medium] sched_ext: commit message and comment contradict locking and
  f3f08c3acfb8
- [Medium] sched_ext: GDSQ fallback never wakes idle src_rq in local DSQ
  dispatch
- [Medium] sched_ext: global_dsq fallback strands sub-sched tasks on
  capless CPUs
- [Low] sched_ext: Fixes tag cites 26176116d931 instead of introducing
  commit
--

commit 249c9eefb376d7d681b976b9b4847ed220e869de
Author: Feng Zhimin <fengzhimin@bytedance.com>

> sched_ext: Don't kill scheduler on cpuset/affinity race
>
> BPF schedulers pick a target CPU for SCX_DSQ_LOCAL[_ON] in ops.enqueue()
> while holding p->pi_lock, so no cpuset or affinity change can interpose at
> that point.  When the chosen CPU lives on a remote rq, however,
> direct_dispatch() defers the enqueue via ddsp_deferred_locals and releases
> both src_rq lock and p->pi_lock before schedule_deferred_locked().
>
> deferred_irq_workfn later dispatches the task through
> dispatch_to_local_dsq(), which calls release_dispatching_and_lock_task_rq=
().
> Between that helper clearing DISPATCHING and switching src_rq lock,
> __set_cpus_allowed_ptr() can race in, update p->cpus_ptr, and remove the
> CPU that the BPF scheduler committed to earlier.
>
> task_can_run_on_remote_rq() then consults the fresh p->cpus_ptr and, when
> enforce is true, calls scx_error() and kills the scheduler with
> exit_kind=3D1024.  This is overly aggressive: the callers (dispatch_to_
> local_dsq() and move_task_between_dsqs()) already carry
> SCX_ENQ_GDSQ_FALLBACK paths for exactly this class of races, and the same
> helper already degrades to a plain false return for the offline-rq branch
> and the migration-disabled race branch (see f3f08c3acfb8).  Treat the
> cpuset/affinity change race the same way - let the caller fall back to the
> global DSQ instead of aborting.

[Severity: Medium]
Is the race description in this commit message (and in the new comment in
task_can_run_on_remote_rq()) accurate?

direct_dispatch() calls schedule_deferred_locked(rq) while still holding the
rq lock (which schedule_deferred_locked() asserts) and does not touch
p->pi_lock, nor does ops.enqueue() always hold p->pi_lock (for example when
called from put_prev_task_scx()).

On the ddsp_deferred_locals path, direct_dispatch() clears ops_state to
SCX_OPSS_NONE rather than DISPATCHING, and process_ddsp_deferred_locals()
calls dispatch_to_local_dsq() with locked_rq =3D=3D src_rq so
release_dispatching_and_lock_task_rq() never drops or switches src_rq lock.
If __set_cpus_allowed_ptr() runs before deferred_irq_workfn locks rq,
do_set_cpus_allowed() dequeues the task under sched_change(DEQUEUE_SAVE),
and scx_dispatch_dequeue() unlinks it from ddsp_deferred_locals and clears
holding_cpu before p->cpus_ptr is updated.

Also, the migration-disabled check right above this hunk still calls
scx_error() when enforce is true; commit f3f08c3acfb8 ("sched_ext: Fix
incorrect assumption about migration disabled tasks in
task_can_run_on_remote_rq()") only replaced an unconditional
SCHED_WARN_ON(is_migration_disabled(p)) with that enforce-gated error.

> Fixes: 26176116d931 ("sched_ext: Count SCX_EV_DISPATCH_LOCAL_DSQ_OFFLINE =
in the right spot")
> Cc: <stable@vger.kernel.org>
> Cc: Tejun Heo <tj@kernel.org>
> Cc: David Vernet <void@manifault.com>
> Cc: Andrea Righi <arighi@nvidia.com>
> Cc: Changwoo Min <changwoo@igalia.com>
> Signed-off-by: Feng Zhimin <fengzhimin@bytedance.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  26176116d931 ("sched_ext:
Count SCX_EV_DISPATCH_LOCAL_DSQ_OFFLINE in the right spot") only renamed
trigger_error to enforce and moved SCX_EV_DISPATCH_LOCAL_DSQ_OFFLINE
counting.  The !task_allowed_on_cpu() scx_error() check in
task_can_run_on_remote_rq() was moved there by 0366017e0973 ("sched_ext: Use
task_can_run_on_remote_rq() test in dispatch_to_local_dsq()") and originally
added in dispatch_to_local_dsq() by f0e1a0643a59 ("sched_ext: Implement BPF
extensible scheduler class"), which also affects stable backport targeting.

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index 81018f6fa45c0..441e98858571e 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c
> @@ -2857,13 +2857,14 @@ static bool task_can_run_on_remote_rq(struct scx_=
sched *sch,
>  	/*
>  	 * We don't require the BPF scheduler to avoid dispatching to offline
>  	 * CPUs mostly for convenience but also because CPUs can go offline
> -	 * between scx_bpf_dsq_insert() calls and here. Trigger error iff the
> -	 * picked CPU is outside the allowed mask.
> +	 * between scx_bpf_dsq_insert() calls and here. Treat the cpuset/
> +	 * affinity change race analogously - the cpuset manager can shrink
> +	 * p->cpus_ptr between when the BPF scheduler picks @cpu inside
> +	 * ops.enqueue() and when deferred_irq_workfn dispatches from
> +	 * ddsp_deferred_locals.  Fall through to the caller's GDSQ fallback
> +	 * path rather than aborting the scheduler.
>  	 */
>  	if (!task_allowed_on_cpu(p, cpu)) {
> -		if (enforce)
> -			scx_error(sch, "SCX_DSQ_LOCAL[_ON] target CPU %d not allowed for %s[%=
d]",
> -				  cpu, p->comm, p->pid);
>  		return false;
>  	}

[Severity: Medium]
Should scx_error() be dropped unconditionally for all enforce=3Dtrue caller=
s?

Removing it disables enforcement of both p->cpus_ptr affinity and asymmetric
ISA compatibility (via task_cpu_possible() in task_allowed_on_cpu()) across
dispatch_to_local_dsq() and move_task_between_dsqs(), including race-free
paths like scx_bpf_dsq_move() where src_rq and src_dsq->lock are held and
nldsq_cursor_lost_task() already filters concurrent affinity changes.

Buggy BPF directives are now silently diverted to the contended per-node
global_dsq with SCX_ENQ_GDSQ_FALLBACK and no error or SCX_EV_* event-counter
visibility (unlike the !scx_rq_online(rq) branch below, which increments
SCX_EV_DISPATCH_LOCAL_DSQ_OFFLINE).  Real affinity races on paths like
ops.dispatch() or queued wakeups would be better handled directly rather
than turning off affinity and ISA enforcement globally.

[Severity: Medium]
Can falling back to global_dsq here strand a runnable task on an idle
src_rq?

When task_can_run_on_remote_rq() returns false, dispatch_to_local_dsq() sets
fallback =3D true, enqueues p onto find_global_dsq(sch, task_cpu(p)), and
skips resched_curr() because of the !fallback guard.  Since SCX_DSQ_GLOBAL
is not rq-owned, scx_dispatch_enqueue() also skips rq_owned_post_enq() and
wakes no CPU; move_task_between_dsqs() likewise redirects to global_dsq
without waking src_rq.

If p is restricted to an idle src_rq (for example, dispatched or moved to a
disallowed remote CPU by another CPU while src_rq is in NO_HZ_IDLE), no
other CPU can consume p from global_dsq.  p then sits stranded until an
unrelated interrupt wakes src_rq or the watchdog aborts the scheduler with
SCX_EXIT_ERROR_STALL.  Calling resched_curr(src_rq) when
sched_class_above(p->sched_class, src_rq->donor->sched_class) on the
SCX_ENQ_GDSQ_FALLBACK path would prevent that stall.

[Severity: Medium]
Under CONFIG_EXT_SUB_SCHED, can this global_dsq fallback strand a
sub-scheduler task when the sub-scheduler lacks SCX_CAP_BASE on all of the
task's remaining allowed CPUs?

Because scx_dispatch_enqueue() only calls scx_resolve_local_dsq() for
SCX_DSQ_LOCAL, falling back to SCX_DSQ_GLOBAL bypasses rescue.dsq and
reject_dsq resolution and calls task_leave_custody(), removing the task from
BPF custody.  For a sub-scheduler, scx_consume_global_dsq() is only entered
via scx_bpf_sub_dispatch() -> scx_dispatch_sched(), which returns false on
CPUs missing SCX_CAP_BASE, while remote CPUs that hold SCX_CAP_BASE skip the
task because !task_allowed_on_cpu().

For example, under SCX_OPS_ALLOW_QUEUED_WAKEUP, if ops.select_cpu() picks a
remote CPU where the sub-scheduler holds SCX_CAP_BASE and a concurrent
__set_cpus_allowed_ptr() shrinks p->cpus_ptr to a CPU without SCX_CAP_BASE
while p is TASK_WAKING, the task lands on global_dsq where no CPU can
consume it until check_rq_for_timeouts() aborts the sub-scheduler with
SCX_EXIT_ERROR_STALL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210125529.3102=
359-1-fengzhimin@bytedance.com?part=3D1
