Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331468;
	b=sZQDngeYxKA8Y5pazT2CHrXtMfkwLL8G54b5f5Y5TUho3am/xoWV6x5WEbbKUDCXqGpd
	 5TBlXLHknSGzBcyjAxy8bHnyuSr5CpLQhK17pumzkrRhkNgrlrnOfl5Nw9ZiFG05uDbxC
	 ntzbD/O5x2NPh9/3meRCUGgMH0cu2SpQcyZ0erPsYzcSxUUl2bonH5wVN+/9NoOCOi4v1
	 eHZoJh99vYb3T7l+YZ1D3M7zY1QkpepT1wuO/T4SQ0jqRKxsApTQzjLAKunlSvznSbr7O
	 OKs8Epe0FIj8bFQMscn5ndU45tZ+HfLyTzvdC+TbUCGmbYa6+E5hNuT/YTzshNXgdkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331468;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZrmEeHhY+6fybZPjiSgTdOQjMjkdrhmEl1b+2CKyF5s=;
	b=JOizzgiAwZ8paOMEAghHqxfY6WQkAHTxtz7BhlKvdjtcM90xoIEr5kgBBjFTgXsWy5xk
	 o48NZeHdid1I8t5z7anlHXHhyViGGuQZR2cZgQzhufaS/geqg9ZAGCaBTCDX8RW9xUtZj
	 3/I5K5r+IBVVUNxSgmGpT10D9lEEjByCgMsEK0S17tEAxjfe5TgcSaFbk6w6JffC5ZnpN
	 QnEwvLi0JVBUcQAz5ZPELfYWcb2g/+W0aFMGRXhq1TctZ+wgiaqPOJN4uOIXGYAf5TEMQ
	 LzfQE0SqY4z4DUgMgrEWgbMVPD6x17G674EjVMIGXqTZ56Nz/aP9FSEYbYrK1elBSlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=HLFm3TUw;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F29606A31D;
	Tue, 15 Dec 2026 10:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=HLFm3TUw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ZrmEeHhY+6fybZPjiSgTdOQjMjkdrhmEl1b+2CKyF5s=; b=HLFm3TUwDR5xCb+yhFUS2rrbDs
	VCYIOTipWbeTsJCVxH9+psixrDTtLU/2s95qVoBQU91VpTMRu/ZdKezPek8dGCf7UGW1TMeyUrqtW
	EeOaK9dNmuVoy3gIlL5/opmiS4qEazcRRMHW2viRBuXlcRrmE0gB27L+zYnRpo7+BLTZ9gsDhsjMf
	REn+goF0VvoDFckNXZbSVTn9tSvWwsZ932xCEZBAf1hGLU71TwM27gU9ZVjYV7KIz11wq6uIs1ayZ
	4U96v3rNzLanfpS4KHis+bJ/NOsWVA5A6m/6f8zpIf9C+mHz8vIzz1jEXFZ6EB4zqUUx5IlJS1RQc
	gJH2ARHA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0v-00000005VhH-3VmH;
	Tue, 15 Dec 2026 10:44:09 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 23404300B40; Tue, 15 Dec 2026 11:44:08 +0100 (CET)
Date: Tue, 15 Dec 2026 11:44:07 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com,
	juri.lelli@redhat.com, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org,
	tj@kernel.org, void@manifault.com, arighi@nvidia.com,
	changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io,
	christian.loehle@arm.com, pierre.gondois@arm.com,
	sshegde@linux.ibm.com, kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com, elif.topuz@arm.com,
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <20261215104407.GB1925483@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <77d48803-c571-40b9-a3b1-b6ba89356400@amd.com>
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
In-Reply-To: <77d48803-c571-40b9-a3b1-b6ba89356400@amd.com>

On Mon, Dec 14, 2026 at 03:04:04PM +0530, K Prateek Nayak wrote:
> Hello Vincent,
> 
> On 12/11/2026 7:41 PM, Vincent Guittot wrote:
> > +static __always_inline
> > +void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> > +{
> > +	struct sched_entity *se = &p->se;
> > +
> > +	WARN_ON_ONCE(se->on_rq);
> > +
> > +	if (unlikely(se->vlag == 0))
> > +		return;
> > +
> > +	/* Lag of migrating task is handled during migration */
> > +	if (flags & ENQUEUE_MIGRATED)
> > +		return;
> 
> I'm wondering if we should preserve lag for enqueue from
> tg_unthrottle_up() too since otherwise, a throttle event that leaves
> cfs_rq idle will always favor the same set of tasks - the ones with
> shorter deadline - after wakeup if we reset the lag everytime.
> 
> This can lead to tasks with longer deadline never running since the
> cfs_rq is throttled before it can run, and on returning, the ones
> with shorter deadlines will be preferred again unless I'm missing
> something.

I'm not entirely sure about the scenario you describe. Are you thinking
about tasks inside the throttled group that have a deadline longer than
the throttle period, while there is never any idle time within this set
of tasks?

But yes, I think it makes sense to preserve the lag across a throttle.
The throttle essentially 'freezes' the competition across the cgroup.
