Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999332;
	b=2kfxP2TDXgOtSfRsXewfnsw12umpWHM1saFlqDax6nN1i3dNLx/r477yj363zUadmopJ
	 3pJiyVXjIB7+TMJJA8O18X/9nq/ExKXa4urY6aQ1RBOAmhERyuKvvk1+C4rYe/Sx+ZBBq
	 mzOo8FzJLLF5rN4QjvCvIowsKZVflV7RDVF0s7aPe6uRbYgILGsmju9GruMZQCRnc1lQY
	 pI55kUmMNu+fDiYBqTkQgdx4zgD8k+mzcg9Ti7n9mUds+M8OZglM3EdxIITCU8cclM8NA
	 Zv2ICvwl8E/ZVMmjljVV0eAhwLjQdGXlD2yO6flPSVOj5q8RMP+/l5rKhnYuQg/vQxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5AiKkeG+vQ5O0L3Q6Ao0ABZF7ygVzkXpaabL9W+n8LU=;
	b=gsfQWWIPDHX9/LAhI2PjBSJA1KgUDc07zhUrPQ4LsALCKtksbQOAPp2EjuLHCv5VNQ40
	 pBjX3CpnJMlH4sMo2aF4a9ZAgPCD0y8uORhX3iXZQdYT1RpFWWYwtcjtVb1rEJb/uodK/
	 8o6G4fwVJopK57O9FC0h8W1VwG4jk2v2nGMuX7fMnwMry5sp0EIjLnNGCIA37ySYzOFz/
	 sHy4DdnM7m4QSZsN1rH/+xqSS5M9N83fSciw8trYPUERheePYLvlyEbNkKxlwJB1cKGxA
	 TfWZQmCUaxVbwVMBsXWx0dxlbtXcnlt8mZkydCkjjtAxBl94lVQWCLJQNjhQuU5Mn+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6dMtYL1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B71606A686
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6dMtYL1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 263D71F01562;
	Fri, 11 Dec 2026 14:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999332;
	bh=5AiKkeG+vQ5O0L3Q6Ao0ABZF7ygVzkXpaabL9W+n8LU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=U6dMtYL19M0ZsFqjsmORzYAxJ2KTeYDj8AMXrw70wwv1jfGHbCfmEs1Gu9k5CDP+L
	 rvmobWTk7h7IvEEMcP4jqPSdvfAqmeyICqIhuBG3qWoExuhtnFKNnqXzTHjr5mc0SZ
	 yYL7K6i1Kk8KAAsnyZBr7oasB3ZAkvoT+suv7tSGXFNpbwj7Q3DvIF7t/bBhyNRfLC
	 fvNCT/X7VRCo9zxhIknYfh972MTREMh/9jKZqDjilhMvA0mxqq31EgU3NGb4EPMrnp
	 +OqJjmDnXesHq3QZZvzW6XoigLmcl1D014XzxnB9YlgXVZkgv8XM2ec6hRORLZ5HVa
	 dSD+MZERf+Khw==
Message-ID: <sashiko-outbox-263680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-4-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 14:28:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] sched/eevdf: idle_seq misses idle transitions from non-fair
  classes
- [Medium] sched/eevdf: __dequeue_task() spuriously bumps idle_seq
  without going idle
- [Medium] sched/eevdf: cross-CPU vlag_seq mismatch on migrated
  throttled tasks
--

commit 95d6711c49d18891efbf0177b3ddefcbdf2ce809
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/eevdf: Reset lag at wakeup when prev CPU has been idle

