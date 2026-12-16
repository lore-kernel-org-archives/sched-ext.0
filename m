Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411694;
	b=zWEORVj2I2VC94UdF/x3Cupd4L7E6oiIh/Ync2Uk9d5pTjx6svlUlgsREyDLMvvsMJyL
	 oWx/FJPG41LHn3oUFdnyEPUgVksRHv1XiAJMuiC4sy4Wt6TulCMzZSa9utZdWXQbOqZVb
	 MQZt6V6Ug2Jvtcs0YQmqiIrN4itqlD16QQlNtZfxedOhRMoSI+xIS4eItn8VoDkhoqLJS
	 gYIoZLYzxR6r9/5wa3m99Qc+lo/dTZrBNmsZUT5ejLMdCUj5J+dQFjlgipkhMzAlImExn
	 PqffPDKOQvUaWA97yKexFaioLgvOET/DMh3upmp1M7UlOdl6CJ6mfrSkmLGNfp/uYwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411694;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QW8ste1b6TX9Qre4rLYK6R2ZiSTme9mYwxghc4VQlRM=;
	b=FB2NW5WH+XFBbh1id9YAFHAM/ewH6gpZb0BEmzxViMMVWZmqtJ5eu9sAuuzSIko5Whpv
	 v8OCEhLZkQh8OxMMUqMhRpE1/YGPWxSXb7nzUtuEnDAkFE4j0A7YuXi7644Y/TLn5xUDZ
	 PGtT35IJ6NT1u8A21WRMOE8t8NP+eyobWd7PjcVSoJbfnPWGTFkOTwRs/hqIRwisinwUy
	 udsDMAKnXpzBGKZupDaiI+xAKuxRspmkSowXofaWF5eHmQMPLrZvwbhKcGsw1T+B3hzVy
	 vKvvQvqGQAyEHoqLCslwlBO2uRDyVpCz4B3cz7CiXIa8Grt0ANei9urBhrFsKEsogBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=JQIp8FrG;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B95606A331;
	Wed, 16 Dec 2026 09:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B95606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=JQIp8FrG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=QW8ste1b6TX9Qre4rLYK6R2ZiSTme9mYwxghc4VQlRM=; b=JQIp8FrGeRkN/2jdyC6oeK9Quc
	cJ0xUZy4w8uKr2/yxNhPDnYGck6pplCAH2ZBH5G30+FN0+N0Qajy1mJSMOMCnLIJr85XNVN5hUR4X
	bnum8rgMOwvAYHlSLTovRyrwmvgRfl200qZo9FES+NFJiboQHfWHp1f9N/ufhnlg+cHCmNRqb43ag
	rpVTF/DzoyrFLwbrpulxlA8dP+gdd6PMhu4OeC1IE6nlGGRcFHqMRorduLd4SliKhTNWtLT1bLoFV
	rJ78oPlXzh3K3PokaaHQo9Mgai0JAoDJTFGMANPxllA9IgXkSo81D8fWU1tcmADRVtiMT/QWPOwQq
	mG+9TGew==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkt6-000000070FA-3udv;
	Wed, 16 Dec 2026 09:01:28 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id D204D300655; Wed, 16 Dec 2026 10:01:27 +0100 (CET)
Date: Wed, 16 Dec 2026 10:01:27 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Kuba Piecuch <jpiecuch@google.com>
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] sched/core: Preserve WF_RQ_SELECTED across queued
 wakeups
Message-ID: <20261216090127.GG2160990@noisy.programming.kicks-ass.net>
References: <20261130130447.2225810-1-jpiecuch@google.com>
 <20261130130447.2225810-2-jpiecuch@google.com>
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
In-Reply-To: <20261130130447.2225810-2-jpiecuch@google.com>

On Mon, Nov 30, 2026 at 01:05:57PM +0000, Kuba Piecuch wrote:

>  	unsigned			sched_remote_wakeup:1;
> +	unsigned			sched_rq_selected:1;
>  #ifdef CONFIG_RT_MUTEXES
>  	unsigned			sched_rt_mutex:1;
>  #endif


> +		if (p->sched_remote_wakeup)
> +			wake_flags |= WF_MIGRATED;
> +		if (p->sched_rq_selected)
> +			wake_flags |= WF_RQ_SELECTED;
> +
> +		ttwu_do_activate(rq, p, wake_flags, &rf);
>  	}
>  
>  	/*
> @@ -4025,6 +4032,7 @@ static void __ttwu_queue_wakelist(struct task_struct *p, int cpu, int wake_flags
>  	struct rq *rq = cpu_rq(cpu);
>  
>  	p->sched_remote_wakeup = !!(wake_flags & WF_MIGRATED);
> +	p->sched_rq_selected = !!(wake_flags & WF_RQ_SELECTED);
>  

Can someone test if we get better code-gen when WF_MIGRATED and
WF_RQ_SELECTED are consecutive bits? I think it should be able to do all
this with a few less bitops, but who knows.
