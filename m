Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807159;
	b=K2wmHsEzaaPC7LtCJ5+qLE8pSOHW1iY3S0WPDexzvDwnSeib1iAinII+cP8KewNB6cHR
	 At4SjUfMVdPd86ZePfmmrgpozs396JMZlCnlO8pL+B8GYTubeUh8t+UyC72gBdKrFegcd
	 ANlL9tb73m6dCXuABRjD2+LWqBCBJEZrw4AxWtjMCjmU81D2wbefd24VRGwBvSXE9Gygc
	 QhDXDFaYyRl+cpRNzyZAxqMl1rDQpbdvr62T1pyDxskzvCIGMcZj6UXnUeouD2pmVlI0u
	 dJSGNrU5/jKyHk+GtqXDFZEg+UxdkdLZDPDotjfgLmf9N+Yfh+gtNf9aaCP5p+7KNPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0ZK+IlszHrzCauCpwLVrzaBF9XV3IHG/vDI787jpPf4=;
	b=r3ygL0qoy113CwUubZws8/uktjVBuUJZZP6/vRoOTvqXw4tUJyvkBgy/pGEMkxVSpEgZ
	 IEPpz6johpFUdnA4VE2Mkz8V8VUZPs1RJqjTNgcVKvs3yN4jbHndLBgI6Oj6ZPvdQJoJc
	 CW6PBA0iKF0VohV7vnHwJ2r2vzak2rprMQcQ5swM2rIlKhzXY+lCHRPhtN0E9fMLLGVKR
	 +/pKYjhEJ34RkfUGkmejD+11/LFYocFPiBNZMdJ4in7Bwi1j+FjKVj3bGYfoqNKvC1gqs
	 W7eNKwAffDeJeqYexFbfDWvh8sQO9jpEFQG+vBc0JUxWKRxn0pfybpF8u7NLwMMhuow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyw6UyVo;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEAE606A684
	for <sched-ext@lists.linux.dev>; Fri,  1 Jan 2027 12:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CEAE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyw6UyVo
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf39370c4cso4557945e9.2
        for <sched-ext@lists.linux.dev>; Fri, 01 Jan 2027 04:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798807158; x=1799411958; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0ZK+IlszHrzCauCpwLVrzaBF9XV3IHG/vDI787jpPf4=;
        b=iyw6UyVoaibR/nw3G0502fTmZfIdcS/+VxjRpfoJbM2eOnOaplk6ry+aWP1b3JMy6F
         UNw1+L4kFRQCSIph3Fz5rOxpF+Z5dqqFdvjqux05Yo2pJ0L9tBdsQFX0oQ5apWdSgc2q
         1Z4zzKLu/77f3id8KlgOdYgawa1eNPhThnWAsSjWIBrqL9wYajH0nGXs1hYxLQWpASTc
         5eEYtU3WiYrHx3j2mzWLKEOqcAuwOg/DXq9tnnCo/VUdMUIiJL0NZduJX3XwiqluWffV
         O8JUmCuxCWfv7AaPpuexEyl/kW34NJoXQDBlkZKCkbeqFDNKGnyrH404mGisamolpPlQ
         BalQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798807158; x=1799411958;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZK+IlszHrzCauCpwLVrzaBF9XV3IHG/vDI787jpPf4=;
        b=sxNSvCHBf9aFY/8aGtegYpuHGfHY8A+QOQH2aK9H0sBQ2bpkY7Gdz8PQpEiii0q7Hf
         qUQY+RkHLdwPaGaSdPw4j+fBtjOomW/NaElGI3z5ujpho6t/OQpkOfrrXktwOvtg0/ie
         +4pGt/vZckNkeR7inVEQvhu0E1I6sE12q5V86vd3a8xOPBhrJW+k/0H92whgN8hHstud
         VsOakPsXbu4JlcFUW3MBwLfDKRgRy+DFwQTq7uFtpecRPVJhWf6QXUtzosWWjn4eeK1G
         qVxvYgQTg2mAjYs4XNOuNmn134sadqlpX+XRwU1oxzWSP5bf5BJlHVOJvg4BxVZ+OwQa
         72sA==
X-Forwarded-Encrypted: i=1; AL+hErHLEx/X+biiqy+M/uEbKao7FWsJTDgiFCri5dbP7KIiwvHgOsiySm2+zcrXMHiPnZ3CByeMBN38CGc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFvmxpZtBDZ0LIWrMmDoaa2qJARhH3ixBQrVeiGCcEnS1U/LIKK
	15sfaxZTWfssbic6B8p3LVwIMGPQccUIUhdvG/jkmHfmw4W4ZQN4OpaD
X-Gm-Gg: AZFdTZdJ4RXqzpMNcLJuzXAiia3UUp6C7cs9JUbS+QTCTGlOaR1pL3JFSjLysUWsidu
	/Kh9Ckf92RG7t64BoLMkXlEb9+ESMWcVOkX3C1jN5eI1HeyPpDsW21zl4QEWKHyDmi2EiTkxMaT
	cXWypBEHJJbOQnAqaRItNLhTwpACqOy6nsHXiF1K2Srz519Ntr5FVzMSGMLfTXY6T0K5VHzq/xO
	PSVugp9F9qSH6w8/WPOk7Q4f+hbO7g0wzsOAl0inGaoX5M9foT2zMBtaUf6H1CZ4mTX+kqeiFLc
	o7rnWoeclWtuuC2t50FMRkMLY49qctEOg+bwJC0XvNKNnufDtvaMzqX+Ppad0Rldyshhb31Miuw
	ACPNpjegvppisfQ3QZRfpzMCFmgFqLwwqnqvmHqemVsNJ5Dh9EjjKJWl2Yy2ksuvQVHKCLNyGdE
	e98abJASSbwsnGFhmC/t+g89rHqatcbi5vIF1Y2GqtzU0K+TCpzMw/Qu5WVFpi7YxzlfV41897Y
	j6fTLuF/shN7IW4l5zvyvBeX4IU9XEVjhrGp79KNmwqzA/YBxLtFoa1qnif522MkOhom8rg5YFq
	hCQdCBFS61xXSQqTH2NzmYQqz1TFKQjWbCwd1splWbtlGDLZ2p54E2hm3wU1fhqP2ea4IdvNk04
	=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr370814745e9.1.1798807157646;
        Fri, 01 Jan 2027 04:39:17 -0800 (PST)
