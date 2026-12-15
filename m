Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343029;
	b=3t70IcsEy8yn5QJBlOtboYx+Qr0wCFm1Mlq84rgd0ck4081axKVDA7+4namXNb1if+Zh
	 0izBKFYYbg+c6x1prY19d+Nx157HlH6c9uOg8+vV03O9KHtSicopax8H3JEiTjOz44LHl
	 OdaRosKvmqhVHRWq3NNsR82YbCVGRbit3O/MpVL8npEdm6/XcMhUdRRaE0t24kZ1eh0YK
	 PMXoQDnMbITIAZrO2jkvUzrrhsUiJMvfrj07d6lJqcxNBkT1AKYqDMSn1DzP4fTFdxwMz
	 Re/PqLg1xp41WK7p3ghwRKRvM4E9QF/Xpu7IlHVkYsxBvz4mh7BuKObOCLFk5IUmQlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343029;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8DI0vXC9Jge76Ze/GwySIUA3YjGa99N3sZcfy0VsmZg=;
	b=BQ/DoNdPVT0Z1YBMEM3SEfDjnkuajoANpHlElM+G5XjSVCTvYtE0eYrdiGxl3CmxLkSj
	 G6uIrb5NAFyf7uLRyiuJv14txPUydlSQUTZl0wRONhmJPEq0OEvHYV3OIVraMr4Pg42zv
	 W27zgubputQb+CEUI/9Lewe9QqKYfpNUHeyUUrl/wN3g+k/vi9f3lvoxBvJdmDdvtIwEl
	 Kl7LnWc16Zo8NcMapqoGdzfBBFZ9XgtJS9ZnD96YDOnf+Jv1SiEyvJw+71yz4mZbq19wG
	 acM7Zta1QZUivfl4p7ee5c6XZCHpOX985mbLB69vTsWYUDqLHTVap5QL0vZCiFZogKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=d5q79ddS;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E6D606A33F;
	Tue, 15 Dec 2026 13:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E6D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=d5q79ddS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=8DI0vXC9Jge76Ze/GwySIUA3YjGa99N3sZcfy0VsmZg=; b=d5q79ddS91R7yhhn3A6dinz+jy
	8odri2YR69j5Suz4Ur4XxDak0VJ2eiqj0QtGgCOnO1YXtQWST4HSKe+KVkTFg8LXjTMUTbwXo+8wk
	b19AFcQwTBH/CmG384oc5uByiL8kJc91qtKZNR+KlddmugBTXF7grqkf6NDkzs4kt/7rSkET4NyQ1
	vVdU7cRaXdcdT3k7FjLBCwDEfF0jyXrVnCHE5JoCthrkBKRFFNV36Ib4yF5f8PdgMbBuBXyLZo8Vc
	Do6cV4oQ9x4sq1Xk9FCqIhVHbejzwXl82jiaGkYVp9LdcTivwPk6rohS0pntcJRN6jipmugVQ/6uI
	hmW28EFg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT1X-00000005f4k-1VJ4;
	Tue, 15 Dec 2026 13:56:59 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id E9FF930043C; Tue, 15 Dec 2026 14:56:57 +0100 (CET)
Date: Tue, 15 Dec 2026 14:56:57 +0100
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
Subject: Re: [PATCH 16/20 v4] sched/eevdf: Try to push misfit task on a
 better CPU
Message-ID: <20261215135657.GC2160990@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-17-vincent.guittot@linaro.org>
 <20261215124419.GA2160990@noisy.programming.kicks-ass.net>
 <CAKfTPtB9xinMP+0EZEcKVDbt9m7u6Ge+q79Fvpi1pzcjs5OK7w@mail.gmail.com>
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
In-Reply-To: <CAKfTPtB9xinMP+0EZEcKVDbt9m7u6Ge+q79Fvpi1pzcjs5OK7w@mail.gmail.com>

On Tue, Dec 15, 2026 at 02:30:49PM +0100, Vincent Guittot wrote:
> On Tue, 15 Dec 2026 at 13:44, Peter Zijlstra <peterz@infradead.org> wrote:
> >
> > On Fri, Dec 11, 2026 at 03:11:14PM +0100, Vincent Guittot wrote:
> > > When a task is put back in the runnable list, we check if we should try to
> > > push it on a better CPU, i.e. when fair is preempted by a higher class or
> > > the task is preempted by another fair task.
> > >
> > > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > > ---
> > >  kernel/sched/fair.c | 17 +++++++++++++++++
> > >  1 file changed, 17 insertions(+)
> > >
> > > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > > index 9599645b8cb5..1272226c7c3e 100644
> > > --- a/kernel/sched/fair.c
> > > +++ b/kernel/sched/fair.c
> > > @@ -10180,11 +10180,28 @@ static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *
> > >       return false;
> > >  }
> > >
> > > +static inline bool check_pushable_misfit_task(struct rq *rq, struct task_struct *p)
> > > +{
> > > +     int cpu = cpu_of(rq);
> > > +
> > > +     if (!sched_asym_cpucap_active())
> > > +             return false;
> > > +
> > > +     if (arch_scale_cpu_capacity(cpu) != p->max_allowed_capacity &&
> > > +         !task_fits_cpu(p, cpu))
> > > +             return true;
> > > +
> > > +     return false;
> > > +}
> >
> > Ah, this is misfit stuff. But doesn't this wholly duplicate the the
> > existing misfit thing?
> 
> It's faster than the current misfit because it doesn't need to wait
> for a periodic load balance and it prevents cpu from being set to
> overutilized. We might even consider that the one in periodic load
> balance would be not needed anymore but we are not yet there

The only 'problem' is that we're building a new CONFIG_HZ dependency
again. Because now people who run HZ=1000 will get more frequent
balancing over those that run HZ=100 and we're back at that game.

That is, I thought we wanted to remove things from the tick. We spoke
about moving load-balance softirq trigger into a (hr)timer as well.
