Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017618;
	b=gyDL6XpezxAAl02CqRYEzqEMvgTaLd0AjDUNEVLbnHQxj1592RWoTH7vvxpTtLiuZdsL
	 WFXFiyS/i3Q+vcn1eXZEz5anrWGx58uxFx1a8U6k4dp55iECuK7mJru2ElrwH9oRRyblI
	 1U8Msz0xZBI6GopFXcg+SQz5T4t9nVHdfmAq9d1BKsfK0kqyMhVBPk1KF9X+9gW19Y8lJ
	 Lu45uy25Ii5cqoMWMEEasgY5A3U3FdIw07/P9lahcaof4JZoZ2hgcuuf68cWBkbg2T8/R
	 ENxCdB5JBWn7KGGKu2xvsZCmpbvsU7AQYHRPb8VzD11zdwyrDDMovSkO3GURJAVVyQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rNtCdl0oJjRzYBtCuXpc3BxMzUhRnd7ujxZx0QiR6C4=;
	b=ZhU4SAkKja/2scrLA9Bfl6xC86K9GOGvUQl9juR/O8IO4uNi6yIIy9HpODhg1FwHOgV7
	 lIERyq8DcF4+S9ZD+2ZrUx5uZi7hnD96D8YevBw9RXOS9Cv7q9GeQqn/Z+SCJVq7C6ZvO
	 km2OwocUwgN42NsXoOa6Css9KIGyWmWAt96YqYJXbaU8QKksESCw11q+FzPrwHojAhh3s
	 RCaSQ06aPNatdHP8ozVhtzIScVxqgYetIqQPWjYZPAMP7Ur/3Y/ZxSqwLlMbkkKmazN54
	 4+7GvijuT1B7X7ZMoWf8D3ZjB7up3TuBxb5nf2O4iVL68mkiV19P+St44+pvy+DuOWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZGj67DI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA44606A31A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 19:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZGj67DI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CE761F01562;
	Fri, 11 Dec 2026 19:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017618;
	bh=rNtCdl0oJjRzYBtCuXpc3BxMzUhRnd7ujxZx0QiR6C4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gZGj67DIvQvtYbKGj3xxj/YOIOqj+gWbpZiqiWsS64PZhz2xEn7iA7dGb7Y8CabbC
	 IV+XTMN3IZ8lzkJLxDH083GymM8LtoG0V99jNbW7aKo9FaRHuQSE0/YKaSqos9608z
	 ZyiJXMdTWCeDRACyqvP5fkTDfn1KAWsweCl/Mk7pkzYAu12Nux9F2yRta6Kw7x7Rde
	 12cq0OGHSfUr0J9iZf2dMgsqjVVVdGJo6G1u5ejz6DDg6rMtnpl71MYWeUEHTnDOOd
	 n4pZIpktaOw++qgQIpn9MOwD0yC2lrDbdcFVTZzM5t/qYGL1ZvNOwpSLoI7gegzWDN
	 +o9CrKY/Hy6Sg==
Message-ID: <sashiko-outbox-264418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] sched_ext: Don't lose kicks arriving during
 dispatch_one()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuba Piecuch" <jpiecuch@google.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261211190756.2674089-4-jpiecuch@google.com>
References: <20261211190756.2674089-1-jpiecuch@google.com>
 <20261211190756.2674089-4-jpiecuch@google.com>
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
Date: Fri, 11 Dec 2026 19:33:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched_ext: ABA race on SCX_RQ_DISPATCH_PREEMPTED under
  CONFIG_SCHED_CORE
- [Medium] sched_ext: uncapped SCX_DSP_RETRY in dispatch_one() defeats
  SCX_DSP_MAX_LOOPS
--

commit 7cfd2de90a3bfe6ce0675638cf6aa0f5fa218ed6
Author: Kuba Piecuch <jpiecuch@google.com>

sched_ext: Don't lose kicks arriving during dispatch_one()

