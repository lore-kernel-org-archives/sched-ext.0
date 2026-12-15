Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369847;
	b=VO1eHGY0VeFUKS2KOicwzoQNJLn8/nUHz2RtdtcK7GdNC6orBC0bUpeLBq3pl5LuuCDY
	 7tWAsl7oDnLCLzvrTd3yLBVln3yjg+MlhdJe2vjERGqL/PBfzteedwDEE1+cteo038rRq
	 JjOCaziBC7EsMBAq60xcxW9E8wmyNOCUAX7Okpb/HSaG2AbY89bhwVBqeLT3+3eGr7HuK
	 sDbAvtIgrUjfW4u3Gw0lnJHYPCYMiD2QOAFcjS96xSajcyaSdApwc5KsG3p8Fkv8lwa8n
	 rAsiLiVXMM/muFGedowA9kyyxImZewiIoEvinxjejSVm6axuski5VpoE+DpXEFwRnzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369847;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=17kvoTuh6gN/Bzduat7+arpHJ+nt690X+QTr0+uaY2g=;
	b=rcJWRfZZRDs/DpclIOxFw4vunfzqvJkTdCIjnOP2sdNchWHAhbnelwNPQiJOfRYs9+Cq
	 rrZjK8nWPpTb1GzaMSqeDE3V0Vw+Kj44Un1RQL9kA+8mAutZ9Fg96imkS5CfxeNKPRpfW
	 rznPY+z/+pVjdNvS8mT4tInqhgCLgDvW0+naLsRL6aUAT5ZLuvjd/+Ao5gO1/lRdIAXjd
	 kbVfm6BeBhXNiy5yZ118ZBXJneSCPkOXEY05Z1XlaehVPduV19YCQS3dD6xIP0h4kkp/o
	 Eiv2GUpd6kpMwy3egocwrGFxFkzg5eaNGS+dhnLp7kaE2QLTYDLTmvPSXK75foZ0lmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=VtfOn5dZ;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0567F606A31D;
	Tue, 15 Dec 2026 21:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0567F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=VtfOn5dZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=17kvoTuh6gN/Bzduat7+arpHJ+nt690X+QTr0+uaY2g=; b=VtfOn5dZN6mOVA5BVEBTKP/qOF
	ujiXWTJGGzThUDfdplRabAFoAmDN0oLnJEUp0Ha4HztnAqqpe7F0igWDOjKT4GmnUPFGuxoNTk9K5
	3nvqwKKpcNsOTam/a0YYpzZnehqTM5DI+5K89CTiieWXPWki6ttMm6V7wDlnFf/bOATyrhM2C/5p2
	fymcZSoBWq8Xv8glUV/hPndSz1Yp4EFatO39mvFymiyluKKQz+2yBmMez5gaMnOUuoKFjQ3VO3EPr
	/de0RdVtOn6hRFDS+fLZIQpE+2XOHmbfL+0Stdztuhsyh5aCXS2poN/ZorH7O8KoosrjjsEZHGmlq
	f1x8YpnQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda05-00000005x67-3HCe;
	Tue, 15 Dec 2026 21:23:58 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 9F315300324; Tue, 15 Dec 2026 22:23:56 +0100 (CET)
Date: Tue, 15 Dec 2026 22:23:56 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Peng Huang <penghuang@google.com>
Cc: Tejun Heo <tj@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] sched_ext, sched/fair: Flush removed fair load on
 scx_switched_all
Message-ID: <20261215212356.GD2982931@noisy.programming.kicks-ass.net>
References: <20261209033523.680024-1-penghuang@google.com>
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
In-Reply-To: <20261209033523.680024-1-penghuang@google.com>

On Tue, Dec 08, 2026 at 07:35:23PM -0800, Peng Huang wrote:
> When scx_root_enable_workfn() switches all fair tasks to sched_ext,
> switched_from_fair() detaches every live fair task (runnable and
> sleeping) and propagates the removal up to rq->cfs.avg. No fair tasks
> stay attached to decay.
> 
> Tasks that exited or migrated while sleeping before the switch leave
> their PELT averages in cfs_rq->removed instead of subtracting them
> right away. If a cfs_rq has no live fair tasks left when the switch
> runs, switched_from_fair() never visits it, so those removed entries
> stay in rq->cfs.avg. Once __scx_switched_all is set, sched_tick()
> skips sched_balance_trigger() and fair_sched_class is skipped, leaving
> the stale rq->cfs.avg.util_sum frozen. In update_idle_rq_clock_pelt(),
> it can combine with active RT/DL util_sum to reach divider, inflating
> rq->lost_idle_time and stalling rq_clock_pelt().
> 
> Make __sched_balance_update_blocked_averages() non-static and call it
> once per CPU after enabling __scx_switched_all. A single call is
> enough: __update_blocked_fair() walks leaf cfs_rqs bottom-up (or
> updates rq->cfs directly when !CONFIG_FAIR_GROUP_SCHED), subtracts
> pending cfs_rq->removed entries, and propagates the updated
> util_avg/util_sum to the root rq->cfs in one pass. It does not need to
> be called again until rq->has_blocked_load == 0; that flag can stay
> set from RT/DL/IRQ/hw averages or small rounding residuals.
> 
> Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
> Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Peng Huang <penghuang@google.com>
> Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> ---

Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
