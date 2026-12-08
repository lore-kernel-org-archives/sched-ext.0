Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796735170;
	b=hF1NPLAxU89GXqrgk/brEkJPJYFjn/BrySrx77BTbcyQAj35R4mtId0jK6yojCb7Fk6I
	 IjkfRPv8uay2pLmEw6wr+gkDeP+y9adT+07ZAP46HomNtNqPm4xI/wK3pU9WvFQMcjAqe
	 lEEfFOCnnimEE8rN32YUDEYvvjJLGPXha4+D/YdVDg6t6fAsmfCbcYnz3aePiTZ2TnR9i
	 U94LGeExfkUwYZunAgfFHXJYKhY6ceWg2d8MWvfQmTazLcrdDEpFoEojMvobo8puF9vEG
	 dQnGDR3bYMiLuXJ3Pp1/U5J62OXDy4XYBGYlmIu53FX8Zm2KLHxqI7qOXOUyXGkI4fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=A8X/WOgVQT/V5R9k+orSEndAdB5MrpZogvzxVwIbCUM=;
	b=coAEFDy9zRvZR2oo2j+EmzBxA62afhu1nSzx98jPAxGHRHEgRQojNZVfLhONqsWeyc5F
	 caJgTh9aL1fo7sTynDJphdWw23U7V9DUltLjaHryxjJOsy5rseyw9dGuts80NyT9ONcki
	 LyFlA6DNZCjU8auMAUuG3DwfwH3d3LYwlmIxrt/AXXIOAxorbiQa3fhi4ML+ZpbYeMVZf
	 RbLSDUjcRls87m1NSzbBPj5/j1Yp4/fWk4uvm0tvkToo4fwPvKa0CPsp51mjs44ZAvjHh
	 O/tI7U6RBskNmEwuDACvUkbgOcYQo4QAkU/iLj6e1+cu7OizI4eT91/0Z0FIl5oUObg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZO0UKACL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04162606A32F
	for <sched-ext@lists.linux.dev>; Tue,  8 Dec 2026 13:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04162606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZO0UKACL
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso1571420a12.0
        for <sched-ext@lists.linux.dev>; Tue, 08 Dec 2026 05:06:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796735168; cv=none;
        d=google.com; s=arc-20260327;
        b=R8Yw1T0hwkFo/lW1X98315jAaeCFs0yys6OLyT1svQl/OJKsTQKTpLIPNn79G26A40
         APRdt7kvMe46cpHAY8rCF+vkHfoVGuR/FCzC7Vs+IJMc5f0eqZ5eicgGzr98J6YIxsir
         iwJwRojadFx2Vr2n6JLvgyZZLfSQ/3Qs78uyf4fLzhlCOM0DUD/lp91rVvJBtoKDx1Et
         /+CbIsWGGBFemTeGJQxom1OUhgWNPDXCUTlmU6/GQrqgLHc8dQB+vCFSJZMe7QRVQnsC
         /enpcTV/OnuXoCrUSwz33dXwlkOG40fMn5GV7ACX6Sdq1sfkUefiV5ti6X+RhBTfc7jp
         PnVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=A8X/WOgVQT/V5R9k+orSEndAdB5MrpZogvzxVwIbCUM=;
        fh=LXhbF/EPMWVQAYFY167Vc9Sa1b5C3+429laKcmFasKE=;
        b=njFf4MQ1HhHhQnqKg7CD1YGN0wEbp6no37cVZIJNUlkkAbABCC/X6sTsw8d+/H2WTn
         E5+71Ss/T6MD0hTwjTJ7wubDBvZP/mYfS7YjCj9ssbzwu421ve+PMg5MouAAlguUdsRa
         2n7o/n24vQS5gIMWcVq7tfNOPHLdiDP+ABC0buW/6774oX04NcpJW2D3qnwsES5u7vlY
         4NBDb3bMnAVzRhUvPkZy7ygddOujjYLGvGQOLdRZ2xmJfVFkNYS0Uo+Xnl+fbG3AXgTa
         1zxz4cE2GtVlchaq9NDQjz9VZ3cOILGeBdmBJFEmiYLtxZOqCG6sZT5PfMrpEmn2oVgQ
         V6Tg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796735168; x=1797339968; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8X/WOgVQT/V5R9k+orSEndAdB5MrpZogvzxVwIbCUM=;
        b=ZO0UKACLYcDY8hHp+RelXFsIX8tgNdOA4Raax7Rdh7R21/cp+GQgxRyYZIvoc1L6mK
         k/C2MmMgClaIomSus3+Z9DtJIfMq0OfUPRN3IhElLZ8CTXDhmRIan29uk2HSsZBKyxNb
         gFBvPIa+PQz7Kc9E6k6JYnuJC8RzbN7nzNeAAonkv/C11PNF2YIczKMkTN/7AxaZAsnN
         zXontJLe+K6N6iS5gA8dX8yWV4dSXDozDik0NqgUtg6dV//skBioDrIhLwX+/qi6uU0v
         7yvBpfdL4sWyme5kCbe+ctU31eVOiGhzqGYkkFJPSjjUaGzgt8Fa7isC5Bj83eUXFzyh
         1FSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735168; x=1797339968;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A8X/WOgVQT/V5R9k+orSEndAdB5MrpZogvzxVwIbCUM=;
        b=l7e5GQxIFrTZXD4dYbSJ7Y0GKViCtqpL7NiX3cMFNneCwuaVGCv0B0yQf+SsiA4OwK
         IVWSaa7RErZmQO0A2rwB9NtMfA6TzOGqYGynbxtlBcNkadA7pxczAefB8DbO4JDD72Fb
         FbX+ui31FwqS/Db+poDb3if4ptYIOh4hxP4L6aNqMLFfogmqS6ZAsOOhO5h+bv3hLDly
         A6DGuyYfwGAm1R9FOIXVT6+SKxP5K6gqaPBwL7tzEVfROox+SRDfDHQ2VCy9k4bbwj8b
         2rIwROjT2PPz4PzUl9qxstFj3d1bIGovDT6MrlxAHGqky6JZZuuBro9A9SwuIScs+N4T
         2xHQ==
