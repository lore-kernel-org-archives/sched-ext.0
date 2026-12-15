Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331064;
	b=TdTNqEwDxcWQUh0ilDhsP/0DqouayRd4Pf25wVvHKuH/Tycu4hlTUM4Z1/l4EtE3IAhd
	 3lMkGgyWD9lblEgov+WK0YNAEtGsbqp0qJ9CU3RpN5DvqgJNV8edqqEcitWG/BlZG7uen
	 vXkDsU3f7jG/iw7DYzDUusDeLPVfJHDMDWBPSusYWvUtkynSEF60imVp+xDiciVWVWMvQ
	 yDO+eZyR2QdPHI2nltXypqJZAvkTzNrkPyLBQk/yiiggziO3iR8JvLEKfhrYcy9PnJB5J
	 Y8ZoZDRwNhIb01kO+Ayo22h+2kCFB55l6RfatuCCZEnlregogTXrCgcfRIy0uUKaq8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331064;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DJn7rQ/qctCA2s1mfedHr6g12q84/z+NtlYFCbM/Kco=;
	b=WpIKmBsphhMIQCrTncIE6KwPn25hPTqJugFI5CYjlETo/Wery1vIiB6m/ZAIhbtKs7sG
	 7LBVMlSwrsFgVHEKZG1pGBrMTkewiZB/HZV//yhmRfW9IRfrh0WLnXZqrb/0xW1aCF+G7
	 5Hrf28YCOj4I37FlEXXdxUf9dltVvTi0UASPyri0Bsy3acDmKXWQSCt/Twp1bGYbsRG/s
	 BVEJ/bOsOq6bHq+nGvfjPlBdBR2sNYCn9swLDMePPsVzDostEemvn/R+PnjhmIATncJCA
	 IpvtBXZMYRKlFs4QY9b1AQtuurVhMaeMygzDiZgpws/1bjW5U3NYnY7qJFCog6hX/JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=SjBDMOOG;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A27606A31D;
	Tue, 15 Dec 2026 10:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=SjBDMOOG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=DJn7rQ/qctCA2s1mfedHr6g12q84/z+NtlYFCbM/Kco=; b=SjBDMOOG3HE2xUdEcFQndsMqAH
	olkHSWYk5ORNqZ2Y6gnTpYwJ7H0Ygdosadn3ujBJdJ54uVZlwv3OQjDnFF1uzHZeZ/MTqm1e+Usz5
	2NKoge5URxpdTRDSACSOOugsCkKJ0LSoT00HDKAcbskAMqoS7L5prN/H+3vTfzpFzH76N8B1tRoJ5
	kDvv4wCl1jKu/IZ6bdcNOiCJGBfENUDc36ukUcCSkRzLkSt0z7auU5qUK3sQjNLw9nCM3ddLWamy9
	XbVzOZYHC6vfLsjte58RHPENP121ECHBV7cZ1QkFXTLQOjRdBYnkKro7COABCiO2/bXq4OA0wjpA5
	L3VaLkQw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPuP-0000000FQgn-1giz;
	Tue, 15 Dec 2026 10:37:25 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id BC678300754; Tue, 15 Dec 2026 11:37:23 +0100 (CET)
Date: Tue, 15 Dec 2026 11:37:23 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Tim Chen <tim.c.chen@linux.intel.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com,
	juri.lelli@redhat.com, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com,
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org,
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
	sched-ext@lists.linux.dev, qyousef@layalina.io,
	christian.loehle@arm.com, pierre.gondois@arm.com,
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, elif.topuz@arm.com,
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <20261215103723.GA1925483@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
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
In-Reply-To: <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>

On Fri, Dec 11, 2026 at 01:30:42PM -0800, Tim Chen wrote:

> > @@ -8412,6 +8437,9 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
> >  
> >  	sub_nr_running(rq, 1);
> >  
> > +	if (!rq->nr_running)
> > +		WRITE_ONCE(cfs_rq->idle_seq, cfs_rq->idle_seq + 1);
> 
> Hi Vincent,
> 
> Two questions on when idle_seq is incremented.
> 
> 1. The increment is only in the fair dequeue path. If the last fair
>    task sleeps while an RT or DL task is still on the rq, nr_running
>    is not zero here. When the RT or DL task leaves later, the CPU goes
>    idle but idle_seq does not change. A fair task that slept before
>    that keeps its lag. Is that intended? Doing the increment where the
>    CPU enters idle would cover all classes.

Lag is about competition inside fair; any other classes should not
matter.

> 2. v3 skipped the increment for DEQUEUE_SAVE. v4 does not. A
>    sched_setattr() or a nice change on the only task of the rq does a
>    dequeue and enqueue pair, so idle_seq changes though the CPU was
>    never idle. All sleeping tasks whose prev CPU is this one then lose
>    their lag at the next wakeup.

Strictly speaking, a single fair task will, per definition, not have
lag. So resetting lag on a change to the only remaining task is no-op.
