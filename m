Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333767;
	b=rXroXKI3UYKe5CJfQQ/fd7vYJrZRM4itabbvVVmfnCrBmYuGEVSx029lLV/qIf+YpDIe
	 EOKRJMfvc4VQyeHpr1l5y8hnVc+yFuIZeyMiLcaJmuzYYA4NxmnISc8bLEWl1Ur1LDDPq
	 eta4Rs9fNA96xbnba4nQHIoo/7Ew9nfRtS1pS5g5Fi7jSpH5/qhpxzT4n8vmfnZLaLWjf
	 zOaornL0QRiivUsNAtIrrOCVy1H73xWyU1L9nQV1CtwX+eSrhEhSBXfZ94CcPUDFbMCNa
	 tB4ZO0TGEPAgJQ+Y6WzXwKKpwVdAkDtdD8kA9Vztg/Agl3exRlWQfQhRhn5FJb9nlAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333767;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rjs4F7AMTXMUE3TezGrd49wTvgsy9+l9zCTBlnkSVWM=;
	b=L6akufkFRyXyEUnhbBNBn0VQKyVJAgu0NsD0f4w27CW6BiW5hj0lwLzyMdMFhA8bhNbm
	 ewVQNCywTzxZGQx0L6STLYXpjFpWERE3FDDh2mHNX4+WUlaUXt3Akehl/LgeR7HMUgFox
	 hAPHeVBD46jA5FNv3wh3FET3H/PwVetNlQw7PFxCsa3LQNX5I1JsO3sfOIueis3xW0NkG
	 tBYitE44JxZE1n3UYnQJVEtMayVHC/bJttG75WqzbmFHk91AzUZlQYhtBUFY/xFxhhpqo
	 R2Ga0BH0EI5L7gMPj49BzsW3imvpdcpDsT1n70tmbKYJQYnl3XD+DwP2Tm7w8Znn5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b="aBg/hFJP";
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B54A606A327;
	Tue, 15 Dec 2026 11:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B54A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=aBg/hFJP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=rjs4F7AMTXMUE3TezGrd49wTvgsy9+l9zCTBlnkSVWM=; b=aBg/hFJP5Ct5GA52ONAE/M3KcB
	9aP9iKetPPlVChxskpuyEANGzclrNQ2CX3MFuyj+TebjTnPZ0KnpK4AkwtpxE3ufHGHSuGbB65g4Z
	gqpxiLNoZlFCpU2KktIdWTSpKDJUSd2bfQOkqLtCGCKgcNXDiZDI37uVONcPlygXkJkkJrGhtLDzX
	hNDICsYV8ezmsgoFrsvMyg0jYgZ+52WAxqpEzzPr5jsTZNjtkzHdBTVrLhMr2ek/H6fz2sUGMn9aj
	Erm1Yv9B1iuimIp/OgrhH4OKnmI1HZLPMnp8KJT3Bhy1tDtjkRrPnyaV4wlDmW6woYYadAmXrl/rL
	KQpTiIMA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQc5-00000005XdI-0b6M;
	Tue, 15 Dec 2026 11:22:33 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 5F2A73007B5; Tue, 15 Dec 2026 12:22:31 +0100 (CET)
Date: Tue, 15 Dec 2026 12:22:31 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com,
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org,
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
	sched-ext@lists.linux.dev, qyousef@layalina.io,
	christian.loehle@arm.com, pierre.gondois@arm.com,
	sshegde@linux.ibm.com, kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com, elif.topuz@arm.com,
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Message-ID: <20261215112231.GD1925483@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-12-vincent.guittot@linaro.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211141119.1442608-12-vincent.guittot@linaro.org>

On Fri, Dec 11, 2026 at 03:11:09PM +0100, Vincent Guittot wrote:

> +/*
> + * See if the non running fair tasks on this rq can be sent on other CPUs
> + * that fits better with their profile.
> + */
> +static void fair_push_task(struct rq *rq, struct task_struct *next_task)
> +	__must_hold(__rq_lockp(rq))
> +{
> +	int prev_cpu, new_cpu;
> +	struct rq_flags rf;
> +	struct rq *cur_rq;
> +
> +	/* We might release rq lock */
> +	get_task_struct(next_task);
> +
> +	prev_cpu = rq->cpu;
> +
> +	/*
> +	 * We need to release rq lock and take both task and rq w/o
> +	 * triggering a deadlock.
> +	 */
> +	raw_spin_rq_unlock(rq);

Why exactly is this? Is this because of select_task_rq() doing
lockdep_assert_held(&p->pi_lock) ?

That is more an encoding of sufficient (for the usage sites of the time)
rather than the full requirement. As the comment alludes to, what we
want is ->cpus_ptr to be stable. And that is when 'p->pi_lock ||
rq->lock'. Lockdep just sucks at expressing that.

	lockdep_assert(lockdep_is_held(&p->pi_lock) ||
		       lockdep_is_held(__rq_lockp(rq)));

As we have in set_task_cpu(). We could make a nice helper of that I
suppose.

> +
> +	cur_rq = task_rq_lock(next_task, &rf);
> +
> +	/* Task already migrated */
> +	if (cur_rq->cpu != prev_cpu)
> +		goto skip_push;
> +
> +	new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
> +
> +	/* Task doesn't need to migrate */
> +	if (new_cpu == prev_cpu)
> +		goto skip_push;
> +
> +	update_rq_clock(cur_rq);
> +	cur_rq = move_queued_task(cur_rq, &rf, next_task, new_cpu);
> +
> +skip_push:
> +	task_rq_unlock(cur_rq, next_task, &rf);
> +
> +	/* Restore rq state */
> +	raw_spin_rq_lock(rq);
> +	put_task_struct(next_task);
> +}
