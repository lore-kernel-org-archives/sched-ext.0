Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258766;
	b=RtxpRPnO7JIUlxXV6LCzZXIPy1VwHs/QYQYQH0nXeEZQRl+1dwELR/RbiFFxoMf95nZU
	 5zHX9mQH4yuUPZR7bczGclX61x2rs58/fO4STfEQzfT7JA/7FupXsUUUrNelIRvr2XGFh
	 S1xKD2NYHcQq5iDcMrrLSrOjbB+kxxgJPNe+UYsd2l3RfaNCAF10yKa7AJYMC9/76Ngbk
	 F68GwSaf0vxBiwl+5o7/hPhpfruKGXm7RG9PxxaWSl6EUqcUaaH9afHMxBpT3L6ZvL85X
	 v1cgLAZX1qxoLHU9F52hi9MxJghuU1WoH/hsYraZ6147hrQ9tWQMJTdGEO5XXcbsMuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=j5l7hsuBEO95vQCkenf8BmGXw/jniX2CJuYQffy4FKI=;
	b=20M3D7nJ4NIv4iSa4x5T4A7sei0kj+eeYGZaZKKBpOYRFaqkzDZL1V72lAgN3wLtg2AW
	 hOvtF+BlJBwMzRctRj2XOeyApCXhD4geKmMSkNAYcAsdBtj3LXJABL/R9MBkD4haweUYF
	 bpxGVyMLvbNSf9d/0tLMYVTKB0FH1PTBhZ2Fh4Cq/awoS8QbAncVgiWfp7715IMWdQWeL
	 OQ6ldl0QYXU2SYRRkDZekcWU4mWOIDHeV6hhVgOUfZ9QsxIt8E972Hud3ti7c7QsMCrx5
	 AcZ61YeGP8tTAlos6V3R3Z+lmxRvEIL+WQ/blaPjnudeg3SaphnUpZcxHZuN/yaraKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=k7P+Fi4Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD02E606A327
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 14:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD02E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=k7P+Fi4Z
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so1574013a12.3
        for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 06:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258764; cv=none;
        d=google.com; s=arc-20260327;
        b=RthhOcFYfCgHm4EpzLMRGvJB0ukhgrqUBc7QPIDMYnnaKv3YUWqWCn7THgzimOSroJ
         3B83UGr7P/miRO3qyYvPbWdeRGGNefdV4CAAks1AluPYkDdBRJy8RCEs2j5royxgOqfO
         OMpa18/Pht0dgOoXYBtTP4cq8g7qyH2Qc9Xb1y2SyJZ60Tz7JDwklh/PLZGyzy62dJg7
         qhGNeY9IZIqvV4qyQAVSa+6GIHST3LOZkJq9NLHzGsfKGuzelNIz4mcBQ6iMa0XEZxUr
         pVBKvFc4dOYuBjtTTeFockX28Dsj1onAjtztMZNOVtIG+9o9qWqLzUrg71mQCvO7Fd1s
         3qiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=j5l7hsuBEO95vQCkenf8BmGXw/jniX2CJuYQffy4FKI=;
        fh=tVptcDlRz3V6hBctRFgLvrPoWMQvV1rEr6hPHGiVQx4=;
        b=Nl0tEAHq7xPXxihM9sp9jmDOChIwJwUBva9aJx6M8ghQZKCnxdglOmrgBatnOhbBhN
         jgfuwE5EA9XVIvHlEHLNEw7i09VUb1AVHVGYQqo7K41G7RdI19MS96JuDgt6L4kuZSm5
         MjQVHdGkAjxoGqHwa05WLPWKYh2k86L6KeSduvDHxhasnBhmxAuTMV3r1RL441Vu4/d+
         SzGfY3dfMkVryYxY1xAq32glfZeX90H/vUnMVc0NX7XSz+14FAaQOGfqjUibpF+kbl1M
         ivP/r/5DZeIlvTf7vdJTTdwmsdtbtIpZTC3Bdn33nQtIWyg+dBCKhVTbRbQLZtRAxqUo
         hbWg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797258764; x=1797863564; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j5l7hsuBEO95vQCkenf8BmGXw/jniX2CJuYQffy4FKI=;
        b=k7P+Fi4ZBqDt4ksRGyt5/2MO2l2gb1+bLSzevgCMoXVHp0BpM7fVRrves97UwR6yBI
         gwnEgZ+h4OGC+VZSy7hA/DNKPbiWLMiB8UCpFaQumFxZwGjf4k4gRyEObUX37V0GiE64
         eVghVedYopdZPyJyJyo3IqzpueuPVmVZpDkwmmTcO355KVgLzU13gewYEjya/7ybQm9g
         belheTkeP8t5n1lBcUdcoCkKFYgOlRHqvy+oOCcEJ0OIpjLXVQquw9xt7bTVJQC6mW6+
         83Pbruo3sHzFwPjEcAejXqraJPF+pN/nhveNz955HNrI2wfVirzd+TE6OVU0YaaRXjFw
         XfYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258764; x=1797863564;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j5l7hsuBEO95vQCkenf8BmGXw/jniX2CJuYQffy4FKI=;
        b=GSr1dJWaGtwSREnCoeRgdOsiSaoCPWBmHRMilhTi7bsm7a3xq7bBrxExrQe7DykTdg
         HTgSBj+c53Vw1c00l/kjVkTJe0m2/E7TChN8I+1oEDjLJ9sIo5ps9FGoyw5vCcnrZPTQ
         I4jzn9To/N2xFAdPhnqGUeB02GnqF4c1exAvhdUbZ65rxILennGVv5VvAszNhd/CVARK
         PoirX8SRPBfCZ4N7ozGicxvJc4oRTDuq9szFa5YkM7ada35AXYf3DLV7cCmVFm3iGSXy
         nHu/Nl83PHPaXT48E8qTTq+/wD0UFDeoh0EzmEe9YoIIpf6ZyjE+woMvDdNQymhyGjEa
         PnYw==
