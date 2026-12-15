Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334256;
	b=lWez2hnraFZZx8FRftRQKBloJZ+rDgCQRDFWUkRD3wCgD0Gr0sJ5UM0Ll505TOBLdwC0
	 G0s0twxEb9bVTfKir+OwSntNdPa+cMIVdm/zJyMm6cWFEiLP26gTeZbj/LuuS/amEPgCE
	 h6QjShIs3eNKzKdWG1QNkDH8BBE98EDZf5GAvrmL+ObTwJUguW98cnPuy6zaQPU0jigdM
	 QHejwPNhE7hNoT44VzrzYim8XyGWjftHTpVsKnM320TApvnqnV99XrocqYNWfMJ6dS45G
	 Gtf9H0rswlTn2Sa21U5YiRe+BE5nY8hVt4jHv59QnlEfExobTcE8oeh/8rcSLJPTqVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334256;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ceOZmh82FPEx3Y2GpoZM2CjojCUL2hO8VwzRr9lsfaM=;
	b=gGzuZHYTBnqngTdPFsWRVAkPSRZ31hKtMX/E/gNyu25EyYH8K090ixeq+F4kcErNYN4w
	 kMWuR5JKdbdzToGW0WL58/o3QeF8cIiQsPP5owH6Gnru5N7jGTAsFDeD4FXDK4nUNfaXI
	 J0ugQOyozi+IpgKbk/u4RkBS8rBzmO3qCoBsVzolUCxfa5hdxndMSQzhXXisTo/W+DUtS
	 BFdry3BB8utXNkEPwmjWXSumqT5vSEl7jrM65sfDqRgow4FD/6o/m7RGEOYcwuAxDmRAk
	 9TLGbb/pIvSsKBkRMKYdIwrzNPtlbMLjB3DOf2TyRNg8euBnG2QYzzwVzTTiBcOgWAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=sZI8qP4b;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094F2606A31D;
	Tue, 15 Dec 2026 11:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=sZI8qP4b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ceOZmh82FPEx3Y2GpoZM2CjojCUL2hO8VwzRr9lsfaM=; b=sZI8qP4bY5CARJCzW/VT9rbNh5
	tVdg85mqtj9+AJRW0P/Z24S2BIkNnzf9pKQdI9vma5DyriYywnoI6WbYTq27x4q9BobAm/cNgO+SU
	+6QJl8HE9HXtoW+xtAsErCN2UxQQTMMrRwPhNhkjkQard0OhenqfVw6EBujEM8tQgPthnSrjqU5Lg
	jKLbFGwSBIp01XQEyFpbQsMZw8/8k5PSZQCBUnbkZLrFYv4a2V1u/H+/LMUGszYTKTWg3O/gqZgOl
	a/Phw6S0REV8Mt8cGU38Xm7I4ItTMNAota2Qu45VT9nvqYZgcqe2MwZgR4ld/1SBtmWIokK919VrY
	doGjkhTg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQk5-0000000GT3g-2wK9;
	Tue, 15 Dec 2026 11:30:49 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 437193007A2; Tue, 15 Dec 2026 12:30:49 +0100 (CET)
Date: Tue, 15 Dec 2026 12:30:49 +0100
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
Message-ID: <20261215113049.GJ1925483@noisy.programming.kicks-ass.net>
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
> +static inline bool tick_push_task(struct task_struct *p, struct rq *rq, struct rq_flags *rf)
> +	__must_hold(__rq_lockp(rq))
> +{
> +	int new_cpu, cpu = cpu_of(rq);
> +
> +	if (!sched_feat(PUSH_FAIR))
> +		return false;
> +
> +	if (!rf)
> +		return false;
> +
> +	if (WARN_ON(!p))
> +		return false;
> +
> +	if (WARN_ON(!task_current_donor(rq, p)))
> +		return false;
> +
> +	if (p->nr_cpus_allowed <= 1)
> +		return false;
> +
> +	if (is_migration_disabled(p))
> +		return false;
> +
> +	/* If there are several tasks, wait for being put back */
> +	if ((rq->nr_running - cfs_h_nr_delayed(rq)) != 1)
> +		return false;
> +
> +	if (!fair_check_pushable_task(rq, p))
> +		return false;

I are confused; __fair_check_pushable_task() way early in the series
seems to already check most of what you checked above, no?

In general; repeating this list of conditions seems like a bad thing.
