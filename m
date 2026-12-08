Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729789;
	b=Y0tGGkFRtiZbzqldahI5A6ieB/O22pm2ehd0EERSZA891qcGblUidWdo6T/6uMr5fHLg
	 6cbLCpVeITySgaHG0zCnsD5W0P7vQ+eWo24BP5aSvIzj1zigDopIHWFQGqyLtGf3r+Ctk
	 ESMyQTf4I4KWne/rFUxjgFMoyCvM4Pp/2q6tqwHOPzGZo5fWpC0pnAvltFR5bhJkeQRd/
	 sYwz/TOTh6msgFQAhOeHMiRvuIVgBc0MFVhnMBOFTz9gi16Vb+9VSwphUBTnpz2W2+RXF
	 HuBqibaj8q3A+1s439phBKQeuq4DuUQ5iqL459epUWxRuNEWvGDR+W611XHYjTIri2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729789;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oPm6CJoBGFWJ+LqmIMhB7PqG9XLPjZuChf0AYDOkDTY=;
	b=NrmHlC4SxAlIgMq4xJhdBDNrhabL2VEJY3kJRa2xVLDuC5FvGLnECL7kToqVhHRrxZFy
	 Pl3lTSCqAoD7izh0z+GRNaF47JkCZfQcjr8TClfrv8fB+UL60g17l8ph76yV4Yu/I1z+F
	 iVAHCzeKvSurwTnpbaLk8KYcBTuy30/UtsQvricNVMqdsLtFYzjJLn22x94+gD6hxb92b
	 70KQ6U5x6YY2HdUGe+MPpzy2aXgnEc5lX1Y5As8idCMdRYzjdxGu5ywPMLSSek2yDggEP
	 zngM6EMSQ2MYcz+p04TWczP9kUgmX4R9g02Q6v/PLdI8co75Kp/MltSKFxr5PFkiZ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b="FOE/uui+";
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F91C606A31D;
	Tue,  8 Dec 2026 11:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F91C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=FOE/uui+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=oPm6CJoBGFWJ+LqmIMhB7PqG9XLPjZuChf0AYDOkDTY=; b=FOE/uui+B93dlc1CsyXlqoccxE
	dUQhlJizGULyYFxQhEZgOc3+ETl1r17FB+5rM/FJjgMWSfAQ+29GJnUqAM6V3eI95xkLukRvkiuQ0
	Y9zFjyuH9Uvc8GOlFoOgjyFzfHIFSwics4a6EryA5aZKGDOAIpp4kfjhOo62iZ5eiWfiUnyCd6a5t
	Yhzkhn0+RMC00XBJS8ccEp6iMUtR5Ee1B2Gj7cTS5iX8DR1KnWPQX8O/72hZKn+Q+GXpzZsbmbPDS
	lm+7DZxrZXpPl241hucEUXMZnJZO6RNrPhxHijD75T+Fb2Qjik/TSlp8Q9KTRGSj9k/aTH9VgKJRH
	GrLardnQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatUe-0000000AhQp-1b8K;
	Tue, 08 Dec 2026 11:36:24 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id DEACC30120E; Tue, 08 Dec 2026 12:36:23 +0100 (CET)
Date: Tue, 8 Dec 2026 12:36:23 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Peng Huang <penghuang@google.com>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>, Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] sched_ext, sched/fair: Drain blocked load on
 scx_switched_all
Message-ID: <20261208113623.GW2668564@noisy.programming.kicks-ass.net>
References: <20261122015729.2512645-1-penghuang@google.com>
 <cover.1795462673.git.penghuang@google.com>
 <2b1ef28e12d12a1f894827b951910c1979d54d45.1795462673.git.penghuang@google.com>
 <CAKfTPtAkNzqFbNsw2YKoNCsqzpC0wEs_LTrV0S_TU-FvDPu21g@mail.gmail.com>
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
In-Reply-To: <CAKfTPtAkNzqFbNsw2YKoNCsqzpC0wEs_LTrV0S_TU-FvDPu21g@mail.gmail.com>

On Tue, Nov 24, 2026 at 02:35:13PM +0100, Vincent Guittot wrote:
> On Mon, 23 Nov 2026 at 21:13, Peng Huang <penghuang@google.com> wrote:
> >
> > Tasks that exit or migrate while sleeping queue their PELT load and
> > utilization in cfs_rq->removed rather than deducting and propagating
> > immediately. When scx_enable() switches all fair tasks to sched_ext,
> > switched_from_fair() only visits cfs_rq chains that still hold live
> > fair tasks, leaving unvisited leaf cfs_rqs undrained in rq->cfs.avg.
> >
> > Once __scx_switched_all is enabled, scheduler_tick() skips
> > sched_balance_trigger() and fair_sched_class is bypassed, freezing
> > blocked-load updates. Stale rq->cfs.avg.util_sum can then combine with
> > active RT/DL util_sum in update_idle_rq_clock_pelt() to exceed divider,
> > inflating rq->lost_idle_time and stalling rq_clock_pelt().
> >
> > Export __sched_balance_update_blocked_averages() and call it on each
> > CPU in scx_enable()'s per-CPU scx_switched_all() loop so pending
> > cfs_rq->removed entries and task-group propagations are drained cleanly.
> >
> > Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
> > Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Peng Huang <penghuang@google.com>
> 
> Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> 
> > ---
> >  kernel/sched/ext/ext.c | 9 ++++-----
> >  kernel/sched/fair.c    | 7 ++++++-
> >  kernel/sched/sched.h   | 1 +
> >  3 files changed, 11 insertions(+), 6 deletions(-)
> >
> > diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> > index 10de6bd865e8..f7c573092e17 100644
> > --- a/kernel/sched/ext/ext.c
> > +++ b/kernel/sched/ext/ext.c
> > @@ -9013,11 +9013,9 @@ static void scx_root_enable_workfn(struct kthread_work *work)
> >                 static_branch_enable(&__scx_switched_all);
> >
> >         /*
> > -        * Detach the fair_server bandwidth reservation now that the switch
> > -        * is fully committed. In full mode (!SCX_OPS_SWITCH_PARTIAL) no
> > -        * task will ever run in the fair class, so give that bandwidth
> > -        * back to the RT class. The matching ext_server attach already
> > -        * happened earlier; this only releases bandwidth and cannot fail.
> > +        * Detach the fair_server bandwidth reservation and drain any
> > +        * remaining blocked or removed fair load now that the switch is
> > +        * fully committed and periodic fair blocked-load updates stop.
> >          *
> >          * In partial mode keep fair_server attached.
> >          */
> > @@ -9028,6 +9026,7 @@ static void scx_root_enable_workfn(struct kthread_work *work)
> >                         guard(rq_lock_irqsave)(rq);
> >                         update_rq_clock(rq);
> >                         dl_server_detach_bw(&rq->fair_server);
> > +                       __sched_balance_update_blocked_averages(rq);
> >                 }
> >         }
> >

I am a little confused; what guarantees this is called until
rq->has_blocked_load == 0?
