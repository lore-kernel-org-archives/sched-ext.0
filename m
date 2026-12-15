Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322065;
	b=NsLioaz3py/IljiM9SGWU4HJ/71L1qkWieW1CIPG97eICEywRNhD3NR6KXhAm3FQm8e0
	 wUz6+bddG6+GiTql6OhiaFkmuW5Yw9/0G5ozZGYG7RoyjRIw6/0RMCT3oB3sHkLnTwQv/
	 BBITV1zxvj7YdxgRlPPrBEF9jOTD7hZjdeEKoM6hKnYMRYdfhS0IimXZaPSgda3lRnN61
	 ZjgSzb7POG/w0t/chBozzLVug8D4lx2SRuQ1b43fFMcADw/oE4S1milsptyzI+HrGYmI/
	 /ds88V8Og8qqetwhCFbkWTb3AYs0N/JvD6h576aVoGYbdVs3IbM8hx1+sFAOC/ALF8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8HAd0THGs8emrWwJHi5ilsY0YiKJzTgE4aEBsa4G2uA=;
	b=wPXZQpMTnpiiUJUxWdN4xfYjorEYTKuSchOIQzU6bF1953qG4qToAv7U4gS+iIIk/vbF
	 U28QyZyHkzuA7Z5ShGVdf14U3ZNMTMPoZV/olxTVY6QusDr8S3ssmKbi/5kkeIy5p89Ny
	 m2cyLETMghxrAJ/ExOq2PtJSt5qyn0dUHshp3eH+3+OzDkJy8Q7xrS6X/WGkPEOWXUKvu
	 76SXw+JvL+QdSjznaOYTzcTX43PgQ028rIsLoUtC820bCXKrsRz40gv7g2G1mj/IOved8
	 d+i/ATdaUE724IdhR1hFDJF6ZupkoXICyjTFoH3WFWclfNFl6cvWfbQn2H8Oftc/Dbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FpwGUIFh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958D2606A321
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 08:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 958D2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FpwGUIFh
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso778923a12.0
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 00:07:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322063; cv=none;
        d=google.com; s=arc-20260327;
        b=MTX6DvP7hMP5XA9EXvjxqx3wIdhRMEjCvBWlyu4On4gUTiuNhEOLVncdoizgpN9u8M
         Lyq7v0IQnFlyIIOtcch5L4VPiQieJ/9oAE35qgw/lQvnwESYYb65VzjvMMtlutub7ZgW
         xbynGAJ8zumIJNrsDOGuB7XCa5A/XcQqg+fUJTTZLl5Y5NFzXBX5OMgInFq67dXQXAv+
         pbQXLS6Dl4C4v/v9zRqHfNopGtVpZxVAx8DegQbXPvG7sEUCVKPxtIAvT0n4zgRxJEP/
         SpsdU/0tK+xk+eFoJxnOwyKnznF4t1DdPlnUIRI6aVXgPrblIoxDSkw4u0UaB8SeShIw
         2IsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8HAd0THGs8emrWwJHi5ilsY0YiKJzTgE4aEBsa4G2uA=;
        fh=oIafKSddO4NJEBjnFZm7YhB2lG9LrayYSWCSqwdBNFE=;
        b=ZfhGS4iGJHZH1nysJFqR335pEaGr4iOyGoGhTyT27jaifn+Ayj4hcD12y9ZsGjlS8R
         vWi5G6fIlh0tfB6H050oWA4/e4MNDc8xbJMMSYDp7G3ADNHvvSRlVGnbjqXlfqGe7Ck9
         /L+e3CxlDo2AnRaa6k9V+ou6DS5WbjOiPtW7w6Vyij/DTfUtUddPFfZLJ8SDrqIyoEBl
         GNlM9iBsp98nBNaLpZMtU2c7maQGbmk2V1Sb+e83tU6tPvR+wkCGhUBrCzgQnVOPlAOb
         lueAAMJ61wdzSi/pojgbEM5tgiVDSAU5Y4byPDY8DJ0PL8Mir3aA5HA9b1nyx/VYl7S4
         /4Hw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797322063; x=1797926863; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HAd0THGs8emrWwJHi5ilsY0YiKJzTgE4aEBsa4G2uA=;
        b=FpwGUIFhaVg7xVvMxLSHVcm8djNhv1YVtdbcXRkQiCrWCnQq4PDw3WewoswyQYIi5z
         euurgF/QEAiagO9KGp1qoRqlgf+qz3fXBD+yYyy/ckZanxiHEKV8CzgHKS96AfJYb25e
         hbo4KUX6HTMS+x1t/ynidetXxna6k9HE860IFlq7HeApTFzUfvMavoLKXdxImfHFEW3X
         xLQFYfmp3S2irveu5XQPU6+PZ6fjjBK5HO5PSsH+uU+iW/iOWfPjMyW2jaSGW1Loi0n8
         U4aC13BMqo2J5oEwjxTWqh4ttNRwFDkHhXewuVNeKO06udIafrw7IKZn78m2NlBSt+8V
         CSqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322063; x=1797926863;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8HAd0THGs8emrWwJHi5ilsY0YiKJzTgE4aEBsa4G2uA=;
        b=GauedhZzKQztgERZHd6yROO5hQ+1ai9Q5fsjQAS633v5r3DjUnzR7IbBgdCSTdAMZw
         taO85aY4YPcDJ2giath3O/+mMvZQKiPOOtPe6QgLgUJpXTfYgNEF2k+m4I9kdGvOnlW7
         GxZ+xfPhnx7i5f36sHKPSBxYm/zxEGOv2QP1zcOxIvXUrg/5Rf22trMzDGeKToxtpsqQ
         b5CMGOBb+3gFPd/ESQ0tpUSC03tO0o7HVEEN7KoTt4kRu9s1lHSyBzd7dgkM0ZxHDMrk
         ChfQQAwc0kiqvs6yfl4iY0LLLy1BuZ7ZQtWOtOUSmVEDyIjLdDun2qBtj8sVFOREcK6q
         HVEg==