X-Forwarded-Encrypted: i=1; AL+hErER+04eoORACvUnu9gfqaWqVkMeE8me6OneKvR1keBUu+f0M1X/deOmuy3GZEotJHrcB4nS7fav1bk=@lists.linux.dev
X-Gm-Message-State: AB4q+uF6KHX3X4ea1lblwy4XtRmWhO7QHPGpYbP6gitUZq/peVwrxll3
	qTCUfP/MlapePaKp8HGz3O8uZjf7oWSAEjqTSJPu7yFiqOqmso8Vdb1ICvt4atmpRtvHE1+k/CE
	/8fal0jeYunoSdQk5GXZpunWvnOLCKZ/Cc0OSBxp3pw==
X-Gm-Gg: AZFdTZeVWwHiwuB2dEPtdsg/j7CvPS/Ezmo9zKn7fDq6d5evjD4rB4/t68pR2yh1sca
	K2x8iQ3Xpf3mVf6kV9EIH325krC154Uo2uSg+HWcUixfYSgJHqTzZWxnzc55zpZDfTUhzEodOpp
	xvUibI8wVvdLMlRGf7oF7lLVp75/xVFFjxwQhwXamZnYFx662BlooDyFyBf/m2dpFL0Po7hr0Fg
	SXYR5VqKaFx8zG7wQ3jhgBhnylbaHChymMlH96BEEaz0EiHKyHNM2/HtUB/XFvT10F7rHbSMKTq
	4DkM8Wukh9XH4WT6WSnW7z324x6LmxMYdHicFN1wkekz+3GnddTlBt3pE/CZMspRVaFk1rQygCg
	Q/R2EWMkFqlXrkWqpVve9TUXyoFoI6yXouanJXmx8FfblxAlp8+alhUJDXQg7P/cHCG9GGTufKb
	at8vjNtP71OHRLCKg=
X-Received: by 2002:a05:6402:2115:b0:6bb:579a:c506 with SMTP id
 4fb4d7f45d1cf-6bd699e1608mr1983827a12.2.1796735168126; Tue, 08 Dec 2026
 05:06:08 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261122015729.2512645-1-penghuang@google.com>
 <cover.1795462673.git.penghuang@google.com> <2b1ef28e12d12a1f894827b951910c1979d54d45.1795462673.git.penghuang@google.com>
 <CAKfTPtAkNzqFbNsw2YKoNCsqzpC0wEs_LTrV0S_TU-FvDPu21g@mail.gmail.com> <20261208113623.GW2668564@noisy.programming.kicks-ass.net>
