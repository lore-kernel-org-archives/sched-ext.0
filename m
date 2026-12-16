Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401472;
	b=oxIG1j0MYk+UoKUO//ikz/dFUDEeBZDWZHhOwqOzNodo9FisHkH7XEELrxBrw7GACsRw
	 SsH7v0csW0i3Qmm00xUqO79BzKM8zZBBJmFIDDqLeQa0ZipB4Xr3G/ey+uxJI4LOEh55i
	 c3vCfB/Q1xWvYxhGCWSysgIA8xNfKhkGrvrLlhOx330UtoQ/z8qmgiqwz7DwAkZa+MTsO
	 9x3G4ZJx+l5OMglbXf7NAW81ikYx7bbVxGQ+4zVfEWUebV0oU4I6toZ89jL1JdwKJgA2z
	 1A9YPL2nv8A6xJU+7CDNoyxANwIfysHm8KUQyM2+BLTISTWU1criDiM5znHHCYw2PtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZkEjTu1Q+jlzw3zU+DZabdTDO7hUHIxeUs/Y5FRzAB4=;
	b=jHe/b1U5LrYfQ+sq95JJ0HVLswn4KF+Rxpq6x1U54H0FIM3ra6PnbIXYuXpgIoJKN2di
	 NmhlxuLJh/M92G0z58xdKCXuztb5icVtfbuOwJwmFVb1Hy5HQJQt0XB4J7hhCKC0drMk9
	 rLK2dHgI8lPOBA8rt6laRVWTSb5taFQrvp0/KjEg1yzsxsI+T/87b/uCALl62bXyFSIFE
	 tK7pz9mpCpa4e8jBQLHsm7w15GKfBxra9ZBoS669mT2C+WNVO1efCBmsG+vWxW1+c+BPB
	 9ddHt2SdB0lgP2uenfl8ksnQZjXOIJvWbTHGECIh8H7Iz5MRgc+Irf0FWiiLvCIy1hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6rpFJCy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C39A606A31D
	for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 06:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6rpFJCy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1502A1F00936;
	Wed, 16 Dec 2026 06:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797401472;
	bh=ZkEjTu1Q+jlzw3zU+DZabdTDO7hUHIxeUs/Y5FRzAB4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=H6rpFJCyDcTnV9s/oDpgzCtGJ2SB4QE5LwtTso8E+fkcHRTGX1PzqHCL59W33ZtkQ
	 1MImrBT0LBz4EVWVNyKErFBEaqVJ7xVtC8iaW/bqikLPa4c628GenYeNQZc2gxBj7H
	 z5wGxks7DANSL711NPu1BGPp77Qx97V7/9rg8l7I/Z45xzSpy8U6c5zgYBvfa1kcVa
	 lOKUU2+eqJAD+q7/22IsGLy1xrKyWYekTp5QfuapC8vSUDkCEEOW+fF+9h4FVt7sUV
	 WXkBGgQpgyCjqRKI0jlKNODpWZqwcUYiqeYbEy8L372dxgLz73P15MTo9ILi80iMC5
	 pWAGhY9u3zaKg==
Message-ID: <sashiko-outbox-272263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] sched_ext: Suppress kick irq_work when !scx_rq_online()
Reply-To: sashiko-reviews@lists.linux.dev
To: yanghaoming <yanghaoming@kaihong.com>, sched-ext@lists.linux.dev
In-Reply-To: <20261216054940.3383549-1-yanghaoming@kaihong.com>
References: <20261216054940.3383549-1-yanghaoming@kaihong.com>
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
Date: Wed, 16 Dec 2026 06:11:11 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] sched_ext: scx_kick_cpu() gates on scx_rq_online(), dropping
  hotplug kicks
- [Low] sched_ext: inaccurate commit log and scx_do_enqueue() reference
  in comment
- [Low] sched_ext: missing Fixes trailer for free_kick_syncs() offline
  hang
- [Low] sched_ext: unmarked data race on this_rq->scx.flags in
  scx_kick_cpu()
--

commit ada6bfb6b4735b285ce32c62f58bcf16ff53d137
Author: yanghaoming <yanghaoming@kaihong.com>