X-Forwarded-Encrypted: i=1; AL+hErEQ3+C7lAR0Cx2tKTODQ+5ppp+MHl3VgEuQQUoz3pLgtIdDX4TelC5UL7qp9JBf2DXOHm8GPQVOPnk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFZIqKGqYXVNZU2Og4C6QEhImsIG9WF1mUJfNLXgxwpAxUVn48/
	wvYr29QQh2M1Pkdk1nqB33h2+kKSNEYKmaUMuWFESaqOKeFG8Teyqvg1KVcpgAaFY3a5+m++Gi6
	YuB15CZT6FCdM8dubuPn+sg5Ghrr5UUbRtYfHPU66Dw==
X-Gm-Gg: AZFdTZcpnplOoJPGXqJEpfgKdOpxq/1oZQWMeI0yvLY7LmGyXRceg8GMciCcShfamVJ
	4g3tLxx3k4eRt4pTqoiKGJepztcRAjZtyWt+wjZ/0POE1Lzd4zeqe1g5xHLN4BYifVL2DiDTHmY
	UGycLwyMr0ETmDmDKidO1AAxuKwwlVrlg92V5EXBlGUkVAz3E+JFrqOFPKYdCOllRXABSJqzI2Y
	sDfPuDCtzTFL5uXpuVQVy9C+Wpi3wloLz18L+MSRAx0xAwJ1EvXhdVETrVIr6jvzc/eNTI4VrK3
	xk/r8UVkY9fw+dMpFN5us6Wv9ZtrnktBONTkNGPflY00i3HKerS/LYACT5Tgvqkdvo7/2rQ66fC
	3PFmfpgD3VDlGn+EnYC8n34bNvWMcNN5pY6QLhqKUPM8HxsWSvV7wPxeZfrupJA7fysh8ZyULJc
	+72Jhzh6lViBKNbg==
X-Received: by 2002:a05:6402:c6cd:20b0:6c7:cf16:faab with SMTP id
 4fb4d7f45d1cf-6c7cf16fdcdmr600498a12.11.1797322062933; Tue, 15 Dec 2026
 00:07:42 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org> <ayAUZrRcVaOU1I3L@scheduler.schedules>
