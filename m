Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334010;
	b=cfMEi988OTRTML1HsU+cDBGbWQp5vV5EZvabPKvorStjI4ptPlbgI5lnXWk4Ev9QtDXI
	 VbPSm9WGuVRvjGLLOw4CofaIhb1Qtwyc8ehGtNwYiNN8uJJLKG1UrXwsQBduuevpvNx3C
	 Gkt9WfRXu7Oc4gOwhaboZBaK9VDI3BPwOh3bfgkvxv92wa6/lIavap2xe4oTs7Bd7bMFU
	 H6BigfGL1XKyLedHBE399mbWUrXYq+guurcGeGaF4VWxld3HGcUlkAprzamxshOYdFSm5
	 QRyluqzbVsfSezSgIVGU1jRlg9JEc0OM8oW4CnylCXmu0+WL3nA+71zVtM1vgDfqreA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334010;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VXHG7XCiT9mot0tZKFlEU7jHJTOuSaxj4+HuSyIKErQ=;
	b=iVDWUdKABgXVsQBMQAcmjOIVPYD1oBv75C6GF4QZAKqca/l+O6pjGCg/56zAS7XTlnkq
	 C5pk6NnrmGDy9CBVNIRKhgauRX4BWDh6YW2PPyDnjyIONS+VsIFcRzbOOgpsEcBB9KtzR
	 V1/p98ZnhmQ2YtWW3mKrNxOCP3S8HuKNv+azBh6NSUjZegGQtZ5VbZQnTeBVwOY1B7Y+7
	 0tL0zOZLapZzsaLJpcmvErGd4ZuD4TuxQASHEmFYhKo/8cCOZ20Ye0X0OKcU1nUEJASfs
	 RnHJ1Nqb/z5jx5v4PgYQIP5K+T+goEnXiFJrgqICRnNg9ze9nPwbUy6ubgX+lFbmO/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=VqxWhrMh;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AAB606A31D;
	Tue, 15 Dec 2026 11:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8AAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=VqxWhrMh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=VXHG7XCiT9mot0tZKFlEU7jHJTOuSaxj4+HuSyIKErQ=; b=VqxWhrMha3So83x5jwxDDVnziT
	5xbUeGJuhtgzvF6boqPF9tHlYEbS/LPeea/IBWnfzJ6zzC2LJEgW6OvPGOE0lKkxb/CDFA6bo9AhG
	hiiMrOMMLxlxArNzpWeNG4sj6XH0rSYt3ZPeXv8bSGA5XufhqQ7Ha6fvs6HqihkvqH728DIMi3PiG
	00rX/lU6MLygBEyXaT+8PN9jLgNpcitviFUP+alpO5WWVawZ4qGGbF3OHYLcS0ddZDLdpGhTdnA8U
	dnB/PXelTIvZ3i6DDiCR/ujes2hIbgV8WvjyNkYsEF4KqLAgbuzGnizBHR9uy/OWk0iWgANE207/F
	QiXG4LrA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQg9-0000000GNUE-0Nga;
	Tue, 15 Dec 2026 11:26:45 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 931B8300754; Tue, 15 Dec 2026 12:26:44 +0100 (CET)
Date: Tue, 15 Dec 2026 12:26:44 +0100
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
Subject: Re: [PATCH 13/20 v4] sched/eevdf: Try to push short slice task on a
 better CPU
Message-ID: <20261215112644.GF1925483@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-14-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-14-vincent.guittot@linaro.org>

On Fri, Dec 11, 2026 at 03:11:11PM +0100, Vincent Guittot wrote:
> When a task is put back in the runnable list, we check if we should try to
> push it on a better CPU, i.e. when fair is preempted by a higher class or
> the task is preempted by another fair task.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> ---
>  kernel/sched/fair.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index cd29f0dc9be1..94f43faefee6 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10163,8 +10163,28 @@ static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct
>  	return true;
>  }
>  
> +static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *p)
> +{
> +	struct sched_entity *pse = &p->se;
> +	struct cfs_rq *cfs_rq = &rq->cfs;
> +
> +	if (cfs_rq->h_nr_runnable <= 1)
> +		return false;
> +
> +	if (!entity_eligible(cfs_rq, pse))
> +		return false;
> +
> +	if (pse->slice < cfs_rq_max_slice(cfs_rq))
> +		return true;
> +
> +	return false;
> +}

nit:

	return pse->slice < cfs_rq_max_slice(cfs_rq);


