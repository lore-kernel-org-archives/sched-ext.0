Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565830;
	b=MZ2hZEIgtvUE0JP3xDbaR7SEpzkWqti8wgJjEqlwmVisBb5y+zR6gz5UPQpgpEWFDJ5C
	 MbTLw+l35l/VjE9Rd+C0nynvD43qNtRK5EnzA89ZwMXRBcYzxpr8CUJCJ/zIvE6eQAOhP
	 nHwDk7F6appNjdLen8zLgMrxh7OiaToMrZFugriU19WI53oBAuEukq1aIQFNjEn4Kyais
	 vr0YYL1FUj8iMDV+a+UsPtDJCEjEtdzIJxRkDJpRwe+bqU0TfKb73FWbwUMxu9JSCzxeS
	 9/YwdnIeBeHveRc8mBgasV03KemIhXs/rczaBOkvwr2tHokWeUPTxMWE1qe7hS2396g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565830;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Oj4oAYud1wV8cTvarfJaiF7KHGDvrmoKym/NOPXnGDo=;
	b=pHtHAO+6RhLu9TChm4RFJXizLJLkhZtrLUJOkVcHZdJiJAZaJtekht2SwM1bOmOo/r0e
	 pxu7r+9oTHcd3SmTDjjwAHlK85GcJnJn663iGqUZIQLiWB8HPFWpqG1bl8hYcR5WnEKKV
	 xbvDRuwNuW94KkSpOjs9o9ex9Ms1M8yK2/ATQLkM77+pFlPeZQ0MBUWqz9hWA8MQcABwY
	 K9cHm+up8rYGcHoPBYkykm15B/J+B6tDmd5asOVqrn6G1aygaQcA11K5L0E0lDqTirK8Y
	 YQn9LYWkBKxbz1+uswHTIOuctjhHIzwD86GCn9gEpGFZd7RdnHprT9qJx95oOhKM6Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u5Dy1JrO;
	arc=none smtp.remote-ip=95.215.58.45