In-Reply-To: <ayAUZrRcVaOU1I3L@scheduler.schedules>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 09:07:31 +0100
X-Gm-Features: Aa3M54rtgYTDk06bR1eDuSLSgm-jIsnCzEgmBwShN_STgTO2tQyJcZQR9pfsfIA
Message-ID: <CAKfTPtAosLFJCLF0PvhULyYiuk5SKM-zbn2uOXW+t7kaOeXjOw@mail.gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 22:00, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
>
> Hi Vincent,
>
> On Fri, Dec 11, 2026 at 03:11:01PM +0100, Vincent Guittot wrote:
>
> [snip..]
>
> > @@ -8258,7 +8280,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >       }
> >
> >       /* Wakeup of delayed tasks must be handled above. */
> > -     WARN_ON_ONCE(!task_new && se->sched_delayed);
> > +     WARN_ON_ONCE(task_wake && se->sched_delayed);
> >
> >       /*
> >        * If in_iowait is set, the code below may not trigger any cpufreq
> > @@ -8268,6 +8290,9 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >       if (p->in_iowait)
> >               cpufreq_update_util(rq, SCHED_CPUFREQ_IOWAIT);
> >
> > +     if (task_wake)
> > +             clear_entity_local_lag(cfs_rq, p, flags);
>
>
> nit: Wouldn't this be better as clear_task_local_lag()?

Yes, it was in my list of change but been lost while rebasing
> I would be ashamed of myself if I didn't tell you this nit.
>
> [snip..]
>
> Now. I already covered a similar case on 1/20. Here, it is the same
> case:
>
> We have 2 tasks in our cgroup TA and TB. TA is on CPU0 while TB is on
> CPU1. Then they get throttled and TA gets pinned to CPU1 so it early
> returns in enqueue_task_fair() when it migrates. So
> this clear_entity_local_lag() thingie does not work.
>
> Then both TA and TB get unthrottled in CPU1, we
> call enqueue_task_fair() but this time there is no migration flag. So
> clear_entity_local_lag() just look at the vlag_seq value of TA from CPU0,
> and compares it to the idle_seq value of CPU1. And that is a bug.
>
> If I'm not missing anything tho.
>
> I thought I found this first until I looked at Sashiko's review and
> well got pretty annoyed. Ugh.
>
> Prateek had a similar issue with this throttling stuff too.
> About when every task on a cfs_rq gets throttled, we count that as the
> cfs_rq going idle.
>
> So I had some solutions in mind for both of them.
>
> The one that I chose is to reset the tasks vlag_seq in tg_unthrottle_up()
> so that we don't reset the lag of the unthrottled task for the time that
> it was throttled. This fixes both issues in the same time.
>
> So maybe we could do something like so:
>
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index b9394d6e270c..4a74b8de6fe6 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -7236,6 +7236,12 @@ static int tg_unthrottle_up(struct task_group *tg, void *data)
>
>                 list_del_init(&p->throttle_node);
>                 p->throttled = false;
> +               /*
> +                * Do not clear lag in clear_entity_local_lag() for
> +                * an unthrottled task. It was throttled so it was
> +                * waiting for CPU even when the CPU was idle.
> +                */
> +               p->se.vlag_seq = rq->cfs.idle_seq;

Let me run more test but that's look reasonnable

>                 enqueue_task_fair(rq, p, ENQUEUE_WAKEUP);
>         }
>
>
> So I decided to run some tests. This review is getting too long. Hope ya
> didn't get bored reading :-).
>
> I'll again use the same thing that I used on 1/20 for migrating TA. But
> this time I'll watch idle_seq and vlag_seq.
>
> Well yeah the bug happens. The fix seems to work. Although I didn't
> prove it. I could run more tests tho.
>
> What y'all think about this? (Prateek, Vincent)
>
> Now I'm gonna sleep. I'm probably going to worry about 90% of the things that I
> wrote when I wake up.
>
>
> Cheers,
>
> Kayra