> sched_ext: Suppress kick irq_work when !scx_rq_online()
>
> Under CPU hotplug stress, unloading a legal sched_ext BPF scheduler can
> hang in free_kick_syncs(): irq_work_sync(&rq->scx.kick_cpus_irq_work)
> busy-waits while IRQ_WORK_BUSY persists on an offline CPU.  Userspace
> blocks in close()/bpf_scx_unreg() until CONFIG_HUNG_TASK fires.  Kernel
> liveness bug, not BPF API misuse: lawful bpf link destroy, sysfs cpu
> offline, and scx_bpf_kick_cpu() can trigger it.
>
> Testing environment:
> Host: x86_64, QEMU/KVM (-cpu host), guest SMP=3D8, RAM 16G.  Guest kernel
> baseline: 7.4-rc7 without this patch; pass run uses same tree with this
> patch.  CONFIG_SCHED_CLASS_EXT=3Dy.  Out-of-tree scx_chaos + initramfs.
> Cmdline: chaos_f7=3D1 panic=3D120 hung_task_timeout_secs=3D60.  Host: 900s
> timeout, serial log.
>
> Test workflow (guest init when chaos_f7=3D1):
> (1) Bring up /proc, /sys, /sys/fs/bpf, debugfs as needed.  (2) Run
> scx_chaos -d 120 -w 128 -f 16 -k 32 -c 400 -r 4 -7 -v: load legal BPF
> scheduler (~120s per session), 128 workers, fork/thread churn, sysfs cpu
> online/offline (-7 hotplug, ~400ms scale), four reload loops (-r 4) of
> attach, stress, bpf link destroy / close.  (3) Each unload goes through
> bpf_scx_unreg() -> scx_flush_disable_work() -> scx_root_disable() ->
> free_kick_syncs() on every possible CPU.  (4) init scans dmesg for
> CONFIG_HUNG_TASK, KASAN, lockdep; success prints SCX_CHAOS_RC=3D0.
>
> Test results (same chaos_f7 profile):
> Fail: unpatched 7.4-rc7 =E2=80=94 cpu hotplug plus unload could hang in
> irq_work_sync() within free_kick_syncs() on an offline CPU (orphan
> kick_cpus_irq_work with IRQ_WORK_BUSY).
> Pass: this change =E2=80=94 900s run, four reload cycles, SCX_CHAOS_RC=3D0
> (chaos_f7 inject=3D0/diag=3D0; log last-rq-online-scx_rq_online-test.log).
>
> Root cause (mechanism):
> scx_bpf_kick_cpu() ends in scx_kick_cpu(), which irq_work_queue()s
> IRQ_WORK_INIT_HARD &this_rq->scx.kick_cpus_irq_work on the caller's rq,
> not the kick target CPU.  bpf_scx_unreg() runs free_kick_syncs() and
> irq_work_sync() on every possible CPU.  After smpcfd_dying_cpu(), an
> offline CPU never irq_work_run()s again; irq_work_sync() then spins while
> IRQ_WORK_BUSY remains set.
>
> Missing guard: scx_do_enqueue() uses scx_rq_online() (%SCX_RQ_ONLINE and
> cpu_active()); unpatched scx_kick_cpu() did not.  Orphan work on rq_N
> requires irq_work_queue() on CPU N.
>
> How scx_bpf_kick_cpu() runs on outgoing CPU N (not ops.dispatch after
> sched_cpu_deactivate):
>
>   Scheduling path =E2=80=94 __schedule(), before sched_cpu_deactivate(N):
>     sysfs cpu offline is asynchronous: SCX tasks on N still run until
>     cpuhp reaches CPUHP_AP_ACTIVE teardown.  ops.dispatch/enqueue may
>     scx_bpf_kick_cpu() -> irq_work_queue(rq_N) while scx_rq_online(N).
>
>   Cpu-hotplug path =E2=80=94 per-CPU hotplug thread on N (not __schedule(=
)):
>     sched_cpu_deactivate(N) -> handle_hotplug(false); ops.cpu_offline may
>     scx_bpf_kick_cpu(); unpatched scx_kick_cpu() could still queue on rq_N
>     after !scx_rq_online().
>
>   cpuhp then runs smpcfd_dying_cpu(N) -> irq_work_run() (last local
>   flush).  Late-queued or uncleared IRQ_WORK_BUSY on offline rq_N reaches
>   free_kick_syncs().
>
> Unrelated to commit d35a535d3e3e ("sched_ext: Fix CPU hotplug hang when a
> dying CPU's tasks sit in the BPF scheduler").  kick_one_cpu() still allows
> cpu_online(cpu) || cpu =3D=3D this_cpu for delivering already-posted kick=
s;
> this patch does not change kick_cpus_irq_workfn().
>
> Summary:
> Gate scx_kick_cpu() irq_work_queue() on scx_rq_online(this_rq), matching
> scx_do_enqueue().  Prevents new kick_cpus_irq_work on an rq that is no
> longer SCX-online/active; avoids irq_work_sync() spinning on offline CPUs
> during free_kick_syncs().
>
> Fix:
> In scx_kick_cpu(), with the existing scx_bypassing() PM guard, skip
> irq_work_queue() when !scx_rq_online(this_rq).
>
> Why this fixes it:
> (1) scx_rq_online() is false after handle_hotplug() offline (and earlier
> when cpu_active() clears during sched_cpu_deactivate()).  (2) New queues
> on N stop before smpcfd_dying_cpu(); work already queued can still retire
> in irq_work_run() / kick_cpus_irq_workfn().  (3) dispatch still gates on
> %SCX_RQ_ONLINE only (inlines.h); kick producer matches enqueue.  (4)
> free_kick_syncs() unchanged; reproducer no longer wedges on offline rq.
>
> Cc: Tejun Heo <tj@kernel.org>
> Cc: David Vernet <void@manifault.com>
> Cc: Andrea Righi <arighi@nvidia.com>
> Cc: Changwoo Min <changwoo@igalia.com>
> Cc: sched-ext@lists.linux.dev
> Signed-off-by: yanghaoming <yanghaoming@kaihong.com>

[Severity: Low]
This fixes a regression where free_kick_syncs() busy-waits in
irq_work_sync() on an offline CPU.  Should this include:

  Fixes: 8b75c71f23e5 ("sched_ext: Make the kick machinery per-sched")

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index 81018f6fa45c0..d972c2f735039 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c
> @@ -10920,8 +10920,14 @@ void scx_kick_cpu(struct scx_sched *sch, s32 cpu=
, u64 flags)
>  	 * While bypassing for PM ops, IRQ handling may not be online which can
>  	 * lead to irq_work_queue() malfunction such as infinite busy wait for
>  	 * IRQ status update. Suppress kicking.
> +	 *
> +	 * Also skip irq_work_queue() when !scx_rq_online(this_rq) (same gate as
> +	 * scx_do_enqueue(); includes %SCX_RQ_ONLINE and cpu_active()).
> +	 * After smpcfd_dying_cpu() the CPU will not irq_work_run() again; new
> +	 * HARD work on an offline rq can stay busy and stall free_kick_syncs().
>  	 */

[Severity: Low]
Is the scx_do_enqueue() reference here and in the commit message meant to
be scx_do_enqueue_task()?  scx_do_enqueue() does not exist in the tree,
and scx_do_enqueue_task() checks scx_rq_online() on the destination rq
rather than this_rq.

The commit message also attributes the hang to ops.cpu_offline() queueing
kick_cpus_irq_work after !scx_rq_online(), but sched_cpu_deactivate() runs
before take_cpu_down() -> smpcfd_dying_cpu() -> irq_work_run(), which
flushes IRQ_WORK_INIT_HARD work queued during ops.cpu_offline().  The
sched_ext callback that can still run after smpcfd_dying_cpu() is
ops.update_idle() when stop_machine_park() switches to idle (or a BPF
tracing program).

Finally, the commit message states this is unrelated to d35a535d3e3e
("sched_ext: Fix CPU hotplug hang when a dying CPU's tasks sit in the BPF
scheduler"), whereas that commit deliberately kept ops.dispatch() running
while !cpu_active() && (rq->scx.flags & SCX_RQ_ONLINE), which is the
window where this check now drops kicks.

> -	if (scx_bypassing(sch, cpu_of(this_rq)))
> +	if (scx_bypassing(sch, cpu_of(this_rq)) ||
> +	    !scx_rq_online(this_rq))
>  		goto out;

[Severity: High]
Does gating on !scx_rq_online(this_rq) drop legitimate kicks while the
calling CPU is still online and handling irq_work?

In scx_kick_cpu(), this_rq is only the local CPU bouncing the kick via
kick_cpus_irq_work, not the kick target.  scx_rq_online() requires both
SCX_RQ_ONLINE and cpu_active(), which goes false at the start of
sched_cpu_deactivate() before synchronize_rcu() and scx_rq_deactivate().

During that window, scx_dispatch_sched() intentionally keeps running on
the deactivating CPU, so both its dispatch loop breakout self-kick and
ops.dispatch() kicks to active CPUs (such as central_dispatch() kicking
central_cpu) are silently dropped, risking a synchronize_rcu() hotplug
hang or watchdog stall.

It also drops kicks from __balance_push_cpu_stop() when migrating tasks
onto active remote CPUs via ops.enqueue(), leaving tasks stranded on
shared DSQs, and unconditionally discards all kicks from ops.cpu_online()
and ops.cpu_offline() because handle_hotplug() invokes both while
SCX_RQ_ONLINE is clear.

take_cpu_down() clears cpu_online(cpu) in __cpu_disable() before
smpcfd_dying_cpu() runs irq_work_run(), so gating on
!cpu_online(cpu_of(this_rq)) instead would prevent orphan HARD irq_work
without suppressing kicks on online CPUs.

[Severity: Low]
Can calling scx_rq_online(this_rq) here introduce a data race on
this_rq->scx.flags?

scx_kick_cpu() only disables local IRQs and does not hold this_rq->__lock,
while scx_rq_online() reads rq->scx.flags without READ_ONCE().  Remote
CPUs holding this_rq->__lock concurrently modify other bits in
this_rq->scx.flags via plain read-modify-writes (for example
SCX_RQ_IN_WAKEUP in enqueue_task_scx()), which will trigger KCSAN.

Switching this check to !cpu_online(cpu_of(this_rq)) also avoids reading
this_rq->scx.flags altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054940.3383=
549-1-yanghaoming@kaihong.com?part=3D1
