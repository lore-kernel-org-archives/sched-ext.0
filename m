Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544604;
	b=u+w8/ewqSwKF/8QM9HAr305jer+SFrlUJKMuR0oOF1D7P3OPgzqxwMWgxw4MPBDOz1yf
	 7dxlI4gbGtFyqgFPlJo3kU6JgZf20wEONGI/vS6A3NwAqFw4bHGLlbX+/Y0/Nb4P4w+Uh
	 vifB63AwylCaTSHFFVfYgeJm0VKNzy9jW6o+6XyJkKXKDITG54CyAWrMTzFN6bjlH5bNu
	 wfxdywtCYAMUkOaSgnTeDKCGpLpCtx1lRcwZXZgQQDU7vYWgekNN58eVsx4G49nuDCMj8
	 PDvbKgCoFjtV+uJzljqKyDlw4OUo+HeB7Gv7gqR45J1OhYQrXk8cEzBlMPEXJtKvVoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EaHdkjPqjI1Rr2ZCoy+POCB+ybGC2yveXchkntdPViI=;
	b=3zC9sIHSF/V4MHNt0qJ4A6YbGnWxARtGQ4qflHyVsuZTLxftEFw4HlejT+WFyqBOYn5V
	 w0RQw8/Nr6/6ch0s7Nw2P/qYhZEqzlqH+Uajem2dxdKNk+UMEwmkQeL7pDy19FsHYXuJV
	 qQ2avzJFcePsUfy+nx58JDqHeUf1j/tVIZ91xnzji1VniRbq1ZN3pyzHuzbKdRRhVf/Q6
	 hfyYen+MQQ87pqRcgu/4+EoFpGISuuvInux6po3UaWe3vUhm/MxIiBUsGx7BuoHJL46Hn
	 7RKVFqDrPHn57xdxctSWWR2l7+QCrhtinfrV1+q5VTMGUXvV/1x3kF7UmlOBlQJ4TOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gu7HNfs7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6713E606A323
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 21:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6713E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gu7HNfs7
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so13669f8f.3
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 13:56:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797544603; cv=none;
        d=google.com; s=arc-20260327;
        b=SaE1PjxSEPKv1Ksk27s/S4X7daifwApz5/2vDVYcf31s+g8lbDEFRG/37ES8SCYLDq
         yDmg61Q7Rzck2jb9la2fpDZyJM7QxPoTadg/2jz216K4IDgwiDxEMZx7uqjwTOJd+9j/
         6cl4gkUIl4FuEA8g+k48kZfAbS/qELNkyNsK3TqCHtrTftBD22L9d+xUWfXxLO+JqUte
         3QkyF71ZXF//fFh2b9i6RxQMwkOinBhRpjLWcgsH4JTxUot1yKefSSYyycu9lJ5wcsiz
         ygfn+a1SrPA+/X8r0zLHjCfs20MbsGoG3QwgXgj56s5cMaH7WiDwdUtZ+wprcop9d4Pi
         zUfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EaHdkjPqjI1Rr2ZCoy+POCB+ybGC2yveXchkntdPViI=;
        fh=0q2iyiyul8jZPU1UYqDfUC0RhjwxFifaz+G4Zzw664k=;
        b=M5l5Ierby+GynV/pZhAQ4w6ipyql1/3uFv6KTRvgSPoWZA+XyODYmfAN8Blkg9BWFZ
         TNDUVM4p0RyZCc8OccePUwqTR+BFH2iCTL3aXo/A4/j6bs1b8SaMYYirS8uxMVu30Owh
         qx/rM26BqKz52VhSWIb/FsEfOrNM18MkG+Sua/SMGQL124uY9aw++gpYAimJomYXzlmW
         SoZptCwnz6f7pPdnrDX/d8fw3TWFgOAiJESTzpD0IASONJUtTd/xrb7gxcRcDl97IQQa
         Sb7zffY/vOHlSvUrJPOYyOdoIF0CXJabY1G70npK65OAJHbOgOEoVr773aYAvzUNFeO2
         1NpA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797544603; x=1798149403; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EaHdkjPqjI1Rr2ZCoy+POCB+ybGC2yveXchkntdPViI=;
        b=gu7HNfs7XZsvfkRG8FSvkgpofDpgTpSrEmrD/jSNi3QwQIBCtEeTX4v0pNHlJRL/vt
         E1oiqZ5yJPJJ+NpRrhuE0uOvN4FcwKLRCGFXBwyMJpTMzu1XjlafzwsFYxwOsRdujDr3
         IgMI/+gDvXy4RbqTBvrnKyVtsSARYA53ktMZihLkESp8+QlL6+01qc2UjmuD1WvG27Tq
         gvAzVyEYbyjPyt2JhruJut2j8GalDwnINq2TN5hU454c0nRVzleoZnZ6QrqI+xhfqW6R
         jqMdnF0kTbJgea3L+gxZZKtWcIK+qaACzbutjqr+aXOkcEfb9DxyqfUhZCM47VVSqzlk
         /x8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797544603; x=1798149403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EaHdkjPqjI1Rr2ZCoy+POCB+ybGC2yveXchkntdPViI=;
        b=EqXnam/QyIFFSSUbAM01TaLgz1CoVOAbYS/Q5UVxs/1q38qEK4s8n0blk5PZjlU669
         KFKUrN+9fGSAaiuJq189E3lAE18sRE3PCRsvgxmYRiQ+cdZWgi80sSOtEOV600u56T0a
         1XiSq+EaghgdrB9Gg9c6/GztvV3PzJ5pRGl36XuvuLRhZz9fr19gKcdZzerdXtIpWEMp
         TA5SMxvSJAIp68IEWsDQDqBUPYQSexyHyONEDNGuxO1QKqagjPhfGOo3zT93xk09LR90
         EFw0CvaMdHwlwYvfmwGmYWSUgjRTadRJY4SdsORIr99GAyE4OE7FyyEItiaPDzTYMV1f
         o4cg==