X-Forwarded-Encrypted: i=1; AL+hErH4REVfigBfyioqIATV1BBUksTly71Gz49pmhsAImJs3Mh2R+wWU90kJmvHG0z+Wo9dhqyaD6W1mSU=@lists.linux.dev
X-Gm-Message-State: AB4q+uELL7aIgBJ2zJuOIg5rUPWLcAJjU0JmfGllWYGv+uYocOClKadn
	8VXuh4tLC0nYVf0WyfnzMcO43rGH1uWRMPTfZBG+M0imAdzjSqnYX5CgBuD5g168pPOqf5F7O/B
	479+jJCcDQO2FlPBQFsxfjkyfUtQjhD9F6x3A369b3g==
X-Gm-Gg: AZFdTZfkbCgloFO38XdhnSVuZWV65VF2RBXTO+fBWwSGMSV26ysBWQdO5BH4OQwOZaN
	X3csIpAJitXCWpBNa6Osse26B600iPvkOeFiDqrvi5k9Tjqypw/oG5Itr6VvX7AEPEaK7nXQo93
	j9FFSpVB3HRQMU6qDqhuBBTS2q4YvGhR8mITAKhZZk6T71BwFPlQCf1P+nEu8varZDNV7oeTQs/
	Z0YGVXHgyz4GvcUSOnOpLWSBFXRRz2g5ha4vKYdAlbsPwdqWt3Reh+c6iW0XVwgulxHJNexLam2
	w5Bxn47k5XyhZ9qgODIkoW/twP698yXAiLH97Zc0QYWGQVsaqNFV0SwVuDA8k/wLf9vJdPF6p4l
	POcPij/P8oKrHa1yWCYmG+JtZWXyJ+WPz2qGbMhgKhZixf6PKnfnP5wvrSePy8ORtIG4X4ouStU
	F76karT1XpBRE67OU=
X-Received: by 2002:a05:6402:90a:b0:6c7:7391:74c3 with SMTP id
 4fb4d7f45d1cf-6c773917578mr60228a12.19.1797258764068; Mon, 14 Dec 2026
 06:32:44 -0800 (PST)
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
 <20261211141119.1442608-4-vincent.guittot@linaro.org> <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
