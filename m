Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282051;
	b=Y8eN6Q95f2mFSCIQ3uXaP0RKEAlzyvBt2gsO2/bbqGK9rq7ghR/5Lxql/krV8H7xbS5j
	 jimT3E0GoI/7TGio40YqW5zem0PNujZ3F5cZyaze9kF/Q4dcGAqsCR/kNxd1pLoVVOTJx
	 W8S02A4KrVZxO+ouTaF3sXgqNggG8/UHDrLDrnPs3sIZndExNGzika5SxRM5BafuS2eGQ
	 qMA5Cf4DYpaZ9EVrXbjPJVrESi2k4HfS7v9/OO6mLXQLjiJskjecS8NVDn6/z0pwHyOyJ
	 vN7JAIfAgdhVWOsjHeCiNd2E3X0bDfGygPyAdmxvKAeaYXzncMuDzS1S9xs0Fo/CEtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VlyihQVBrNQpKdWMe3W5UQZbnHNavMognqKCMzyzcZQ=;
	b=NSqt0MBfnpbrIW6K5AtX3oGrNapZsNma9rIxoS31iFDbagKm0UzJgeP04QKcuX2QUTSO
	 N0ieEgeFruP9DSfu04TcXuHecxIdQfYp1HYz1oXegqDiWW3tuL+7Rx6wYRYKlW8mSXesP
	 akg/dEm2hD4+Aw9+06URV1pvJbvGl9QaSG+jM3REqHxceEWOV/cEIhn6GpQ0Sy7u2D3R8
	 lR3UCXaN2NXYWTdyXDHC8YYIuArQFmQwR4qHHpumhFUTP4u23rDKzWflnrGUhj8DKdBpf
	 fIAwUmhAeeMS2aqWmZ2uGJO62MnIyODOsj9iplZdPfMUtA1CYxtfdqYPbPAgaMmUw6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oplYjevz;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB14606A33A
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 21:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB14606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oplYjevz
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd87fca09dso111245e9.0
        for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 13:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282049; x=1797886849; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VlyihQVBrNQpKdWMe3W5UQZbnHNavMognqKCMzyzcZQ=;
        b=oplYjevzv2g6IJx+PDBeWFhdveUhwsmRsF006l+1NLxdn8H6FYgRbW92sGz+d3m/tZ
         QVsUBLXXiFh+0NOeDUXnsDG51Qn7r087sYNoKmnpeB0Pv/aS4on/hMWqpfN5/rPMASJ+
         RTQWOkzREDZYZCTxvsuTfwz4lEOqG2giitBCJfOznwsrK4xiDkUOu/KwRcU4ZHp36vnl
         vKNqriLxcSg1FAIGycAcPvO5ihpKTneTJhxrqGPbUhmEGqUJE3pvACkA0UgmJfH1vKUV
         T8xD5ljAHMnCH3nH/rGOEPhPXB5bA277boJJRYXks8OSi00QJESMJcBLpKD21CG7zm/9
         k7ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282049; x=1797886849;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VlyihQVBrNQpKdWMe3W5UQZbnHNavMognqKCMzyzcZQ=;
        b=FU++HuJ25cobYTkKX1eTfQI0rqNyjo0qy5kBJBhnhywTXpoJDGzPsE7Q3w+wM3RAjb
         fT6vPh0IulM50g0eOOrFruxystvRIteDWK/zLH+qsVD0dyos6+IWfYxseZn6fMVBM4u6
         pNl/E1AwzqU3B4UJ/aa+U+Lf0/ctCHEFlBFEx3RcwTJVo/IVPILEqfVjd/e654Wn5IgM
         cObNV2vLU+YcvTBkzEnMbr5KtirI+bZg3SSPaypk401xpqT5aBhm2y5LgBcPf398LBK3
         B1j3OicdmjHuDN7QSQHtVR501VXnhZR5soMMdF72vPxB3YAG4IlpfVUZ0Ir3tGbutAgP
         bg1g==
X-Forwarded-Encrypted: i=1; AL+hErGKmy/X8a5Gs5WOsfuxb9GXO3JOjMk8SY3jcKpv31cReX1bWpvec/neK8U0zzfiQdvMbAb6F0BREt0=@lists.linux.dev
X-Gm-Message-State: APuU4Z94gWNqYBSpDhpvjZd0DYpls/mx3TqB2z2AxYiXDkIXD02V8HZk
	DhVTobQ/9MBKEhHCbjcThBCi4K1NVmBVQd/iu0DHMwMVw3PPeFRmsSH3
