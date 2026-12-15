Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334354;
	b=KHdnPACDG5OLIZFYN0qk91vWJDxNj8hE8PaWrbxA8Tco82Biz7zCLsx/J72RCrx4UbTW
	 bxYZCl1xU2MODYJbE6Z9UvQgN/7ohmKUc/o3F+QPGqjsgQtT+ZNs8W8DDr29212zh5U/b
	 /P2uoTS8UU3LVv+cIbjaEpu0RPCJKk/TJTeKS61snoSyMafaifV8rgp0X4Upmoh8pP5Qt
	 f81Oz4iNxi4rEZv1z1DR0TwSbQNoRU8z+VtAFOL3c/JgtT1IZyDefkD9UnFa8YC+qPvy/
	 ZCeEX9qNO8jAAGYgAHLh6kYm8qV7IDx6YBQ4ba28tGn2osbjj5c8fhq6SW+rX3Np9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334354;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xleIFYenobJhXhR58IeEjQ6IenmZS5Xr0uNpiSK3xek=;
	b=JfCCPi5YNNQeFVoqu3yrN+XhEBnipqZZewWKAk1h/ofH2E29u7wNqiHOR+BAkjREJTpg
	 qwqOpZJoI4pEnRdxGWYChViDu540gjC03z1t/ir2MNwUI+GBPW8jo1JfkYenM3qo4Q622
	 H3oMVTj03fXxwEgSCLFXubBM8pO+IqyTN7q1T/qDZ8u8Hj3dTOwnE+OeMRYDNyjlCZDRs
	 LxtpcNVbqQIQ9dcfFoq3rq6m3FXtkcmmNbhRqrhRN2G9uIyZDQgnh5B/xYf38mHPckqPE
	 T4yjpU2IDbqfRpH3btB0m5HrP4U+ItYE7H2gJ4bgTDJ5nQ27D2vkZZ/m2T9MSoVhE3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b="Czej/lXC";
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580D3606A31D;
	Tue, 15 Dec 2026 11:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Czej/lXC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=xleIFYenobJhXhR58IeEjQ6IenmZS5Xr0uNpiSK3xek=; b=Czej/lXCSS9Ri9lM8anlufpogl
	4kBVuD++5SKFZvcL/q0AEhXmMKWxWkTXE5lrg77KzuxRB5sMdBOjvrWf4qAN8e8Tw3eCiLdqufzff
	VlnKg11BpFy+VT3h44LX0Y6M566BGjxEr9bTuB3CSp3HYSw9Q7sSpFPmYmnSxr9/AiFtXa8ZcFCZZ
	6NLvuIjx/fEtMd/btAEIGRMK4FkZm/kbqy1lT0gFYXXv/PUtWD5SZtsq2UT+WmZGVWSHBhuG8AJAm
	94mWrNzWR8pcSIj2otZFIBEvmWvxc54mNzbJtlmbKi7TX8pgPlGElxWb5X+LoPnFCCPtfERa7Zob6
	ivTG7uBg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQlg-0000000GVUV-1zXZ;
	Tue, 15 Dec 2026 11:32:28 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 0A41F300754; Tue, 15 Dec 2026 12:32:28 +0100 (CET)
Date: Tue, 15 Dec 2026 12:32:27 +0100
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
Subject: Re: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for
 fair
Message-ID: <20261215113227.GK1925483@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-16-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-16-vincent.guittot@linaro.org>

On Fri, Dec 11, 2026 at 03:11:13PM +0100, Vincent Guittot wrote:
> When a task is alone on the CPU, it stays on CPU and can't be pushed to
> a better CPU. In this special case, we use the tick to check and push
> the running task on a better CPU.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> ---
>  kernel/sched/fair.c | 77 +++++++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 75 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 312594284855..9599645b8cb5 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10284,6 +10284,77 @@ static inline void fair_queue_push_tasks(struct rq *rq)
>  	queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push_tasks);
>  }
>  
> +static int active_load_balance_cpu_stop(void *data);
> +
> +/*
> + * See if the alone task running on the CPU should migrate on a better than
> + * the local one.
> + */

> +	/*
> +	 * ->active_balance synchronizes accesses to
> +	 * ->active_balance_work.  Once set, it's cleared
> +	 * only after active load balance is finished.
> +	 */
> +	if (!rq->active_balance) {
> +		rq->active_balance = 1;
> +		rq->push_cpu = new_cpu;
> +	} else {
> +		return false;
> +	}
> +
> +	preempt_disable();
> +	rq_unpin_lock(rq, rf);
> +	raw_spin_rq_unlock(rq);
> +	stop_one_cpu_nowait(cpu,
> +			    active_load_balance_cpu_stop, rq,
> +			    &rq->active_balance_work);
> +	preempt_enable();
> +	raw_spin_rq_lock(rq);
> +	rq_repin_lock(rq, rf);
> +
> +	return true;
> +}

This; you're doing active balance. But we already have active balance.
Why do it again?
