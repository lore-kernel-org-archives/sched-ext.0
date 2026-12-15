Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333252;
	b=wtmpY4oORkHwoQZeNc/qCaTHZFpzOedh9J1QSvvQEVxl4Eekk9J7bzfiffVkWh5RWUEh
	 xlHKrOkBijbItreO4RPPetZRcY8JiYHyF2wYMFtDLyYKLvO0/DGtCdCPq65wj255bBXxM
	 t1vJYHhhVcg65qXzsdUKYGACZFL39TVQm7zpc4cEzEDej4vh4wZeEZvEw+e1jnfCClsb8
	 V4oansdjPixXyIMcioLmp8n4sTIvVTJ+eYXzQt56l0Lxlc8d1khiz0n/RTcV3QHjbw+ea
	 n0ySVKCkIs9BH2UMYEKAOVRlW++2rN2+ecDXruKqRx16y0ot89sCW/dRc58j9STWjCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333252;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=21U4Oz7YdqgTCEGADE34DNYTxO9p9wU40/RzQVp9Ajg=;
	b=J61s+5eMG4sFoY53bT2rAIaKvx5RmzqC0486nAeTjdN1A3CKspQHQxyY84QctT5ARR1X
	 wLEvVI6UnxrtMttAgD0g7e/qrTTbQSfFDrXhtQ97MUFs1GkpCI9HDE+F8hzNuAo13dZWE
	 TkTuaZcDgag4j6pYAHGpKS7odP2fbiXUfy9YuzgvHypooP11SFfu6KLtIpeIu5nmn68f6
	 O09MpI81K2QOpbR4bpjHxPCixZUaJPfZi435BGezc2/sOpb+o2SJcxS4cW9u9E0/6uE3U
	 gKoxO/DDSx52ugWka8gblvL9T9jah5QhjcouIH5t48xOnwZyw8PX/lEFZeTfHLUMlzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=rsj4dnpA;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4458B606A322;
	Tue, 15 Dec 2026 11:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4458B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=rsj4dnpA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=21U4Oz7YdqgTCEGADE34DNYTxO9p9wU40/RzQVp9Ajg=; b=rsj4dnpA+n/m/I0G/pW37Dlwlq
	jfagT4cOv4w3Hk8baqRn8hmWQt56NXypRNf4+GvPJhzppJWRkcdpJwfBUXbu3YyyGUq3SFLDUFrVx
	uDkXFwQR1sEKDRzBevWw52gCCO/qy1Pheq5kLnxEEEnekhTOjawKqKZOYr2ACE4pThaueEcPyBZeE
	m+ETTtJgX6gxwGh2+XUrzGlx5MSsT60/LOMn2SzhCdn1Ty8FIvmPE4CALkTLilnpMJlRzXTT2Au/S
	8JvzNIakc37xREQ/xGVsL+gIjZpX1e7LU+FhBd9/QKXPMu87ROudUeMYtwmkjd9fy+MltoK1PJalo
	8USSBAkQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQTk-0000000GB46-1qet;
	Tue, 15 Dec 2026 11:13:56 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 53BD8300754; Tue, 15 Dec 2026 12:13:55 +0100 (CET)
Date: Tue, 15 Dec 2026 12:13:55 +0100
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
Message-ID: <20261215111355.GC1925483@noisy.programming.kicks-ass.net>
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

> +static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct *p)
> +{
> +	if (!task_is_runnable(p))
> +		return false;
> +
> +	if (p->nr_cpus_allowed <= 1)
> +		return false;
> +
> +	if (is_migration_disabled(p))
> +		return false;
> +
> +	if (task_is_blocked(p))
> +		return false;
> +
> +	if (task_is_throttled(p))
> +		return false;
> +
> +	if (task_current_donor(rq, p))
> +		return false;
> +
> +	if (task_current(rq, p))
> +		return false;
> +
> +	return true;
> +}

Still think something like so on top makes sense.

--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4675,7 +4675,8 @@ account_task_enqueue(struct rq *rq, stru
 
 	account_numa_enqueue(rq, p);
 	account_llc_enqueue(rq, p);
-	list_add(&se->group_node, &rq->cfs_tasks);
+	if (p->nr_cpus_allowed > 1)
+		list_add(&se->group_node, &rq->cfs_tasks);
 }
 
 static void
@@ -15568,7 +15569,7 @@ static void set_next_task_fair(struct rq
 			set_protect_slice(cfs_rq, se);
 	}
 
-	if (task_on_rq_queued(p)) {
+	if (task_on_rq_queued(p) && !list_empty(&se->group_node)) {
 		/*
 		 * Move the next running task to the front of the list, so our
 		 * cfs_tasks list becomes MRU one.