In-Reply-To: <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:32:32 +0100
X-Gm-Features: Aa3M54rZc9EyFSY3nTDbwD355WLlIJHcJoDe9a2NJL-neuBmrWLhgNlL7WXv1nQ
Message-ID: <CAKfTPtCJmLBqS+BJ06i760GGSCXdQRb8oMUQ=RBEENZe-7qRhw@mail.gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: Tim Chen <tim.c.chen@linux.intel.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 22:30, Tim Chen <tim.c.chen@linux.intel.com> wrote:
>
> On Fri, 2026-12-11 at 15:11 +0100, Vincent Guittot wrote:
> > When prev CPU entered idle while a task was sleeping, we assume that the
> > latter received enough running time and the lag can be cleared similarly to
> > what happens for a negative lag.
> > Track CPU's idle phase and save it when a task goes to sleep. Then check if
> > the local CPU entered idle while the task was sleeping when enqueuing the
> > waking task.
> > This only applies if the task didn't migrate at wakeup.
> >
> > Suggested-by: Peter Zijlstra (Intel) <peterz@infradead.org>
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  include/linux/sched.h |  1 +
> >  kernel/sched/fair.c   | 34 +++++++++++++++++++++++++++++++---
> >  kernel/sched/sched.h  |  1 +
> >  3 files changed, 33 insertions(+), 3 deletions(-)
> >
> > diff --git a/include/linux/sched.h b/include/linux/sched.h
> > index 4b592b2ad58e..db6ba89e4de8 100644
> > --- a/include/linux/sched.h
> > +++ b/include/linux/sched.h
> > @@ -593,6 +593,7 @@ struct sched_entity {
> >       u64                             vruntime;
> >       /* Approximated virtual lag: */
> >       s64                             vlag;
> > +     u32                             vlag_seq;
> >       /* 'Protected' deadline, to give out minimum quantums: */
> >       u64                             vprot;
> >       u64                             slice;
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 77f0e1ba141b..6a7c7f1ce772 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -909,10 +909,32 @@ bool update_entity_lag(struct cfs_rq *cfs_rq, struct sched_entity *se)
> >                       vlag = min(vlag, 0);
> >       }
> >       se->vlag = vlag;
> > +     se->vlag_seq = cfs_rq->idle_seq;
> >
> >       return avruntime - vlag != se->vruntime;
> >  }
> >
> > +static __always_inline
> > +void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> > +{
> > +     struct sched_entity *se = &p->se;
> > +
> > +     WARN_ON_ONCE(se->on_rq);
> > +
> > +     if (unlikely(se->vlag == 0))
> > +             return;
> > +
> > +     /* Lag of migrating task is handled during migration */
> > +     if (flags & ENQUEUE_MIGRATED)
> > +             return;
> > +
> > +     /* CPU has been idle in between so the lag has been removed */
> > +     if (se->vlag_seq != cfs_rq->idle_seq) {
> > +             se->vlag = 0;
> > +             return;
> > +     }
> > +}
> > +
> >  /*
> >   * Entity is eligible once it received less service than it ought to have,
> >   * eg. lag >= 0.
> > @@ -8228,7 +8250,7 @@ static void
> >  enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >  {
> >       int rq_h_nr_queued = rq->cfs.h_nr_queued;
> > -     int task_new = !(flags & ENQUEUE_WAKEUP);
> > +     int task_wake = flags & ENQUEUE_WAKEUP;
> >       struct sched_entity *se = &p->se;
> >       struct cfs_rq *cfs_rq = &rq->cfs;
> >       unsigned long weight;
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
> > +
> >       curr = (cfs_rq->curr == se);
> >       /*
> >        * This can actually happen with CFS_BANDWIDTH, a task can be throttled
> > @@ -8306,7 +8331,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >        * into account, but that is not straightforward to implement,
> >        * and the following generally works well enough in practice.
> >        */
> > -     if (!task_new)
> > +     if (task_wake)
> >               check_update_overutilized_status(rq);
> >
> >       assert_list_leaf_cfs_rq(rq);
> > @@ -8412,6 +8437,9 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
> >
> >       sub_nr_running(rq, 1);
> >
> > +     if (!rq->nr_running)
> > +             WRITE_ONCE(cfs_rq->idle_seq, cfs_rq->idle_seq + 1);
>
> Hi Vincent,
>
> Two questions on when idle_seq is incremented.
>
> 1. The increment is only in the fair dequeue path. If the last fair
>    task sleeps while an RT or DL task is still on the rq, nr_running
>    is not zero here. When the RT or DL task leaves later, the CPU goes
>    idle but idle_seq does not change. A fair task that slept before
>    that keeps its lag. Is that intended? Doing the increment where the
>    CPU enters idle would cover all classes.

I moved back and forth on the condition between rq->nr_running and
cfs_rq->h_nr_queued

With cfs_rq->h_nr_queued, we inc idle_seq when a DL/RT task is still
running and the fair task migrates

>
> 2. v3 skipped the increment for DEQUEUE_SAVE. v4 does not. A
>    sched_setattr() or a nice change on the only task of the rq does a
>    dequeue and enqueue pair, so idle_seq changes though the CPU was
>    never idle. All sleeping tasks whose prev CPU is this one then lose
>    their lag at the next wakeup.

There was the case of switching to another class. Maybe I should put
the inc in idle class when we enters idle. Although with forced idle,
we can still inc cfs_rq->idle_seq whereas some task are pending


>
> Tim
>
>
> > +
> >       /* balance early to pull high priority tasks */
> >       if (unlikely(!was_sched_idle && sched_idle_rq(rq)))
> >               rq->next_balance = jiffies;
> > diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> > index c6337416d03d..7a44f208be4d 100644
> > --- a/kernel/sched/sched.h
> > +++ b/kernel/sched/sched.h
> > @@ -696,6 +696,7 @@ struct cfs_rq {
> >       u64                     sum_weight;
> >       u64                     zero_vruntime;
> >       unsigned int            sum_shift;
> > +     u32                     idle_seq;
> >
> >  #ifdef CONFIG_SCHED_CORE
> >       unsigned int            forceidle_seq;
