Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589013;
	b=3jqWq72qno/wR2bMfhh300JvZvJPMr0A5NjQoHH/zu0Grj/XHpSdGaSDpxDQfNpPWyls
	 JdIVa1X4xvcMnaW7fK9+JffmMQmJoXOGETi7YFJZgy2YkncIrRKLkO7k/Nl7tvpLBewiC
	 UN1TQe8GepyzcnhCGqRy3JlGFocuXmiV2LlKJjvwLGuusUfR2JMS9yPPjKLVGpWOirAdU
	 TPeJyGRqx0ekGK8u9aPyFEITiK2kXhodTDrNFjXKaSuVj+m13ebUfSOJIZq1Cvj77dJov
	 oZGzdc9bCfFJud7pGrKc2mtz7Ea8ZAVmHjfgwXEijWQ4WzE0Mo0PYkjFwEY7cFm+9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589013;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6ykgSw7K7ZjAN3Z0Kbseh0jAuea4I9Nzw9mR/Zya84U=;
	b=4cuL/LTJBTSUbXDJdji2fz/DuupgwzE7+tyMOWoLHyPVwmxyCbluYqAEYSw5m77CZCAM
	 eFjen6Untnq/jUC+4utQ3nQeLp/hM/xHaqxFNtrRHQsYl9ztQMkfV7tNLcHsirKzbgGub
	 j1vAQv/gaLVFpZ9smURHM4VNy4E5ZNmwxPhtNgbkBLhv5lZnFdlJyIpYHz7LtAWZpSaZ2
	 eqGuXxxe4IJc/89XE7hFRJnm6RX9zm/fao/XEguiyalJBa1vwXypHqCwxa1wNM6Rk/F4Q
	 shaeFtGSONyLcu9F3P2k+rO6xQVfNlknHEfaWqqZ7qFw4e9qadYu0S9CoIC/ZTdTzTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b="pCr9e/1M";
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521D1606A334;
	Fri, 18 Dec 2026 10:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 521D1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=pCr9e/1M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=6ykgSw7K7ZjAN3Z0Kbseh0jAuea4I9Nzw9mR/Zya84U=; b=pCr9e/1Mg/T0sx9hYLpjfnzVDp
	un6vb9fgivW4TVwypIHem/Jge4Dz/fLN2fVO+BFbMqidNXePk/bP05N1yEJLwzAJpIOZVeK03A1jj
	alOzZMbxb1cF7/SCrWYvHLsiVngGrWV/hg1n5pPwc1F1fg+Wzat1nbgiioXijNAPQm1Ih/8z8eqOO
	uNILxpdHNhcjUUr4/5VHYxEvqSw9L+GZDBkG0KGAmG2EcEWWEAD8YCXz+jdsURWlNBVN2v7WHOrDs
	egrImtDw1LULMCeePIr1Wx5PJ3R3njC7g5qyTGkOOCgA6ezKHB4pybAd7BN1N7qfworz/ACXAaFl7
	v+Qi58Kw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV17-00000008QgI-3jgN;
	Fri, 18 Dec 2026 10:16:49 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id B37A8300C91; Fri, 18 Dec 2026 11:16:48 +0100 (CET)
Date: Fri, 18 Dec 2026 11:16:48 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: John Stultz <jstultz@google.com>, Tejun Heo <tj@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, Tao Cui <cuitao@kylinos.cn>,
	Peng Huang <penghuang@google.com>, sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] sched: Let switching_to() decide whether to keep a
 retained proxy donor
Message-ID: <20261218101648.GD1480904@noisy.programming.kicks-ass.net>
References: <20261217165341.2976299-1-arighi@nvidia.com>
 <20261217165341.2976299-2-arighi@nvidia.com>
 <CANDhNCoscWBZeqS__jkJMysq6RLoPT7FLCd0V_vFFemY+SNPgA@mail.gmail.com>
 <ayTduu5ftLA6KXVt@gpd4>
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
In-Reply-To: <ayTduu5ftLA6KXVt@gpd4>

On Fri, Dec 18, 2026 at 08:16:10AM +0100, Andrea Righi wrote:

> The rest of the series doesn't depend on how the donor is replaced, so
> for v3 I'm planning to:
> 
>  - leave proxy_reset_donor() untouched, so the series doesn't collide
>    with yours;
> 
>  - make sched_change_block_task() switch the donor to rq->idle instead
>    of rq->curr and resched, letting the next pick choose a task through
>    the classes as usual. This also gets rid of the balance callback
>    zapping, the rq->dl_server copy and the "is rq->curr still runnable"
>    check.

Right that zapping is getting out of hand  ... less complexity more
good.

Anyway, I'll be off for two weeks, as mandated by the emperor pinguin;
so I'll be look at this new version somewhere next year.

Happy holidays all!

