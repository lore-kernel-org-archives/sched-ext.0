Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999051;
	b=VVKixdarLHhFH8xXLmGm3x0dY4g1Dg8wPMSaHsf1NexWHvH5HJIqmFstMNDonQRVC2hf
	 c7BR5H4IZS1UA/Ayop7zLJEJHouHr8pURn7vKqcuOULRHEO4mUHKvHisDUAZo1BFbjIop
	 YLfIXosg+iHWrrmrmlS2KkcH9bghaDjokH4tcX1yWqlf8z4q8+wUL4yeZ5Fzoj8YQ+VFh
	 FlIOXY6o7uXwY3oXY7YGXXyqefk9Jd3NsQH/Jf3ubGu/7b/hSzGySJf/nnpEsEbtKgaHJ
	 Ym62Un4oTqz9n7LRJX3aVaZyWuvrF1TL4z2zbFP6wHCUUkZNhZDqmeB3ZnEUWjnERZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=go/vATrv015E9/Se0H7zzA2Qz0eEa8kQiwJu+Lp/mWU=;
	b=4UoWUlhI+AayQXBpUeGv+F4fNVnriwcrGLtSt6f36h9CPDNA4hg2fGhDPIqWstAqZaRN
	 Uyqu8E+3erlFFghDHhJksF8kEhmBbR4xOpxzT4+L/t5Fa3RctaOWjxj5CcdAaUJAK79VW
	 MknU/27Ub7x70goLDhhd4K9KDiHFeSCG3wEX456/17SLmJvUPRE51XBUt8/qrUA89DdDO
	 lpiq3CFoLOAvaEx7EEtoOEeIZ55pA4B6acwuDJK5fJaix21s80B3jwC8wNo2l0vFHpTGX
	 AhDnCX3cYrN7mkvWmgu4pedUAOxeCM6wulh4q2WtWyHxyaAbWaicNj7KD3TWPhmUX4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQb7uGXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6395A606A31A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQb7uGXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E191D1F01562;
	Fri, 11 Dec 2026 14:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999051;
	bh=go/vATrv015E9/Se0H7zzA2Qz0eEa8kQiwJu+Lp/mWU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DQb7uGXZGbcuJ6jAEsHizO15NGyOUSzsNgs+tWWc1ke4Pv1cWLXlWuQ26JeGn/z3B
	 4xOc4q4psoHJTh1/beojgDTCkz9asltTyb+zk/LgZ/QLkF678Y47mJ3xTSugBTKTcB
	 3PGamP3a32U+g5jI3O5sFrUzzqtOvEsBeYnGnpErmlIR9WOkdDKlnn/Vu1K6MuGvIW
	 Gh65ss7ZR5VQFYYrkiX3HhqiPx4lKAQciM17TjStOYT3du+Wucj5dqf0bFFpB6cye+
	 tCFZLSn8a2ViN3SKMQwIy/ZLoVi7evqPBaxAtd5Y1CQtgriA500ZzHnFZi5AVN1NdQ
	 P1+WSf1ekEz2A==
Message-ID: <sashiko-outbox-263662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/20 v4] sched/eevdf: Reset lag when waking up on idle
 cpu
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-6-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-6-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 14:24:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] sched/eevdf: clear_entity_local_lag() clears lag during
  forced/proxy idle
- [Medium] sched/eevdf: clear_entity_local_lag() misses empty cfs_rq
  non-idle wakeups
- [Medium] sched/eevdf: non-fair dequeues to idle do not increment
  cfs_rq->idle_seq
--

commit 9ad2e8105feac53ca476c07618910735d0c113b7
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/eevdf: Reset lag when waking up on idle cpu

This commit zeroes se->vlag in clear_entity_local_lag() whenever
rq->curr =3D=3D rq->idle, before checking ENQUEUE_MIGRATED or
cfs_rq->idle_seq.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index b0bfa5d987602..be48bca840811 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -939,12 +939,21 @@ static __always_inline
>  void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p=
, int flags)
>  {
>  	struct sched_entity *se =3D &p->se;
> +	struct rq *rq;
> =20
>  	WARN_ON_ONCE(se->on_rq);
> =20
>  	if (unlikely(se->vlag =3D=3D 0))
>  		return;
> =20
> +	rq =3D rq_of(cfs_rq);
> +
> +	/* You can't claim any lag when waking on idle CPU */
> +	if (rq->curr =3D=3D rq->idle) {
> +		se->vlag =3D 0;
> +		return;
> +	}

[Severity: Medium]
Can rq->curr =3D=3D rq->idle clear se->vlag while fair tasks are still queu=
ed
on cfs_rq?

Under CONFIG_SCHED_CORE, pick_next_task() can pick rq->idle for a
force-idled sibling while fair tasks remain queued.  A waking task then
loses its lag, and zeroing positive vlag shifts se->vruntime forward in
cfs_prio_less(), weakening preemption out of forced idle.

A similar window occurs under CONFIG_SCHED_PROXY_EXEC when
proxy_resched_idle() switches rq->curr to rq->idle while fair tasks remain
queued.  Excluding forced idle with forced_idle_rq(rq) or checking whether
cfs_rq has queued tasks would avoid dropping lag in these cases.

[Severity: Medium]
Does checking rq->curr =3D=3D rq->idle miss wakeups onto an empty cfs_rq wh=
en
rq->curr is not rq->idle?

When the last fair task blocks, pick_task_fair() -> sched_balance_newidle()
drops rq->__lock while rq->curr is still the outgoing task.  If two
migrating fair tasks wake up in that window, clear_entity_local_lag() skips
both because of ENQUEUE_MIGRATED.

In place_entity(), the first task then loses its lag (nr_queued =3D=3D 0) w=
hile
the second keeps it (nr_queued =3D=3D 1), reintroducing the enqueue-order
dependence.  The same asymmetry happens when a non-fair task (RT, DL, STOP,
or SCX) is running as rq->curr while cfs_rq is empty.

>  	/* Lag of migrating task is handled during migration */
>  	if (flags & ENQUEUE_MIGRATED)
>  		return;

[Severity: Medium]
Can cfs_rq->idle_seq miss an idle transition when a non-fair task is the
last to dequeue?

Commit "sched/eevdf: Reset lag at wakeup when prev CPU has been idle" only
increments cfs_rq->idle_seq in fair's __dequeue_task() when !rq->nr_running.
Non-fair classes (RT, DL, STOP, SCX) drop rq->nr_running to 0 through
sub_nr_running() without updating cfs_rq->idle_seq.

If a fair task sleeps while a non-fair task is runnable and the latter
dequeues to idle, the fair task later sees se->vlag_seq =3D=3D cfs_rq->idle=
_seq
and keeps stale se->vlag on wakeup.  Updating idle_seq in sub_nr_running()
when !rq->nr_running would cover all classes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D5