X-Gm-Gg: AZFdTZeXpUarWOjBypauzPxqD39gB4SuO2XxiD0lnsHuE4fytbjSvNrAwyi4u3h5nFY
	MUvy5plTeHnNlUq6tvt9itnvwPl8Tv5NE8dQidClsUyMLnwD0GbO/HzSyfNYpXCo2moT9Jw5qks
	oH0waOmz5nrH8pMtanTnvtPJXstCA6GQfhpPr6mopMMZ7nGHd9gPWHLNsDekP3YmjR19Onr9W+E
	mL6H16LSlQRaxbvl+hgKcIdXgKyBWcDv1j3cM6g5g4BxHTkCkm3LkooZKi0yH1byA5zLgd2LLjl
	NtnK+7c7a0w6M4LZZiGRx6vHVFZ6jelXCIc2muu8GSbltcqG5UDmY8i52nK97ZO6t145M7Dimyq
	hItvGYCufaDnKuNYVG868XtD/O4do7vnLjKK+kjAMLnn5aEyEyt0DjKNA4FO11E+IecqjRH2WPf
	ek/m468+hS61pKQSq7c4pWdrXz0oKEh4hUYylGrrNaTcWuWPtCFXOwoRnt+WAGq0AwCMJ9S22O3
	kYb41L81hFvfbFm7YPEBWArAD2UOohOODpBONTokV4UPRMJodE9/wK0CRmVhE5vw17xUnHjyYSj
	5k/IrRX4DnK5odjycHGJdDe9X6uZJ56sR2n2cBZxX59XveSh8HjTD5mysNaa6k5WZ1/84LO4IHQ
	F+A==
X-Received: by 2002:a05:600c:5397:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bc318500f5mr162273605e9.0.1797282048737;
        Mon, 14 Dec 2026 13:00:48 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8972966asm20624255e9.6.2026.12.14.13.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:00:48 -0800 (PST)
Date: Tue, 15 Dec 2026 00:00:44 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayAUZrRcVaOU1I3L@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-4-vincent.guittot@linaro.org>

Hi Vincent,

On Fri, Dec 11, 2026 at 03:11:01PM +0100, Vincent Guittot wrote:

[snip..]

> @@ -8258,7 +8280,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
>  	}
>  
>  	/* Wakeup of delayed tasks must be handled above. */
> -	WARN_ON_ONCE(!task_new && se->sched_delayed);
> +	WARN_ON_ONCE(task_wake && se->sched_delayed);
>  
>  	/*
>  	 * If in_iowait is set, the code below may not trigger any cpufreq
> @@ -8268,6 +8290,9 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
>  	if (p->in_iowait)
>  		cpufreq_update_util(rq, SCHED_CPUFREQ_IOWAIT);
>  
> +	if (task_wake)
> +		clear_entity_local_lag(cfs_rq, p, flags);


nit: Wouldn't this be better as clear_task_local_lag()?
I would be ashamed of myself if I didn't tell you this nit.

[snip..]

Now. I already covered a similar case on 1/20. Here, it is the same
case:

We have 2 tasks in our cgroup TA and TB. TA is on CPU0 while TB is on
CPU1. Then they get throttled and TA gets pinned to CPU1 so it early
returns in enqueue_task_fair() when it migrates. So
this clear_entity_local_lag() thingie does not work.

Then both TA and TB get unthrottled in CPU1, we
call enqueue_task_fair() but this time there is no migration flag. So
clear_entity_local_lag() just look at the vlag_seq value of TA from CPU0,
and compares it to the idle_seq value of CPU1. And that is a bug.

If I'm not missing anything tho.

I thought I found this first until I looked at Sashiko's review and
well got pretty annoyed. Ugh.

Prateek had a similar issue with this throttling stuff too.
About when every task on a cfs_rq gets throttled, we count that as the
cfs_rq going idle.

So I had some solutions in mind for both of them.

The one that I chose is to reset the tasks vlag_seq in tg_unthrottle_up()
so that we don't reset the lag of the unthrottled task for the time that
it was throttled. This fixes both issues in the same time.

So maybe we could do something like so:

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index b9394d6e270c..4a74b8de6fe6 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -7236,6 +7236,12 @@ static int tg_unthrottle_up(struct task_group *tg, void *data)
 
 		list_del_init(&p->throttle_node);
 		p->throttled = false;
+		/*
+		 * Do not clear lag in clear_entity_local_lag() for
+		 * an unthrottled task. It was throttled so it was
+		 * waiting for CPU even when the CPU was idle.
+		 */
+		p->se.vlag_seq = rq->cfs.idle_seq;
 		enqueue_task_fair(rq, p, ENQUEUE_WAKEUP);
 	}


So I decided to run some tests. This review is getting too long. Hope ya
didn't get bored reading :-).

I'll again use the same thing that I used on 1/20 for migrating TA. But
this time I'll watch idle_seq and vlag_seq.

Well yeah the bug happens. The fix seems to work. Although I didn't
prove it. I could run more tests tho.

What y'all think about this? (Prateek, Vincent)

Now I'm gonna sleep. I'm probably going to worry about 90% of the things that I
wrote when I wake up.


Cheers,

Kayra
