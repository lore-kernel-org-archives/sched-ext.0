Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333867;
	b=vzfQJV89+8SVkVQPd6L3jiaHcIsbIs7g9PuYOKZW4TR8xck4UwNcplvU2hkka8qmBuI0
	 knXTEyVzxkLG7dMKxbb3QbBXFezWrukzHU7pbZ5LEr+6hV+6wNGM1iCYayxQCLmsi4xyN
	 XT3euBbHNcCU6p2B+ghCEdlRL+imZo69+wigYO/ZPmi8U7RxcJ86LPNjfprZSljp1RIEj
	 rONZAQIcKDOhzexpAb0/QVOC5BMD0t5VSChQgpBzfmKOb42OLq7OgFIOHcy9GnvOKszcd
	 YonjjDtQnAiX1zZXvKXgt2o65hQbvlqlpcAyDQVAWUIgvbKJvlyvsjLLHiWH+aEBqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333867;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PGAjY1CtxkuC6jUuX7tE7iG93nfg6IBgIoxCobd9bRs=;
	b=BBK04qxdX1E55p0hwg0fhy3+DTne9EZJiupPTQ7k17QbifKTPbw3LkiAteXLfDhISIez
	 Z1ateYhUB6bci9v+PRFQaMQHm/nO/c2mTUU+ZK+Mv1hFXZbPh0foI8j3kVhGC3DP/N/ak
	 WPnsIT0ODQairUhEcQinumIAepAbMVZhqM/skHn+du1BDSDyftjeVOD6oGEEyyJHsEsai
	 QtHNpA7ModrYfahk9HVcSI5/UfrhIlXaKKv+015S9Te5bSUQ3SI143geriEvvejx21T9d
	 w8n+TFGzvGOLfqO3bRikWEQ/+2ZoAxcN1ccPiE/X18ia+0C9fibn5Zrpb+mleNtvyow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=T8Bvldzd;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EA9606A31D;
	Tue, 15 Dec 2026 11:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44EA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=T8Bvldzd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=PGAjY1CtxkuC6jUuX7tE7iG93nfg6IBgIoxCobd9bRs=; b=T8BvldzdIHYS7eORNa2LyJSaV9
	XALO7VJBSwkbk3mPWta6Q1KwsYl2Ty3RGMHNJsGp74oIoAnQVgM5r4W3Ye1VH1A+vCMG7brrcMkGo
	jnVKk4Z6JfxuObWxA6DUXWyY3boC8JGDAl81oNbwOdKArooJMqK3NSObVQcJEwWG8H5rOQdzzafbO
	C64NGijgswWuK4ixytRcN+oIPonoGS+5OkcHKhMAH4QzEvtctEXKF95BDY349jppuudN437ZG16Nl
	L9tkYKQfiw91VIhI7GgWUm3oVHlW77HzOboBk8b3mHHWjp3Sx2XksEIv1F/J9Q+WW+w9kGc3sYx73
	SUvVG7VA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQdp-0000000GJt7-1Meb;
	Tue, 15 Dec 2026 11:24:21 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id DB604300754; Tue, 15 Dec 2026 12:24:20 +0100 (CET)
Date: Tue, 15 Dec 2026 12:24:20 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: zhidao su <soolaugust@gmail.com>
Cc: vincent.guittot@linaro.org, mingo@redhat.com, juri.lelli@redhat.com,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com,
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org,
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
	sched-ext@lists.linux.dev, qyousef@layalina.io,
	christian.loehle@arm.com, pierre.gondois@arm.com,
	sshegde@linux.ibm.com, kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com, elif.topuz@arm.com,
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 12/20 v4] sched/fair: Optimize push task mechanism for
 fair
Message-ID: <20261215112420.GE1925483@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-13-vincent.guittot@linaro.org>
 <179706986197.2893341.108827878066098104@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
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
In-Reply-To: <179706986197.2893341.108827878066098104@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>

On Sat, Dec 12, 2026 at 06:04:21PM +0800, zhidao su wrote:
> >  	new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
> >
> >  	/* Task doesn't need to migrate */
> >  	if (new_cpu == prev_cpu)
> >  		goto no_push;
> >
> >  	new_rq = cpu_rq(new_cpu);
> >
> >  	deactivate_task(rq, next_task, 0);
> >  	set_task_cpu(next_task, new_cpu);
> >  	raw_spin_rq_unlock(rq);
> > ...
> >  	rq_lock(new_rq, &rf);
> >  	WARN_ON_ONCE(task_cpu(next_task) != new_cpu);
> 
> p->pi_lock keeps the affinity mask stable across this window, but it
> does not cover cpu_active. 

It does, or rather sched_cpu_deactivate() does synchronize_rcu() for a
reason.
