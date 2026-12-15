Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334088;
	b=SNFu8H9qYj12PKAJ1NjF2y+m0hYoSPKTPCT/U2iR0FeUdK6yKZNyV4UOJ1CZunlPUKUN
	 LpwdEBhmZwFz2aJn+0QBNwsxVH0eH5Xp++8FdxK5hIX7fBQBy/JeJT1Mmp2Crexe66OFk
	 kC+QVQFbUNvTKfKcewvn4TbjzhsNrs9BHS/EReeVjwmmRhDrEYeNTh3sZ4H2/UpR8bKC3
	 lrYaqTjDZH1l6oqm3b7kpdyRJv6OFMAUZpLmgck/eshKpURhorVsIGjFVQ7aoCN4sOGxc
	 JXUAVs/rbybudxmIhujBvBbsu1U+pGI49sWJeUORvpAGONMRg9wMBI24UlavVAXW20w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334088;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Fmb5ObzJsj72PNr9XmaUg2Wdt4mnuY+qLuug++O8Fms=;
	b=jyBHrKsBLxeUfRycLvZUnatQ7n0v9WQjB0TaKeRlWBEngZ6eLcSDJhclHyUtkCfFY0mT
	 SxbXIHesLsRwWjZw5svsndDBbPZX0qWtMkzSKnW8Cmk4r341kYkSnbejXwdMH0ivwMHp2
	 5yMOIZqD676u6Nr/WrJJ6MJZoMP6LZuu7+/QA0lzfRsHR3ytVx+OsHPXaV6H28GTAU5KK
	 TbW4/u4kMJ3GLPTHtvF/krrHNZuurRevp8BqFPyBfCN9mY9rATzGk+Hf87r7dzonvasLU
	 6atDmaYQVBhJHe27l/xyE5zTYpzNbBsSlkbVPqbo1pxwJckBo/lKa0D8ke6BtSQGxsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Jg16uHbU;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF42606A31D;
	Tue, 15 Dec 2026 11:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Jg16uHbU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=Fmb5ObzJsj72PNr9XmaUg2Wdt4mnuY+qLuug++O8Fms=; b=Jg16uHbUhu6K3UCl7S0FlcwaOb
	89WCaEB5wCHRbQ8qfU51jmZhFrzewGqMdbPlRI3tEECe/n+ycmxTPxp15WPTQ7XR3h/m+dBevqTMQ
	mqWeyDLAILh8f9AN2wQQh306mhVHySjvvnkd82GyUxfRyiZpIHEZFR20FMpS9On7MJh8ImBcyhATO
	7cgRcCIql48/yNq2qZhOyJAYOYx0HYdNhIZR7fr03EH4AupH7GmAHKmdzoVNtneika0y3dWjwpjIu
	HjTHrM55NvE719rqVxavAfeX/HsIH58Yt/qnnXm/LTUIF7zSji/xKYhhTMBRl7NF9sCMTg+uxD+K0
	nyUn8oBg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQhD-00000005XoO-1Dgw;
	Tue, 15 Dec 2026 11:27:51 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id E99A8300754; Tue, 15 Dec 2026 12:27:49 +0100 (CET)
Date: Tue, 15 Dec 2026 12:27:49 +0100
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
Subject: Re: [PATCH 14/20 v4] sched/core: Add rq flag to tick parameters
Message-ID: <20261215112749.GG1925483@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-15-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-15-vincent.guittot@linaro.org>

On Fri, Dec 11, 2026 at 03:11:12PM +0100, Vincent Guittot wrote:
> In order to force migration in tick, we need to unlock the rq
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> ---
>  kernel/sched/core.c      | 6 +++---
>  kernel/sched/deadline.c  | 2 +-
>  kernel/sched/ext/ext.c   | 2 +-
>  kernel/sched/fair.c      | 2 +-
>  kernel/sched/idle.c      | 2 +-
>  kernel/sched/rt.c        | 2 +-
>  kernel/sched/sched.h     | 2 +-
>  kernel/sched/stop_task.c | 2 +-
>  8 files changed, 10 insertions(+), 10 deletions(-)
> 
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 4277091f62e0..eb4c35839065 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -951,7 +951,7 @@ static enum hrtimer_restart hrtick(struct hrtimer *timer)
>  
>  	rq_lock(rq, &rf);
>  	update_rq_clock(rq);
> -	rq->donor->sched_class->task_tick(rq, rq->donor, 1);
> +	rq->donor->sched_class->task_tick(rq, rq->donor, &rf, 1);
>  	rq_unlock(rq, &rf);
>  

Do we really want hrtick to start migrating tasks? That is, should we
pass in NULL here?