X-Forwarded-Encrypted: i=1; AL+hErFGPQ4klOkhRSP/HY5UkpD7oJdHqIa/09Bq490/5qOjXv57/28aynqtLYD7OoVPuOuqllEUoTu1W5g=@lists.linux.dev
X-Gm-Message-State: AB4q+uGTt/Yvsr2VhtLatuL8eKXDuhchtrAFAVaNWEOekHqNlH5faP5y
	dlNs/EsnQ2Atrcpda/GU3PN6Sps19/EccjijdTkoji+rsNsS5dpuYV8G1ZIadLnBGdqDOrNfi+z
	zl7jvyVHZH7LJYdMNH6Xsg2Kd202gf4QhP8jbBJA=
X-Gm-Gg: AZFdTZec+ZGeKynsK5m9SPTvXFlvvlapdXvsGRAPJ7qT/CRlkyd04v1/mZoX2uSulkH
	jixVUwkUasMbGOOKDvYw7TefjsRVct5+XwYox0MwzdU+69GHZZFpFhtsi6zGIhHANeAr/bkjmXp
	8FFOeMMWMR3JXV9OsCHt6l1vXsnISimm7Melz06nLWEU0SAbX6mIkG34F7qRbUAp2rFzRdWcwZu
	gVt2cewPdRha/f57OuOcTNmOTntC0zxf/DGKdsILEwfYLbbVD0Xx5Z45PZtOsejGB+GIjWw+N/d
	Wv380kuHsqJoXsGuK6L/cZme1ePhFAbZdMhSyWK9nWsAdQ9fDjBJEZoGr8rInkACBcKtQg5ngtT
	uDTQtCWvZAvIO/rlCt9clo5zjI6O1vYaLgQin9sLZHivXWFbKAAYPlfCaZmQgi/7GXbo9vim3EB
	45yeyKZcs3kJ7kY07gVwr3hGAt/AWiQPQZkAWP8Fbhv28VlCWCUQWaHm1LpNuLalBTBkWlFbLp7
	ou28WC8DUlBeeAgWl+UhmIhKOK7U0dr5g5aK8+VqCsxlDyu9nDKxu0Q1r5YSKJ960OSugZxtVA0
	MfI5d+IcyxmslZT9xgCQ
X-Received: by 2002:a05:6000:29cd:b0:4e8:ce77:9a6f with SMTP id
 ffacd0b85a97d-4ec1d891d4dmr4210533f8f.14.1797544602303; Thu, 17 Dec 2026
 13:56:42 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217165341.2976299-1-arighi@nvidia.com> <20261217165341.2976299-2-arighi@nvidia.com>
In-Reply-To: <20261217165341.2976299-2-arighi@nvidia.com>
From: John Stultz <jstultz@google.com>
Date: Thu, 17 Dec 2026 13:56:30 -0800
X-Gm-Features: Aa3M54qKyBc0V32_7HCfhdHH2_388FGikytLr_FHCEitdL_KpSnwKR-Ihbzs3jc
Message-ID: <CANDhNCoscWBZeqS__jkJMysq6RLoPT7FLCd0V_vFFemY+SNPgA@mail.gmail.com>
Subject: Re: [PATCH 1/4] sched: Let switching_to() decide whether to keep a
 retained proxy donor
To: Andrea Righi <arighi@nvidia.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, Tao Cui <cuitao@kylinos.cn>, 
	Peng Huang <penghuang@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:54=E2=80=AFAM Andrea Righi <arighi@nvidia.com> wr=
