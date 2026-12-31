Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752796;
	b=p8yX0k8KJ1kdAj9VU3TC1wnaKDFOO5a0ry6ayMqj4I9Fl3PIQkDKPb4ewhIHuqDQ7oDa
	 JVb9brUPmao1wj84M6N67k+128vFGv4N7XykBSfWV7H1urlURFXj2L0+JyWidVv0jjEll
	 9SRa1M0sNYj6kls8Hp5xm7XSh9SPeTAS2hewRyW2jfPHKsekkNNGVjd0Yp5Pb0+e9T+N6
	 3bIVj5AmalaTDJX3nJXs4OLIw6PP2vTRw9S5JQEpKEhWxE/TIVHcYsF+5ZQmqbpBZQMeM
	 Bf/vf6PUvvAFcYMUzqTMCLRvjlVavaqkmqYlE/mFYK7f5cr6gOK8mfsNW2XP2Lp0lNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=t6SSpUjhg9YnZtf1+w46blRW/0VC0HRfBMW6/3hlxgw=;
	b=y+PQPaSQ0l2MmQlG3czPi5Ir5gvxHn4/VOFDvE20sbiGq12tCADQLum8uaGjuIyPjUV0
	 gHjS3FY8Kwzbl+ZikvdSv/K8H/7cxtc4p2Nzs7NcFSP8z7GcSCKVZbQg+IAJFwNK2yqr+
	 k7ecWs6KY1PSfAge4CSERy9H63LConJapZE1BTQRsH+/HzmILLHOpmpky+ztpsQi37P0G
	 5AwekCWrfLaXqFjJgd5liuCDKZuRNHmqSgNUiexaKFvp7g88e3caUJLfSA2ZVftmPV4I0
	 Quoip7IChfYxhLQRk8x/zu/RLSFZNJg+XAnSZlxTVKABAF3idGaShIHy4Br6K8dXQDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZx8MugQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5391A606A683
	for <sched-ext@lists.linux.dev>; Thu, 31 Dec 2026 21:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5391A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZx8MugQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8156d20cso9990145e9.1
        for <sched-ext@lists.linux.dev>; Thu, 31 Dec 2026 13:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798752795; x=1799357595; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t6SSpUjhg9YnZtf1+w46blRW/0VC0HRfBMW6/3hlxgw=;
        b=kZx8MugQPnVFNGDm+15vwsfF871z/WEzMKAvWJ4Gl0s833DatKVJO8pHsf6VLLbb/o
         b3xyXbFDnrKzu0uTWB6+WmDtjs9WUDMaHBj49N/hCa15pY9ahK9ODuEKiRuTDH0q83Y7
         860fU8XT8fVPI4PvigKAoPZBRCZX6dQ5nzbERmMbDRC7cLXdQJB+lnmbiinwlz0E6YgY
         Xv5PiqQ8iCiNLAHRXctWJUukwILZTe7rWYN42tED+xkxmzlsMbPZBsjZs/70nxJKZHT+
         hLho3o6phlG+neQhIGshwTX0NyjE++GJ8MFMqaRF3W74FtyKVkSVSoM/Gw3yJsndL5LD
         pwuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798752795; x=1799357595;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t6SSpUjhg9YnZtf1+w46blRW/0VC0HRfBMW6/3hlxgw=;
        b=1mxO3jRoNr+e3wLGfwlaB5DOnBXDt6uSJDM5IM63KuUwlN7punbH+M8F7lMBtm+LRy
         Y/L25zLPrLhUL0xF2Vi/Sw8kS0jLm8Wk3fuyY8borMtFZgL+TH2FxqPQy68XqcrSNjo5
         G4Cxn99a7NSmfId8XteExQn8gthpEjUJux7Lu583XKmVNS5+DSVlRMV7ebrRdeV6IRIQ
         OavuGF88Ajhpp1q1Ht4o2nS3L7shONg401HLnj4uwuLjmoKafRXcElKYnDF4/LL9+HPv
         jDQ0PXJ/v/rnHNq2iHup7yGxZRTGLqBYDlriG5lJOlMRGsTraGHPaIyQa6LMylFGAJRA
         FsFg==
X-Forwarded-Encrypted: i=1; AL+hErHaR5hjq4QTnKpuS4dT/d/rYLbQR1YqBvW/of/JtoipZz6ErkUX5U3YnwT7CMCH0xqQ5jBDGCe393Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uEScJNMkVhRPMqBtd8e3f9IHCI42XNaPpI47NWLE2wytpR6xjE/
	XP9gIXb/8v9wD5ag5gYUYRng2aPoCmaqyo7qv+6rrpPEfQ8XcBoVQc60
