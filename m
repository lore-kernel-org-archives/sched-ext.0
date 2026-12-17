Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528173;
	b=wVb+sRzySspZzF66BBnToRr7xzUq7C7KrAlbXVx4dUqDDwdrxziDTRCeOXHMfIoAGas9
	 ezwNKP4oShbaqWU36+33DQXI237o0zBnLq9zTBlhzOeqOfhIi3Tlj0XhCJr1Nf5mkJgyQ
	 Qu1nAAtFQ5x+zb6D+JQlAo6lMu3xrqFsMHAVbs7JIuwBeXPGSyuolwM0LFBwwqTz47d4E
	 j1zMfPW/PM721zYvVn4G0y2E2Y7U+8e/grrx42xP4/BioHVX7a2AqXGOQJaMiHfwMI4nQ
	 SnZImHZiYVM4Fq8rZ1e6ttw1I3JmN6TNdvhZqja5A1UbfqzljrGvr5l6TNby4k9dFtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7LoHkzK9CUciVB9YPQY2nmlfyt9Bw75ZBi31iLZii3w=;
	b=Vv/OXv6l8PrlzNpuq1g/4+2FV8Hj1jHeR5B/yFx/6li1kH6942CV/Z4D8a4i5Vi3jsWk
	 yJJs3tgap0sS29EZ4lc+aZJvyvcWF4KpEaN5d5s+XOcGJuxh59QYUMzLeU4bBlWAqE6E+
	 MvI47EPNEqRhXo5MCaFyNuzsufB7dGF3R3349zv5JhoSpJlkmfp/24/Wi9h7gPkVHFgcl
	 tDYIDxEsCpyNd3yEzVMDvkXG0RGRGqLZTd2Pamx+yZoheqPMAdT4dFkklibcvebBwfR63
	 a2M0d/5B/CiYjuE0ekvKdM33aBMXnj3d6Gu+6Nl0ust4qBvYzXfq/HhMhImMeFqo/hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4TXdyuz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4AF606A681
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 17:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4TXdyuz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B650C1F000DA;
	Thu, 17 Dec 2026 17:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528172;
	bh=7LoHkzK9CUciVB9YPQY2nmlfyt9Bw75ZBi31iLZii3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c4TXdyuzlw73Lr0syWs/DBcnFco023HvosANfxlaxOuV9yeobe5Mke8mgECGSbszI
	 8gL8hD2CiYoIAF24pObeo9GO/4HNeFjbP5n1bQ7toouI7287EVDyQ17ovCHUXikXL2
	 X5uiEW4kpva9TvtYwcM0scTZQtPM0W5M9K8JrUBMN00dMedmPoCjV83Hkhp6SIiVr5
	 gUC9NNFD3k75rmsXT9QnkeQo7uhxH1qPvE5rf6nQxtruZer9NTJmKt06FeQj2YQol4
	 IbgmcSTAAbxtT95bvldF1ze6P85xx3b6G2XOtdUqZxEXwlaOp3Sr3e8IjbTMFaci7J
	 gzDXtZEg7R7jQ==
Message-ID: <sashiko-outbox-275758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] sched: Let switching_to() decide whether to keep a
 retained proxy donor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrea Righi" <arighi@nvidia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261217165341.2976299-2-arighi@nvidia.com>
References: <20261217165341.2976299-1-arighi@nvidia.com>
 <20261217165341.2976299-2-arighi@nvidia.com>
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
Date: Thu, 17 Dec 2026 17:22:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched: sched_change_block_task() transfers stale
  rq->dl_server to curr
- [Medium] sched: sched_change_block_task() calls set_next_task_fair()
  on delayed curr
--

commit 1bc10cdebc39965e5df0d47eeb2a346f53f9ff7f
Author: Andrea Righi <arighi@nvidia.com>

sched: Let switching_to() decide whether to keep a retained proxy donor

This commit changes sched_class::switching_to() to return whether the
incoming class accepts a retained proxy donor, and has sched_change_end()
block the task when it does not. This replaces the explicit sched_ext
hooks in __sched_setscheduler() and scx_root_enable_workfn().

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 6dbe73c127117..b84fda75c86a9 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c

[ ... ]

> @@ -11408,6 +11431,92 @@ struct sched_change_ctx *sched_change_begin(stru=
ct task_struct *p, unsigned int
>  	return ctx;
>  }

[ ... ]

> +static void sched_change_block_task(struct rq *rq, struct sched_change_c=
tx *ctx)
> +{

[ ... ]

> +	if (ctx->running && rq->curr !=3D p) {
> +		struct balance_callback *head =3D rq->balance_callback;
> +		struct task_struct *curr =3D rq->curr;
> +
> +		__put_prev_set_next_dl_server(rq, p, curr);

[Severity: Medium]
Can __put_prev_set_next_dl_server() copy an unrelated rq->dl_server onto
curr->dl_server here?

Under CONFIG_SCHED_CORE, pick_next_task() on a sibling CPU can pick a
DL-server task for this rq and release the core lock with rq->dl_server
still set, because out_set_next only clears the picking CPU's rq.

If sched_change_block_task() runs on this rq during that window, it
transfers that stale pointer onto curr->dl_server. Because prio_less()
ranks rq->core_tree entries using task->dl_server, this corrupts
core_tree priority ordering until curr is put.

Should this clear p->dl_server =3D NULL directly instead of copying
rq->dl_server to curr?

> +		curr->sched_class->set_next_task(rq, curr, SNT_PICK);
> +		zap_balance_callbacks_since(rq, head);
> +		proxy_set_curr_donor(rq);
> +		ctx->running =3D false;
> +	}

[Severity: Medium]
Can curr be a delayed-dequeued fair task when set_next_task() is called
here?

When proxy donor p is boosting a fair mutex owner O (rq->donor =3D=3D p,
rq->curr =3D=3D O) and O blocks on another primitive, try_to_block_task() c=
an
leave O->se.sched_delayed set with O->se.on_rq still 1.

If pick_next_task() then drops rq->__lock (for example in balance_dl() ->
pull_dl_task()), another CPU can switch p into a donor-refusing class:

CPU0                            CPU1
__schedule() (donor=3Dp, curr=3DO)
  try_to_block_task(rq, O, ...)
    set_delayed(&O->se)
  pick_next_task()
    balance_dl()
      /* drops rq->__lock */
                                rt_mutex_setprio(p)
                                  sched_change_end()
                                    sched_change_block_task()
                                      set_next_task_fair(rq, O, ...)
                                        <-- WARN_ON_ONCE(se->sched_delayed)

Because O->se.on_rq is set, set_next_task_fair() dequeues the delayed
entity from the CFS rbtree, sets cfs_rq->curr, and triggers
WARN_ON_ONCE(se->sched_delayed). proxy_set_curr_donor() then installs
the sleeping delayed task as rq->donor with h_nr_runnable decremented.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165341.2976=
299-1-arighi@nvidia.com?part=3D1
