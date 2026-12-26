Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311203;
	b=WBQEvILRSMvTxQnh5zsyA3RcjA1ZKlG6bnwGeUAawDwA4GTWfw0ea+3mMfG5fO768oVm
	 jMZI1Fo4lP1NOJiZsel5L5CxvyFpyMb0xp1g9WY/pFn9QCmRyqv6e2x6t30bE8QRmpb+2
	 gvvozxdgVyCARG8Lujjg2nIyJcF229KpI48alBF1qP1KF7qE75jaQZXiXP1uEofDpAxci
	 4wuQ3VTA4+bTX75XAk/oqgjEjDKuwnDXMsTS+8YAO8HKfG5EASI0n+2LJ5/6VvN6CeAfn
	 EFFhm8wk/Ab/0W8rO+AXf5Od6A/cBhabfrdi7l6cOUQALaKxkrw6PwSKebrAg5jhdqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cvakfb3ycVOpdnyriFFRBy6OvFgxPdrmZLMHlM7sfP0=;
	b=D87tfRLXAIEZ97egWk1Ktq4fwzh2N1AejrLIaBJpMg8qIZOlgn4bRYMjCG2pAKasS3Bg
	 gXGzcVSF6EhXaBALJwZ/TIUOQjIU6qxcp1UlAQA34FdK9pck3ffXdl4WEJPY5c45naj5r
	 nNP2BB8TfySF3NQQnFwovXuPh4Eity0ie8nKctF+uSJFxi8sandZinQgMZvLLWGRjZSz9
	 EY/c5DpD+68mtrYZfieX2xcQEP29HDcEPNCyAig9y86qpZdeIqP5ge85xaI1Yg5YmZxWH
	 SWYjU+2td4Vnmd02F7BrXrimYdR1acgITVMT5N9ppHSLAb6HHdhCUW1cu0RiyTEGHgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLYT0BLG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A94606A320
	for <sched-ext@lists.linux.dev>; Sat, 26 Dec 2026 18:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLYT0BLG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1B11F000DA;
	Sat, 26 Dec 2026 18:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798311203;
	bh=cvakfb3ycVOpdnyriFFRBy6OvFgxPdrmZLMHlM7sfP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BLYT0BLGFn/EQXKEeaoyp5K2Fus9Vy+kxIbOH6UWK5zuWXxLXL5hqpQZcqtv4sr1c
	 5rwuZzzH1vl/669A7jrN/+MZKzLy6qUsr2OCe6tDcIE3ukgUooL5rJNhsoPCDw9UWw
	 iNc2SilHDxKJzObze4dDMX4kcASAzZBqhxWm57InzpOGObuNYllWtfynk4kEluIXvb
	 FcGa7Qyrigg/vvXugS0P26d8RL2wVV3dKM5mPTHvEa2zfaaJB6e2C7LE7rMvXt6y2p
	 q9WilOLiZKvTHou8R1vLt2GgoXgdMyOSicgbEidX3TwxNDg5e7hooyFTswY8zxE7+0
	 n/7mih2QQnS4g==
Message-ID: <sashiko-outbox-289189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4] sched/core: Separate task selection from donor
 commit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xukai Wang" <kingxukai@zohomail.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com>
References: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com>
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
Date: Sat, 26 Dec 2026 18:53:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/ext: proxy_resched_idle() skips ops.cpu_release() on
  higher-class pick
--

commit 4d53b419ccd275e75b31178eb7f51825ff5c258a
Author: Xukai Wang <kingxukai@zohomail.com>

sched/core: Separate task selection from donor commit

This commit defers put_prev_set_next_task() and rq_set_donor() from
pick_next_task() until after proxy resolution succeeds, and updates
sched_ext to scope its proxy-idle handling to proxy_resched_idle().

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 4d6353082339c..2eb0216de501f 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c

[ ... ]

> @@ -6934,32 +6925,45 @@ static inline void proxy_set_task_cpu(struct task=
_struct *p, int cpu)
>  	p->wake_cpu =3D wake_cpu;
>  }
> =20
> -static inline struct task_struct *proxy_resched_idle(struct rq *rq)
> +static inline struct task_struct *
> +proxy_resched_idle(struct rq *rq, struct task_struct *donor)
>  {
> -	put_prev_set_next_task(rq, rq->donor, rq->idle);
> +	struct task_struct *prev_donor =3D rq->donor;
> +
> +	/* Do not attach the candidate's DL server to idle. */
> +	rq->dl_server =3D NULL;
> +	scx_set_proxy_idle(rq, prev_donor, donor);
> +	put_prev_set_next_task(rq, prev_donor, rq->idle);
> +	scx_clear_proxy_idle(rq);

[Severity: Medium]
Can passing rq->idle here cause sched_ext to miss ops.cpu_release() when a
blocked higher-priority donor preempts a sched_ext task?

Suppose a non-IMMED sched_ext task with slice remaining is the committed
rq->donor, and pick_next_task() selects a blocked RT or DL donor whose
find_proxy_task() hits proxy_resched_idle() (for example, while the lock
owner is migrating).

Because put_prev_set_next_task() was deferred, put_prev_task_scx() sees
next =3D=3D rq->idle, reinserts prev_donor onto rq->scx.local_dsq, and calls
switch_class(rq, rq->idle).  switch_class() returns early for idle without
invoking ops.cpu_release() or setting rq->scx.cpu_released.

On the immediate retry, __schedule() transitions from rq->idle to the
higher-priority donor without invoking switch_class(), and
scx_proxy_reenqueue_retry() only reenqueues local_dsq when rq->scx.nr_immed
is non-zero.

Non-IMMED tasks on local_dsq are then never evacuated via ops.cpu_release()
and remain stranded while the higher-priority class runs, risking task
starvation or a sched_ext watchdog abort.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-sched-prox=
y-v4-1-0c32caf2e939@zohomail.com?part=3D1
