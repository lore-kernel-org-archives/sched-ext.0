Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338676;
	b=saZZgH+KOt6I/yVlsoXxRocZIuCOZvppdn2RmzYMFSfUhHZauytck4KbYNISwOLKARXY
	 wL/WV94NDA/hlbPkMgr+WgwLPnsE4yoI5HAGRbD6RdsHY/X1SA3Gg7nwAiNT8mW9aitzp
	 neekpQqI/+daFFJpGBwaZ4ZWkd/EAZZWCN2AgKALMYoEr6EJ5Uipju3hR7yf4yecfeg00
	 ohD7I+YudpeYUoHLj8ENn/b+f8dn/Ws2Us9D543OoWl0D+xPmGBXdbqQxwBDIzjG6HHCT
	 8ubYIUTI64OuOYZ2adnJcpqBEDQdX8740bF4J33xLg+vpP+csmjHtpGJcJZXE0cblhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338676;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fjCWg/5+O/GoagU2/voSM/r6QWQ5G13G5t1Thj4Bvx0=;
	b=PjdXoYCAUUHzCGm+0ktne+781ib+TnOZFQvHb4v60dfi6Ad5arY78hGRGefiGHQwEA5p
	 Ci95oqVhiWBqICbPU3hbzbKd6QDFQofcqqhvHDcEKrqfjseuQktrcWuDCeyWvb10cXE6h
	 5fd601ah8tkBwYLWg/4m2znTkcbhrHUjyHVz44QgSHzSJLPCFn/VfL3Yup8UWorKjHXDH
	 lV0QqLwqRcL6sL0mWUF3EoL9n4T39w0ebsQqZqb1hF6OVScQaw+HL/flTeLWMDNCHJY2B
	 nnkrKRQocEQ9Ej/LBvhY1hPh/cFmidfEdt8oy+oXDacHCvicoDEDjRTkI4SHPyhBkfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Cjht6ywx;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998CF606A31D;
	Tue, 15 Dec 2026 12:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Cjht6ywx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=fjCWg/5+O/GoagU2/voSM/r6QWQ5G13G5t1Thj4Bvx0=; b=Cjht6ywx4bzP1ozlO5NaDSorgf
	dVOppj8v8kcFeBH6jBtGj8caVn+AVjvEOLqd+02qFEgKAoizmlRLoY+iC5t9je/iIVqK2NHR9BzEB
	JCQIQZuVxeZlt/Q1Gqqa214p5vQOTyl/kTmPfuRi/BDvmj3s5555DUF4RzsO/+R+hTKwxENN0Ay2K
	WmNE60+TyyqZrA4Yk1AnpTpD92pRmGUXQNuEFFXOXYQVP6DWGIkmNtrxzVbURVHZfr7kbBXoVEva8
	4FSnnU7NHsy9NQKwdQiK0CUJHmmCHmAS6ftFxTJiLlpBiRjY4m1zdJT3lIWzhIddQCB7uIc0/ym8E
	GYb8kg1Q==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRtF-00000005b5t-1qxU;
	Tue, 15 Dec 2026 12:44:21 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 6411330024A; Tue, 15 Dec 2026 13:44:19 +0100 (CET)
Date: Tue, 15 Dec 2026 13:44:19 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com,
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org,
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
	sched-ext@lists.linux.dev, qyousef@layalina.io,
	christian.loehle@arm.com, pierre.gondois@arm.com,
	sshegde@linux.ibm.com, kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com, elif.topuz@arm.com,
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 16/20 v4] sched/eevdf: Try to push misfit task on a
 better CPU
Message-ID: <20261215124419.GA2160990@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-17-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-17-vincent.guittot@linaro.org>

On Fri, Dec 11, 2026 at 03:11:14PM +0100, Vincent Guittot wrote:
> When a task is put back in the runnable list, we check if we should try to
> push it on a better CPU, i.e. when fair is preempted by a higher class or
> the task is preempted by another fair task.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> ---
>  kernel/sched/fair.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 9599645b8cb5..1272226c7c3e 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10180,11 +10180,28 @@ static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *
>  	return false;
>  }
>  
> +static inline bool check_pushable_misfit_task(struct rq *rq, struct task_struct *p)
> +{
> +	int cpu = cpu_of(rq);
> +
> +	if (!sched_asym_cpucap_active())
> +		return false;
> +
> +	if (arch_scale_cpu_capacity(cpu) != p->max_allowed_capacity &&
> +	    !task_fits_cpu(p, cpu))
> +		return true;
> +
> +	return false;
> +}

Ah, this is misfit stuff. But doesn't this wholly duplicate the the
existing misfit thing?