This commit adds SCX_RQ_DISPATCH_KICKED and SCX_RQ_DISPATCH_PREEMPTED to
track kicks arriving while rq->lock is dropped in dispatch_one(), retrying
the pick (and zeroing prev's slice on preemption) so kicks are not lost.

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index e52bf1b4f18fd..2737ffada33a7 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c
> @@ -3505,6 +3505,13 @@ static enum scx_dsp_verdict __dispatch_one(struct =
rq *rq, struct task_struct *pr
>  		return SCX_DSP_RETRY;
>  	if (verdict !=3D SCX_DSP_NONE)
>  		return verdict;
> +	/*
> +	 * If a kick landed while rq->lock was dropped during dispatch, restart
> +	 * before keep-last or scx_rescue_keep() retains @prev or __schedule()
> +	 * clears need_resched.
> +	 */
> +	if (unlikely(rq->scx.flags & SCX_RQ_DISPATCH_KICKED))
> +		return SCX_DSP_RETRY;

[Severity: Medium]
Can this uncapped SCX_DSP_RETRY defeat the SCX_DSP_MAX_LOOPS breakout in
scx_dispatch_sched() and spin with IRQs disabled?

When ops.dispatch() hits SCX_DSP_MAX_LOOPS, scx_dispatch_sched() queues a
deferred self-kick and returns SCX_DSP_NONE so __schedule() can re-enable
IRQs.  Because can_skip_idle_kick() returns false under SCX_RQ_IN_DISPATCH,
any remote kick during a lock drop sets SCX_RQ_DISPATCH_KICKED.

__dispatch_one() then converts SCX_DSP_NONE into SCX_DSP_RETRY (and
dispatch_one() does the same for SCX_DSP_PREV with no retry limit), causing
__pick_next_task() to restart with IRQs still disabled and nr_loops reset.

Sustained remote kicks can keep the CPU spinning with IRQs off, blocking
local timer ticks, RCU quiescent states, and SMP IPIs until an RCU stall or
NMI hardlockup fires.  Honoring the SCX_DSP_MAX_LOOPS breakout or bounding
consecutive retries per pick would allow IRQs to be re-enabled.

[ ... ]

> @@ -3557,9 +3564,26 @@ static enum scx_dsp_verdict dispatch_one(struct rq=
 *rq, struct task_struct *prev
> =20
>  	lockdep_assert_rq_held(rq);
>  	rq->scx.flags |=3D SCX_RQ_IN_DISPATCH;
> +	rq->scx.flags &=3D ~(SCX_RQ_DISPATCH_KICKED | SCX_RQ_DISPATCH_PREEMPTED=
);
> =20
>  	verdict =3D __dispatch_one(rq, prev);
> =20
> +	/*
> +	 * If a kick landed while rq->lock was dropped during dispatch and
> +	 * __dispatch_one() produced no local DSQ task, restart the pick. If
> +	 * the kick preempted @prev, clear any stale slice refill on @prev.
> +	 * Otherwise leave @prev's slice intact and still retry so kicks such
> +	 * as %SCX_KICK_WAIT advance kick_sync.
> +	 */
> +	if (verdict !=3D SCX_DSP_LOCAL && verdict !=3D SCX_DSP_RETRY &&
> +	    unlikely(rq->scx.flags & SCX_RQ_DISPATCH_KICKED)) {
> +		if (verdict =3D=3D SCX_DSP_PREV &&
> +		    (rq->scx.flags & SCX_RQ_DISPATCH_PREEMPTED) &&
> +		    prev->scx.slice)
> +			scx_set_task_slice(prev, 0);
> +		verdict =3D SCX_DSP_RETRY;
> +	}

[Severity: Medium]
Under CONFIG_SCHED_CORE, could an ABA transition on rq->donor cause
dispatch_one() to zero prev's slice for a kick that targeted another task?

When a sibling CPU runs dispatch_core_pick() -> dispatch_one(rq0, A) and
drops rq->core->lock, CPU0 can still complete full pick cycles because
dispatch_core_pick() returns SCX_DSP_NONE without clearing
SCX_RQ_IN_DISPATCH or SCX_RQ_DISPATCH_PREEMPTED:

CPU1 (sibling)           CPU0 (rq0)               CPU2
dispatch_one(rq0, A)
  set IN_DISPATCH
  drop core->lock
                         pick_next_task(rq0)
                           dispatch_core_pick()
                             IN_DISPATCH -> NONE
                         switch rq0->donor: A -> B
                                                  kick_one_cpu(0, PREEMPT)
                                                    zero B's slice
                                                    set DISPATCH_PREEMPTED
                         switch rq0->donor: B -> A
                           (A has non-zero slice)
  reacquire core->lock
  scx_dsp_prev_stale():
    A =3D=3D rq0->donor (ok)
  verdict =3D SCX_DSP_PREV
  scx_set_task_slice(A, 0)  <-- expires A's slice

Because scx_dsp_prev_stale() only checks prev !=3D rq->donor, it misses the
A -> B -> A switch and expires task A's remaining or fresh slice for a kick
that targeted task B.  Under CONFIG_EXT_SUB_SCHED, scx_caps_for_preempt()
was also checked against task B, bypassing SCX_CAP_PREEMPT for task A.

Checking rq->scx.lock_drop_seq or clearing SCX_RQ_DISPATCH_PREEMPTED on
donor switches would prevent a stale preemption flag from expiring prev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211190756.2674=
089-1-jpiecuch@google.com?part=3D3
