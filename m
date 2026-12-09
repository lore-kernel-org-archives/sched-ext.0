Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837370;
	b=zVW8PskmZbxXskdYponNwuJmOXfj/6sJqfBcIDVSmbcDmsK+1G4ItGU359PfZZwFaP4T
	 dwIt7t7TxdI8YrgI+zraP6DtDaFnLMy/mjsDBJUxFY5bgixqdoC2fx6WrxVCu14gGqcaY
	 0p5r84vqSxfngzHKsVEm/X9sNgV05JMFjl+C8Ql8nUo7xRCadTgYbWd+7sg2E8zKJES/d
	 uj9liwYrYGPQ9LLYw6yD84ejLaGIMPtQiR4ovoBl3+Lom3/6oZ40y3+k332s5lc+P7L1Q
	 RyDQ+m4xalRfDR3N/YQW7nsvXimAi0ITzWHzHZc3HvGFEd5+141XMC35UtDFplSoyWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837370;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xcjkN+R1nOxkx1dFFOgjzS4Dl9CO4dwA9MjAW5m+Q2s=;
	b=O8JDrZhJIQl59AdAh78gDTOy2yfF8z/h+Iscc1edLIXgGAMyhpeybU037fqIhQEkMxOz
	 zK7CIx11ynHRwFZjOMiNYFwsNIoxEvhZjdPuVmKgWNhUnzIlqufo0JGBNrURit5RJr6xE
	 9W+BOxOiphmOtb4xKmDL5zPlIxZCuWYAZFmdtq2mBPEYE7hR1kl/w/gDj6fypUo9BPxl/
	 UUGD8beEeP8OAMqlI5xSyZTIJVRiVOliMaLbhHuNT8PSiFtfCbS5k2D32l7Z7wwnyjz8/
	 +GZuuGyZJ0HKm5LBMK+xxeTPDD+3U4vaU013nQDh61TW0NPhD3kESxwhNN+13Ugfcdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYeZHQ1v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EFF606A336
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 17:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYeZHQ1v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26451F0092B;
	Wed,  9 Dec 2026 17:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837370;
	bh=xcjkN+R1nOxkx1dFFOgjzS4Dl9CO4dwA9MjAW5m+Q2s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QYeZHQ1vQSN84wmyQuvriI0JtXMudFFVvJ59wrnXPUJlQuoYudx3VU7X0NRNt0c7I
	 +gIcxDRTCgj7brWCfShkRaFLQ/YRhuj9fXtzFOY2+83mG0gBaBh5l4Vh5FlGCC3SFp
	 xTS00cEGA6c4gE2Bjgg5syfXWxmSpPmtimfC1yRX8eLu/GXu9Cx1zK2cXvigRteHP6
	 uwa3ePjShnr4/w1G6wfN57edsREGryZurvOc8WP7v2SgiR1iIfMDJrGrGJQ8ZB9rOO
	 4908V2yjj85og5hfLjJI5LHdLTMVUv/vmwVkaPbqFCiPgYZE3LVst9aILYuabtW4hS
	 IoFuJsRd8yNcw==
Message-ID: <sashiko-outbox-259275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/5] sched_ext: Park running proxy owners instead
 of reenqueueing them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuba Piecuch" <jpiecuch@google.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261209164840.1867875-3-jpiecuch@google.com>
References: <20261209164840.1867875-1-jpiecuch@google.com>
 <20261209164840.1867875-3-jpiecuch@google.com>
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
Date: Wed, 09 Dec 2026 17:29:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched_ext: reenq_local() queues redundant irq_work IPI on
  proxy-owner park
--

commit 1fcaa03db8c4fce5944feea1a28c8ac0e5a9109c
Author: Kuba Piecuch <jpiecuch@google.com>

sched_ext: Park running proxy owners instead of reenqueueing them

This commit diverts running proxy owners found on the local DSQ in
reenq_local() to rq->scx.reject_dsq via scx_proxy_reject_task() so they
stay parked until leaving the CPU instead of being repeatedly reenqueued.
It also moves the SCX_EV_REENQ_IMMED counter increment out of
local_task_should_reenq() so parked tasks are not counted.

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index 32729a8b6418d..52978ff5d4c89 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c

[ ... ]

> @@ -5107,6 +5106,26 @@ static u32 reenq_local(struct scx_sched *sch, stru=
ct rq *rq, u64 reenq_flags)
>  		scx_wait_dispatching(p);
>  		scx_dispatch_dequeue(rq, p);
> =20
> +		/*
> +		 * A proxy owner running on another task's scheduling context
> +		 * can sit on the local DSQ. Don't ask the BPF scheduler to
> +		 * place a running task. Park it on the reject DSQ, which
> +		 * reenqueues it once it leaves the CPU.
> +		 *
> +		 * The current donor is not parked. ops.cpu_release() can call
> +		 * scx_bpf_reenqueue_local() from put_prev_task_scx() before
> +		 * rq->donor and on_cpu update, and the outgoing donor must
> +		 * still be reenqueued normally.
> +		 */
> +		if (unlikely(sched_proxy_exec() && task_on_cpu(rq, p) &&
> +			     !task_current_donor(rq, p))) {
> +			scx_proxy_reject_task(task_sch, rq, p, 0);
> +			continue;
> +		}

[Severity: Low]
Does calling scx_proxy_reject_task() here queue a redundant deferred
irq_work IPI?

scx_proxy_reject_task() enqueues p onto rq->scx.reject_dsq, which makes
rq_owned_post_enq() call schedule_deferred_locked(rq).  With
sched_proxy_exec() enabled and SCX_RQ_IN_WAKEUP clear in reenq_local()
callers, that falls through to irq_work_queue_on().

When reenq_local() runs from deferred_irq_workfn() -> run_deferred() ->
process_deferred_reenq_locals(), irq_work_single() has already cleared
IRQ_WORK_PENDING.  irq_work_queue_on() therefore raises a self-IPI even
though run_deferred() calls scx_reenq_reject(rq) right afterward.

Once IRQs re-enable, deferred_irq_workfn() interrupts the CPU executing
the proxy owner for an extra rq lock acquisition and a no-op
scx_reenq_reject() pass.

Since p is already known to be on_cpu and __schedule() calls
scx_proxy_reenqueue_retry() before context_switch() clears p->on_cpu,
arming SCX_RQ_PROXY_RETRY directly instead of scheduling deferred work
would avoid the extra IPI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209164840.1867=
875-1-jpiecuch@google.com?part=3D2
