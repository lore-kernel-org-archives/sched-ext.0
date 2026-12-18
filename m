Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588851;
	b=GN7+Wg/RdpNU5JkUEbaq3fpSetRZ242o/mdraZD/TbDMAEg5nVzTYwI1PKH2HrrD8lKz
	 ztN/m1kxREOhLWZLZKeZZl44/TYg+i5LnSj5MxUjvRBRyJHPp1FuYskdGmUtt+vWUUhAM
	 zS4UmIJpgGnUai+nZ1ZGvfld912jiRDM3zFKOsZPF08GAmnCKhonGNW1lp/3BH9PsfeXg
	 rkLKePmLC4oj5Ltw/v6yWGQGtNVAvLg1G8KYwX95e0yA0c+jZ9rfUBqjCTjoc1PhSBUFs
	 0lFQXEp/X6T8O9uPwe4t/MwDW9WCkBTcHIVlA+s5O3Ltom04tbm4+PJtAlNDJBBmInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588851;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=zjzf4g3RClIJp3Fw20p6ZSSsScxZH14Malzc+2TUEZw=;
	b=BynOrF9uEdWOphqxWftuN45eRLZb6cC/rEmxyxPzVY3sQLOsATVDfF69lhbI+/Z9l1ZR
	 qRsf7x9Hp7/eKh4sbDNTtwm/clZk1ADhEl+ZGyX0+oXZW/jpXjjmBc6WMCF4TGxL5DdEF
	 Y5ZFhY6O3C3VMjDqtugy8Iwh2eQUNw0GammhLVZ8J8lsy3pC4RPlJ89JpdhBV8HR+A9YD
	 hhrJzkzPvUSvmb8mbe9t46OVjpU/cn9v6lf137DX6soxfu9E/QVkUtGosMLj9nmgq1abI
	 cDLtWq5my23prIuLLZlWYa883W/nukXoaAMXhKlbPBbseLCCqqO5eVjD/vsQDPN/5Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b="UK2/Tye6";
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDD4606A32D;
	Fri, 18 Dec 2026 10:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDD4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=UK2/Tye6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=zjzf4g3RClIJp3Fw20p6ZSSsScxZH14Malzc+2TUEZw=; b=UK2/Tye62ZsnB5eSkCvBeV08MF
	kaJ1Bv+8i/vQOnbZaq8ekWqHJo3Xf56LR9Zs8jpu7nErVRmnz+jtNXAzwq3Sgofi4uxLnN8c2V92N
	WZ/ve8wdn9CKobTOCfroFwquwhVk3L2qEca9vp0qfjjCkc1qqPM0Fhx5qakQY9Ozf+b+DHncP6ZVc
	jWYKYSiBnzSC3XKHWWAlEOi7llzn+UoSgYCftuoTZQEOsCQdq2q6V2l3OrJmExgIBsIrzkM4QjHz9
	WZ0vS2RIcDvefA8YEEqZYXN9w7+MZbtqdpHqQc7R2cD+ykNIvFKUjbhLEhu4amNbbariuGSmAcjq9
	JtnPbh0g==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUyR-00000008QTK-0j0y;
	Fri, 18 Dec 2026 10:14:03 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 69A9230301A; Fri, 18 Dec 2026 11:14:01 +0100 (CET)
Date: Fri, 18 Dec 2026 11:14:01 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: John Stultz <jstultz@google.com>
Cc: Andrea Righi <arighi@nvidia.com>, Tejun Heo <tj@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, Tao Cui <cuitao@kylinos.cn>,
	Peng Huang <penghuang@google.com>, sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] sched: Let switching_to() decide whether to keep a
 retained proxy donor
Message-ID: <20261218101401.GC1480904@noisy.programming.kicks-ass.net>
References: <20261217165341.2976299-1-arighi@nvidia.com>
 <20261217165341.2976299-2-arighi@nvidia.com>
 <CANDhNCoscWBZeqS__jkJMysq6RLoPT7FLCd0V_vFFemY+SNPgA@mail.gmail.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANDhNCoscWBZeqS__jkJMysq6RLoPT7FLCd0V_vFFemY+SNPgA@mail.gmail.com>