Received: from out-45.mta1.migadu.com (out-45.mta1.migadu.com [95.215.58.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFD7606A31F
	for <sched-ext@lists.linux.dev>; Tue, 29 Dec 2026 17:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFD7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u5Dy1JrO
X-Envelope-To: sched-ext@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=LFqJbJnnfD4YXtF23JlIsLl+yef1pDMTszWIfLu6VLs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798565824; v=1; x=1799170624;
 b=u5Dy1JrOXcwpnndPrsFfbymdY3zWdgGJdSM9Fv1kTKzki4kYSU62spW69/RKkChT5jWffe23
 fRtHp8MlQ7WmN2d+YPWR4aWT3g8zg+8BQR7JlvVpLfh/Z6paCgvyARSuvOEbh07o8BhEgwmdQGy
 sUS/0sa5WusJgt+aboqjTHMU=
X-Envelope-To: sched-ext@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1ccfe232c9c73b9f;
	Tue, 29 Dec 2026 17:37:03 +0000
X-Mizu-Trace-ID: 1ccfe232c9c73b9f
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 01:36:57 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Andrea Righi <arighi@nvidia.com>
Cc: sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH sched_ext/for-7.6] sched_ext: Avoid self-IPI for kicks in
 wakeups
Message-ID: <20261230011132.f3b7@ccyhp.duckdns.org>
References: <20261228164716.15516-1-cheng-yang.chou@linux.dev>
 <azKl11IznqkLmrcY@gpd4>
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
In-Reply-To: <azKl11IznqkLmrcY@gpd4>

Hi Andrea,

On Mon, Dec 28, 2026 at 07:09:27PM +0100, Andrea Righi wrote:
[...] 
> > 
> > scx_bpfland with one CPU hog and one thread waking up every ms per CPU,
> > in an arm64 VM and a nested x86 VM with 8 vCPUs each, and on a Raspberry
> > Pi 5 without a VM, average of 4 tests:
> > 
> >                          arm64 VM       x86 VM         rpi5
> >   self-IPIs per wakeup   1.03 -> 0.01   1.02 -> 0.00   1.02 -> 0.00
> >   VM exits per wakeup    4.67 -> 3.63   9.30 -> 7.12   -
> >   wakeup p50 (us)        20.6 -> 14.4   54.8 -> 35.8   5.59 -> 5.06
> >   wakeup p99 (us)        33.5 -> 25.7    119 -> 86.2   7.10 -> 6.46
> > 
> > The p99 change on rpi5 is within the noise.
> 
> Does this test cover cross-CPU wakeups? With this change the resched IPI
> is sent while the target rq is still locked, so the target CPU may end
> up spinning on the rq lock until the enqueue is done.
> 
> It shouldn't be a problem, since SCX_ENQ_PREEMPT already does something
> similar, calling resched_curr() with the rq lock held, but it'd be nice
> to have some numbers for this, e.g., perf bench sched pipe with the two
> tasks pinned to different CPUs, plus a CPU hog on each CPU, or something
> similar.
> 

Mostly not, nearly all wakeups in that test are local. I measured it
now with perf - scx_bpfland, a CPU hog on each CPU, and a process on CPU
1 that wakes one on CPU 2 about every ms. This is the time from the
wakeup until the process is back in user space, average of 4 tests:

                         arm64 VM       x86 VM         rpi5
  wakeup p50 (us)        22.5 -> 17.2   64.8 -> 37.0   7.48 -> 6.87
  wakeup p99 (us)        33.9 -> 26.1    166 -> 142    11.6 -> 11.0

So cross-CPU wakeups get faster too, only the p99 change on rpi5 is
within the noise. perf bench sched pipe between CPU 1 and 2, also with
the hogs, shows no difference. One op takes 1 to 4 ms there, in the VMs
mostly waiting for the tick.

I also noticed something in scx_bpfland itself. With "cyclictest -a -t
--policy=other", 1 ns timer slack and a hog on each CPU, some wakeups
wait for the next tick. On arm64 with HZ=250 these are 8.7% of all
wakeups w/o the patch and 13.3% w/ it, but that varies a lot between
the tests.

I think this comes from min_granularity. A task that wakes in the first
100 us after another one starts running does not preempt it, and nothing
checks again before the next tick. The comment in ops.enqueue() says it
waits for that long at most.

With "scx_bpfland -g 0" it is gone. W/o and w/ the patch, average of 4
tests:

                         arm64 VM       x86 VM
  default p50 (us)       19.8 -> 13.5   53.6 -> 34.0
  default p99 (us)       3474 -> 3975   1501 -> 1713
  -g 0 p50 (us)          19.9 -> 13.4   55.2 -> 33.9
  -g 0 p99 (us)          28.4 -> 19.0    113 -> 69.4

Is that intended? If not, I can look into a fix.

[...]
 > @@ -11046,8 +11057,18 @@ void scx_kick_cpu(struct scx_sched *sch, s32 cpu, u64 flags)
> >  			cpumask_set_cpu(cpu, pcpu->cpus_to_kick);
> >  	}
> >  
> > -	if (list_empty(&pcpu->to_kick_node))
> > +	if (list_empty(&pcpu->to_kick_node)) {
> > +		if (can_kick_locked_rq(cpu_rq(cpu), flags)) {
> > +			if (flags & SCX_KICK_IDLE)
> > +				kick_one_cpu_if_idle(cpu, pcpu, this_rq);
> > +			else
> > +				kick_one_cpu(cpu, pcpu, this_rq, NULL);
> > +			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick);
> > +			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick_if_idle);
> > +			goto out;
> > +		}
> 
> About the Sashiko's report, instead of going through the masks in the
> direct case, how about passing the kick flags to a common helper that
> expects the target rq to be locked? Then scx_kick_cpu() can do something
> like this, before touching the masks (untested):
> 
>         if (can_kick_locked_rq(cpu_rq(cpu), flags)) {
>                 kick_locked_rq(sch, cpu_rq(cpu), flags);
>                 goto out;
>         }
> 
> And kick_cpus_irq_workfn() can read and clear the mask bits, convert
> them to flags and call the same helper.
> 

Good idea, I will do it this way in v2. 

And the check for SCX_KICK_IDLE with PREEMPT or WAIT is in the mask part,
so I''ll move it up. Otherwise a direct kick would skip it.


> This should fix the re-entrancy issue in both paths and keep the
> SCX_KICK_WAIT / ksyncs logic only in the irq_work path. Moreover, we
> don't need the list_empty() check for the direct kick anymore and we can
> avoid the raw_spin_rq_trylock() with SCX_KICK_IDLE, which always fails
> when we're already holding the rq lock.
> 

Got it.

> Note that a plain kick and a SCX_KICK_PREEMPT_LAZY can be accumulated in
> the masks for the same CPU, in this case the conversion should give
> SCX_KICK_PREEMPT, to preserve the current behavior (clear the slice and
> reschedule immediately).
> 

Ack, will do.

> Since the irq_work part is a pre-existing issue, this could be addressed
> in a separate patch.
> 

Yes, it will be patch 1 in v2!

> For this patch, feel free to add my:
> 
> Reviewed-by: Andrea Righi <arighi@nvidia.com>
> 

Thanks for the review.

-- 
Cheers,
Cheng-Yang