X-Gm-Gg: AZFdTZczM2UmB0/g+YRRdiRQjPt7GdOfKeNtdSo+QZKBD2oUqK689ckjWVtQBwZWhxo
	dprEqOpSisaNQrISQT/BKlyZzgKXMybgq8PsFfvd7KMSTVc8Gr7uV/PimxdGYSd5jRqO2doluNM
	dvNDML8E4UJXmOBiPVRVr2QklU+14/xUnvKvxm099HWx+imt1P4tXJPQ0rYp/g5EeuhcPjCQp0p
	yGM3virxnPM6jiuRE9c1+ogiVZm3K4FWwVcZyl65o0R7mR53hbhf1sfASOzfeVTjel0UKuEFYUV
	JcARE/V+0Vukx3UXk9xmoMx5JwmI1uZkQ3AVphDLRSeVrM9Cdgq78FPdytGAV7arO3LJKlwUnK1
	w0eeyAxw+Nmtm4Mcc1QmkOryAHyawcuNwitAX0xEag/iq/UShNdvtVFmsEORERReIDnz9pe6/zN
	tVVFTP5AmVt7yqTRicLhsGNTr9EvxD+RuhRRxE26+1vTubmV2N91eIfV4UeVMEVVds9hbzTdxE4
	oOODite3R+01nlpktFJ/0E2xum5DXT73PVWE80QShVpsjEWYcACswh/Wi7+S3EWlfaz25zzSjMK
	SMU1JsMb1XhfaJeHYoM769TPJ8OGGXRHDaRAVjKETNZZiplBTOwDd3zuXK82DwXoU3pkYDtuwpM
	=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdcf88f4ccmr476441855e9.1.1798752794483;
        Thu, 31 Dec 2026 13:33:14 -0800 (PST)
Received: from scheduler.schedules ([85.100.64.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1187939585e9.2.2026.12.31.13.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:33:14 -0800 (PST)
Date: Fri, 1 Jan 2027 00:33:09 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, 
	peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Message-ID: <azayLaKWcRtLXs_N@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-12-vincent.guittot@linaro.org>
 <20261228110012.7959bf81@pumpkin>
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
In-Reply-To: <20261228110012.7959bf81@pumpkin>


Hello David,

On Mon, Dec 28, 2026 at 11:00:12AM +0000, David Laight wrote:
> On Fri, 11 Dec 2026 15:11:09 +0100
> Vincent Guittot <vincent.guittot@linaro.org> wrote:
> 
> > Add a push task mechanism that enables fair scheduler to push runnable
> > tasks on a better CPU instead of waiting for a CPU to periodically check
> > the system load balance and pull some tasks. Because the Push mechanism
> > applies to the task instead of the CPU, it allows us to account for task
> > specificities.
> > 
> > Also EAS relies on wakeup events to efficiently place tasks on the system,
> > but there are cases where a task no longer has wakeup events or at too
> > low a pace. In such situations, we can take advantage of the task being
> > put back in the enqueued list to check if it should be pushed to another
> > CPU.
> > 
> > EAS will be one user but other features like short slice task migration or
> > filling idle CPUs can also take advantage of it.
> ...
> > +#define SCHED_NR_PUSH_BREAK 8
> > +
> > +static void fair_push_tasks(struct rq *rq)
> > +{
> > +	struct list_head *tasks = &rq->cfs_tasks;
> > +	struct sched_entity *se;
> > +	struct task_struct *p;
> 
> I'm sure you can think of a better variable name than 'p'.

Nah, I'd say 'p' is alright :-).

> 
> > +	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);
> 
> Why min_t()? a plain min() should be fine.
> But I'm not even sure h_nr_queued is even a relevant bound.
> It seems to be related to the number of items in the rb tree from code like:
> 		cfs_rq->h_nr_queued--;
> 		if (!curr)
> 			__dequeue_entity(cfs_rq, se);
> which seems unrelated to the cfs_tasks list the code is processing.

Right, cfs_tasks is the list of the tasks in the cfs_rq and
h_nr_queued is the number of tasks in the cfs_rq. So they *are*
related. This is all correct if my brain didn't melt while not reading
code for 1.5 weeks tho...

> 
> I guess the intent is to avoid processing a task twice.
> 
> 
> > +
> > +	while (!list_empty(tasks)) {
> 
> This entire function seems to rely on the list being locked.
> Since no one else can change the list isn't it enough to only do
> this check once outside the loop?

Hmm. Well look here, fair_push_task():

	deactivate_task(rq, next_task, 0);
	set_task_cpu(next_task, new_cpu);
	raw_spin_rq_unlock(rq);


We unlock the lock first before taking the other rq's lock below.
So in that period another CPU could get the rq's lock that we just
unlocked and could remove another task from the list. It can't remove
the task we are looking at tho.

So AFAICT someone else could change the list, no?

[snip..]

Happy new year everyone. I entered the new year while reviewing
so it's an honour.


Cheers,

Kayra