Received: from scheduler.schedules ([85.100.64.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb3sm118587545e9.1.2027.01.01.04.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:39:17 -0800 (PST)
Date: Fri, 1 Jan 2027 15:39:13 +0300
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
Message-ID: <azeBqIjZb9N1pz8U@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-12-vincent.guittot@linaro.org>
 <20261228110012.7959bf81@pumpkin>
 <azayLaKWcRtLXs_N@scheduler.schedules>
 <20270101101451.7674fc35@pumpkin>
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
In-Reply-To: <20270101101451.7674fc35@pumpkin>

On Fri, Jan 01, 2027 at 10:14:51AM +0000, David Laight wrote:
> On Fri, 1 Jan 2027 00:33:09 +0300
> Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
> 
> > Hello David,
> > 
> > On Mon, Dec 28, 2026 at 11:00:12AM +0000, David Laight wrote:
> > > On Fri, 11 Dec 2026 15:11:09 +0100
> > > Vincent Guittot <vincent.guittot@linaro.org> wrote:
> > >   
> > > > Add a push task mechanism that enables fair scheduler to push runnable
> > > > tasks on a better CPU instead of waiting for a CPU to periodically check
> > > > the system load balance and pull some tasks. Because the Push mechanism
> > > > applies to the task instead of the CPU, it allows us to account for task
> > > > specificities.
> > > > 
> > > > Also EAS relies on wakeup events to efficiently place tasks on the system,
> > > > but there are cases where a task no longer has wakeup events or at too
> > > > low a pace. In such situations, we can take advantage of the task being
> > > > put back in the enqueued list to check if it should be pushed to another
> > > > CPU.
> > > > 
> > > > EAS will be one user but other features like short slice task migration or
> > > > filling idle CPUs can also take advantage of it.  
> > > ...  
> > > > +#define SCHED_NR_PUSH_BREAK 8
> > > > +
> > > > +static void fair_push_tasks(struct rq *rq)
> > > > +{
> > > > +	struct list_head *tasks = &rq->cfs_tasks;
> > > > +	struct sched_entity *se;
> > > > +	struct task_struct *p;  
> > > 
> > > I'm sure you can think of a better variable name than 'p'.  
> > 
> > Nah, I'd say 'p' is alright :-).
> 
> Hmm p for process?

Probably. Although, I can't read what Vincent wanted to mean with that. Maybe he
wanted to say Professional-Ultra-Mega-Multithreadful-Task or
something. Sadly we can't know. I hope he meant the second one tho.
> 
> > >   
> > > > +	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);  
> > > 
> > > Why min_t()? a plain min() should be fine.
> > > But I'm not even sure h_nr_queued is even a relevant bound.
> > > It seems to be related to the number of items in the rb tree from code like:
> > > 		cfs_rq->h_nr_queued--;
> > > 		if (!curr)
> > > 			__dequeue_entity(cfs_rq, se);
> > > which seems unrelated to the cfs_tasks list the code is processing.  
> > 
> > Right, cfs_tasks is the list of the tasks in the cfs_rq and
> > h_nr_queued is the number of tasks in the cfs_rq. So they *are*
> > related. This is all correct if my brain didn't melt while not reading
> > code for 1.5 weeks tho...
> 
> My brain is hurting from reading this code again.
> 

:-(.

> cfs_rq->nr_queued counts items linked on cfs_tasks through group_node
> by account_entity_{en|de}dueue()
> But includes non-tasks so can be high.
> 
> cfs_rq->h_nr_queued counts items added to a rb list by
> __{en|de}dequeue_entity()
> Again the counting doesn't exactly match the number of
> items in the rb tree.

I mixed up __dequeue_task() and __dequeue_entity() while writing this.
Ugh.

Look at __dequeue_task() (Series Applied):

	dequeue_hierarchy(p, flags);
	account_task_dequeue(rq, p);

account_task_dequeue() removes the task from cfs_tasks list. While
dequeue_hierarchy() just goes around p's parents and lets them know
that p is gone by decreasing some really complicated counters one of
them being h_nr_queued.

So h_nr_queued stays equal with the number of tasks in the cfs_tasks list.
The same thing happens on the enqueue side too.

> 
> > > I guess the intent is to avoid processing a task twice.
> > > 
> > >   
> > > > +
> > > > +	while (!list_empty(tasks)) {  
> > > 
> > > This entire function seems to rely on the list being locked.
> > > Since no one else can change the list isn't it enough to only do
> > > this check once outside the loop?  
> > 
> > Hmm. Well look here, fair_push_task():
> > 
> > 	deactivate_task(rq, next_task, 0);
> > 	set_task_cpu(next_task, new_cpu);
> > 	raw_spin_rq_unlock(rq);
> > 
> > 
> > We unlock the lock first before taking the other rq's lock below.
> > So in that period another CPU could get the rq's lock that we just
> > unlocked and could remove another task from the list. It can't remove
> > the task we are looking at tho.
> > 
> > So AFAICT someone else could change the list, no?
> 
> Unlocking way down the call stack is a recipe for disaster :-)
> 

Well IDK about any of that. I don't have a brain big enough...


Cheers,

Kayra