In-Reply-To: <20261208113623.GW2668564@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 8 Dec 2026 14:05:56 +0100
X-Gm-Features: Aa3M54pxMqi-VatmQMXlzlcGyaamw5K2C5b-ozyYM4hylkZA37Ji3JPhO5RnSr0
Message-ID: <CAKfTPtA2AjcrbKxesBuZaX+iM+k9JnO1efPyxd1m24Y7ACFLnw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] sched_ext, sched/fair: Drain blocked load on scx_switched_all
To: Peter Zijlstra <peterz@infradead.org>
Cc: Peng Huang <penghuang@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 12:36, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 02:35:13PM +0100, Vincent Guittot wrote:
> > On Mon, 23 Nov 2026 at 21:13, Peng Huang <penghuang@google.com> wrote:
> > >
> > > Tasks that exit or migrate while sleeping queue their PELT load and
> > > utilization in cfs_rq->removed rather than deducting and propagating
> > > immediately. When scx_enable() switches all fair tasks to sched_ext,
> > > switched_from_fair() only visits cfs_rq chains that still hold live
> > > fair tasks, leaving unvisited leaf cfs_rqs undrained in rq->cfs.avg.
> > >
> > > Once __scx_switched_all is enabled, scheduler_tick() skips
> > > sched_balance_trigger() and fair_sched_class is bypassed, freezing
> > > blocked-load updates. Stale rq->cfs.avg.util_sum can then combine with
> > > active RT/DL util_sum in update_idle_rq_clock_pelt() to exceed divider,
> > > inflating rq->lost_idle_time and stalling rq_clock_pelt().
> > >
> > > Export __sched_balance_update_blocked_averages() and call it on each
> > > CPU in scx_enable()'s per-CPU scx_switched_all() loop so pending
> > > cfs_rq->removed entries and task-group propagations are drained cleanly.
> > >
> > > Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
> > > Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Peng Huang <penghuang@google.com>
> >
> > Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> >
> > > ---
> > >  kernel/sched/ext/ext.c | 9 ++++-----
> > >  kernel/sched/fair.c    | 7 ++++++-
> > >  kernel/sched/sched.h   | 1 +
> > >  3 files changed, 11 insertions(+), 6 deletions(-)
> > >
> > > diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> > > index 10de6bd865e8..f7c573092e17 100644
> > > --- a/kernel/sched/ext/ext.c
> > > +++ b/kernel/sched/ext/ext.c
> > > @@ -9013,11 +9013,9 @@ static void scx_root_enable_workfn(struct kthread_work *work)
> > >                 static_branch_enable(&__scx_switched_all);
> > >
> > >         /*
> > > -        * Detach the fair_server bandwidth reservation now that the switch
> > > -        * is fully committed. In full mode (!SCX_OPS_SWITCH_PARTIAL) no
> > > -        * task will ever run in the fair class, so give that bandwidth
> > > -        * back to the RT class. The matching ext_server attach already
> > > -        * happened earlier; this only releases bandwidth and cannot fail.
> > > +        * Detach the fair_server bandwidth reservation and drain any
> > > +        * remaining blocked or removed fair load now that the switch is
> > > +        * fully committed and periodic fair blocked-load updates stop.
> > >          *
> > >          * In partial mode keep fair_server attached.
> > >          */
> > > @@ -9028,6 +9026,7 @@ static void scx_root_enable_workfn(struct kthread_work *work)
> > >                         guard(rq_lock_irqsave)(rq);
> > >                         update_rq_clock(rq);
> > >                         dl_server_detach_bw(&rq->fair_server);
> > > +                       __sched_balance_update_blocked_averages(rq);
> > >                 }
> > >         }
> > >
>
> I am a little confused; what guarantees this is called until
> rq->has_blocked_load == 0?

Nothing but rq->has_blocked_load is not used scx_switched_all() case.
This patch wants to make sure that the util_avg of the root cfs_rq is
back to 0. __sched_balance_update_blocked_averages() will iterate all
task groups up to the root and propagate the util_avg == 0