This commit tracks CPU idle phases via cfs_rq->idle_seq, saves the
counter in se->vlag_seq when updating entity lag, and resets se->vlag on
local wakeups if the CPU went idle while the task was sleeping.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 77f0e1ba141b5..6a7c7f1ce7724 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -909,10 +909,32 @@ bool update_entity_lag(struct cfs_rq *cfs_rq, struc=
t sched_entity *se)
>  			vlag =3D min(vlag, 0);
>  	}
>  	se->vlag =3D vlag;
> +	se->vlag_seq =3D cfs_rq->idle_seq;
> =20
>  	return avruntime - vlag !=3D se->vruntime;
>  }
> =20
> +static __always_inline
> +void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p=
, int flags)
> +{
> +	struct sched_entity *se =3D &p->se;
> +
> +	WARN_ON_ONCE(se->on_rq);
> +
> +	if (unlikely(se->vlag =3D=3D 0))
> +		return;
> +
> +	/* Lag of migrating task is handled during migration */
> +	if (flags & ENQUEUE_MIGRATED)
> +		return;
> +
> +	/* CPU has been idle in between so the lag has been removed */
> +	if (se->vlag_seq !=3D cfs_rq->idle_seq) {
> +		se->vlag =3D 0;
> +		return;
> +	}
> +}

[Severity: Medium]
Can clear_entity_local_lag() compare a stale se->vlag_seq from another
CPU when a CFS-bandwidth-throttled task migrates?

When throttle_cfs_rq_work() dequeues a task on CPU0, update_entity_lag()
stores CPU0's idle_seq in se->vlag_seq and marks p->throttled.  If
move_queued_task() then migrates the task onto a throttled hierarchy on
CPU1, enqueue_task_fair() returns early through enqueue_throttled_task()
and drops ENQUEUE_MIGRATED.

When CPU1 later unthrottles, tg_unthrottle_up() calls
enqueue_task_fair() with ENQUEUE_WAKEUP and without ENQUEUE_MIGRATED.
clear_entity_local_lag() then compares CPU0's se->vlag_seq against
CPU1's unrelated cfs_rq->idle_seq, arbitrarily clearing legitimate lag
or retaining stale lag.

[ ... ]

> @@ -8412,6 +8437,9 @@ static bool __dequeue_task(struct rq *rq, struct ta=
sk_struct *p, int flags)
> =20
>  	sub_nr_running(rq, 1);
> =20
> +	if (!rq->nr_running)
> +		WRITE_ONCE(cfs_rq->idle_seq, cfs_rq->idle_seq + 1);
> +
>  	/* balance early to pull high priority tasks */
>  	if (unlikely(!was_sched_idle && sched_idle_rq(rq)))
>  		rq->next_balance =3D jiffies;

[Severity: Medium]
Does incrementing idle_seq only in __dequeue_task() miss idle
transitions triggered by non-fair scheduling classes?

Non-fair classes (such as RT, deadline, or stop_task) drop
rq->nr_running to zero without updating rq->cfs.idle_seq.  If a fair
task sleeps while an RT task is queued, and the RT task later dequeues
into idle, idle_seq never advances.

When another fair task runs and the sleeping task wakes locally,
clear_entity_local_lag() still sees se->vlag_seq =3D=3D cfs_rq->idle_seq and
leaves stale lag intact.  Updating idle_seq in set_next_task_idle()
(when type !=3D SNT_REPICK and !rq->nr_running) would cover all classes.

[Severity: Medium]
As reported by Kayra Cizmeci on v2 [1], can __dequeue_task() spuriously
bump idle_seq when the CPU never enters idle?

When a sole runnable fair task undergoes DEQUEUE_SAVE/ENQUEUE_RESTORE
in sched_change_begin() -> sched_change_end() (for example from
sched_setnuma()), rq->nr_running transiently hits zero under rq->__lock
and bumps idle_seq without entering idle.

The same happens if sched_balance_newidle() pulls a task before the CPU
goes idle.  As a result, clear_entity_local_lag() erroneously zeros
legitimate lag for sleeping fair tasks on that busy CPU.  Moving the
increment to set_next_task_idle() would avoid these false positives.

[1] https://lore.kernel.org/r/20261004173032.18867-1-kayracizmeci@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D3