ote:
>
> Proxy execution retains mutex-blocked donors on the runqueue. A BPF
> scheduler with SCX_OPS_ENQ_BLOCKED admits donors that block while it
> owns them, but sched_ext is not currently designed to pass it donors
> retained elsewhere, regardless of SCX_OPS_ENQ_BLOCKED. To enforce this,
> explicit hooks in __sched_setscheduler() and in the root enable path
> block a retained donor before sched_change_begin() records its queued
> state.
>
> These hooks don't cover every way into sched_ext. For example,
> rt_mutex_setprio() has no such hook: an EXT task that is PI-boosted into
> RT/DL and blocks on a second mutex while boosted is retained by RT/DL
> and handed back to sched_ext as a queued blocked donor on deboost. The
> __sched_setscheduler() hook also only triggers when the requested policy
> is SCHED_EXT. When the BPF scheduler takes over all tasks (no
> SCX_OPS_SWITCH_PARTIAL), switching an RT/DL task to SCHED_NORMAL, e.g.,
> via sched_setscheduler(2) or sysrq-n, also moves it into EXT without
> blocking the donor. In both cases, a BPF scheduler without
> SCX_OPS_ENQ_BLOCKED receives a queued blocked donor it never admitted:
> the donor is enqueued without SCX_ENQ_BLOCKED and, once picked, proxy
> execution runs the mutex owner on its behalf, even though the BPF
> scheduler opted out of it.
>
> Rather than adding more hooks, let the incoming class decide: make
> switching_to() return whether the class accepts a retained proxy donor.
> When it doesn't, sched_change_end() blocks the task instead of
> enqueueing it; sched_change_begin() already dequeued the task from its
> old class, so finish the block without dequeueing it again: hand the
> donor role back to rq->curr if needed, account the sleep and clear
> p->on_rq. The callers hold p->pi_lock, so the task cannot be woken and
> migrated underneath.
>
> On the sched_ext side, switching_to_scx() refuses retained donors unless
> the BPF scheduler admits them, which covers every class transition into
> sched_ext, so the explicit hooks can go. The root enable path also drops
> DEQUEUE_NOCLOCK, since the hook was the one updating the rq clock.
>
> A BPF scheduler with SCX_OPS_ENQ_BLOCKED now inherits retained donors on
> class entry instead of having them blocked. A queued donor is passed to
> ops.enqueue() with SCX_ENQ_BLOCKED as soon as the scheduler isn't
> bypassing. The current donor, like any running task entering sched_ext,
> keeps running without going through ops.enqueue(), and gets
> SCX_ENQ_BLOCKED the next time it does.
>
> Update the enq_blocked selftest, which checked the donor state after
> root enable, accordingly.
>
> Fixes: be8be8acb268 ("sched_ext: Block proxy donors before taking control=
")
> Reported-by: Tao Cui <cuitao@kylinos.cn>
> Closes: https://lore.kernel.org/r/20261112144935.583937-3-cui.tao@linux.d=
ev
> Reported-by: Peng Huang <penghuang@google.com>
> Closes: https://lore.kernel.org/r/20261122042605.2996910-1-penghuang@goog=
le.com
> Suggested-by: Peter Zijlstra <peterz@infradead.org>
> Signed-off-by: Andrea Righi <arighi@nvidia.com>

I have also been getting automated AI review reports on this, similar
to what Tao and Peng raised, so I'm glad to see this getting sorted!


> -#ifdef CONFIG_SCHED_PROXY_EXEC
> -static void zap_balance_callbacks(struct rq *rq);
> -
> -static inline void proxy_reset_donor(struct rq *rq)
> +/*
> + * Make the execution context the donor again once the old donor has bee=
n put
> + * and rq->curr has been set as the next task.
> + */
> +static inline void proxy_set_curr_donor(struct rq *rq)
>  {
> -       WARN_ON_ONCE(rq->donor =3D=3D rq->curr);
> -
> -       put_prev_set_next_task(rq, rq->donor, rq->curr);
>         /*
>          * A pick that dropped the rq lock checks next_class after relock=
ing to
>          * catch a higher class wakeup, see rq_modified_above(). Don't lo=
wer it.
> @@ -3856,10 +3868,21 @@ static inline void proxy_reset_donor(struct rq *r=
q)
>         if (sched_class_above(rq->curr->sched_class, rq->next_class))
>                 rq->next_class =3D rq->curr->sched_class;
>         rq_set_donor(rq, rq->curr);
> -       zap_balance_callbacks(rq);
>         resched_curr(rq);
>  }
>
> +#ifdef CONFIG_SCHED_PROXY_EXEC
> +static void zap_balance_callbacks(struct rq *rq);
> +
> +static inline void proxy_reset_donor(struct rq *rq)
> +{
> +       WARN_ON_ONCE(rq->donor =3D=3D rq->curr);
> +
> +       put_prev_set_next_task(rq, rq->donor, rq->curr);
> +       proxy_set_curr_donor(rq);
> +       zap_balance_callbacks(rq);
> +}

So something here I'm trying to work out in my own fixes series that
has been driven by AI reports, which collides a bit with your change:
I'm thinking of going back (basically) to proxy_resched_idle() instead
of proxy_reset_donor().  I've gotten a lot of different issue reports
that all come back to proxy_reset_donor() being called when a
rq->donor is woken.  Switching rq->donor suddenly from what
pick_next_task() gave us, to the owner (rq->curr), means we can end up
running a task that just blocked, or a throttled task (which can cause
list corruption), or with a sched_ext task where we skip
dispatch_one().  The older method of breifly switching the donor to
idle before rescheduling seems like the safest approach (though I'm
trying to recall if K Prateek's original suggestion for
proxy_reset_donor() this was driven by a corrrectness issue or
efficiency).

I don't know if that might reduce the need for some of the logical
changes here, or not, but I wanted to raise it, as this seems to be
the source of a lot of trouble in edge cases.

thanks
-john