On Thu, Dec 17, 2026 at 01:56:30PM -0800, John Stultz wrote:
> On Thu, Dec 17, 2026 at 8:54 AM Andrea Righi <arighi@nvidia.com> wrote:
> >
> > Proxy execution retains mutex-blocked donors on the runqueue. A BPF
> > scheduler with SCX_OPS_ENQ_BLOCKED admits donors that block while it
> > owns them, but sched_ext is not currently designed to pass it donors
> > retained elsewhere, regardless of SCX_OPS_ENQ_BLOCKED. To enforce this,
> > explicit hooks in __sched_setscheduler() and in the root enable path
> > block a retained donor before sched_change_begin() records its queued
> > state.
> >
> > These hooks don't cover every way into sched_ext. For example,
> > rt_mutex_setprio() has no such hook: an EXT task that is PI-boosted into
> > RT/DL and blocks on a second mutex while boosted is retained by RT/DL
> > and handed back to sched_ext as a queued blocked donor on deboost. The
> > __sched_setscheduler() hook also only triggers when the requested policy
> > is SCHED_EXT. When the BPF scheduler takes over all tasks (no
> > SCX_OPS_SWITCH_PARTIAL), switching an RT/DL task to SCHED_NORMAL, e.g.,
> > via sched_setscheduler(2) or sysrq-n, also moves it into EXT without
> > blocking the donor. In both cases, a BPF scheduler without
> > SCX_OPS_ENQ_BLOCKED receives a queued blocked donor it never admitted:
> > the donor is enqueued without SCX_ENQ_BLOCKED and, once picked, proxy
> > execution runs the mutex owner on its behalf, even though the BPF
> > scheduler opted out of it.
> >
> > Rather than adding more hooks, let the incoming class decide: make
> > switching_to() return whether the class accepts a retained proxy donor.
> > When it doesn't, sched_change_end() blocks the task instead of
> > enqueueing it; sched_change_begin() already dequeued the task from its
> > old class, so finish the block without dequeueing it again: hand the
> > donor role back to rq->curr if needed, account the sleep and clear
> > p->on_rq. The callers hold p->pi_lock, so the task cannot be woken and
> > migrated underneath.
> >
> > On the sched_ext side, switching_to_scx() refuses retained donors unless
> > the BPF scheduler admits them, which covers every class transition into
> > sched_ext, so the explicit hooks can go. The root enable path also drops
> > DEQUEUE_NOCLOCK, since the hook was the one updating the rq clock.
> >
> > A BPF scheduler with SCX_OPS_ENQ_BLOCKED now inherits retained donors on
> > class entry instead of having them blocked. A queued donor is passed to
> > ops.enqueue() with SCX_ENQ_BLOCKED as soon as the scheduler isn't
> > bypassing. The current donor, like any running task entering sched_ext,
> > keeps running without going through ops.enqueue(), and gets
> > SCX_ENQ_BLOCKED the next time it does.
> >
> > Update the enq_blocked selftest, which checked the donor state after
> > root enable, accordingly.
> >
> > Fixes: be8be8acb268 ("sched_ext: Block proxy donors before taking control")
> > Reported-by: Tao Cui <cuitao@kylinos.cn>
> > Closes: https://lore.kernel.org/r/20261112144935.583937-3-cui.tao@linux.dev
> > Reported-by: Peng Huang <penghuang@google.com>
> > Closes: https://lore.kernel.org/r/20261122042605.2996910-1-penghuang@google.com
> > Suggested-by: Peter Zijlstra <peterz@infradead.org>
> > Signed-off-by: Andrea Righi <arighi@nvidia.com>
> 
> I have also been getting automated AI review reports on this, similar
> to what Tao and Peng raised, so I'm glad to see this getting sorted!

Yeah, if only those AI things could actually search LKML and find
duplicates and discussions on the issues they find... :-(


