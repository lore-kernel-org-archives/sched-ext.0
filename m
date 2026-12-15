Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368347;
	b=J6v5j8cbxn2MOjSfZcSSGbr6NDQ228wPrGiM1meIL1JXZQufIsUsAcekj57MX6PZXgJE
	 6cjw6fD3WZyHFwrCHZ4iaNikSgjCiJvgli1r1O0G+MC0pKO7oLIeaYwxwnjucgvwAqba6
	 GregICW2byK3JecuDLpBp1QuzOkAyb8SaVfP8PIMbS6KniH65Iy3+AmQgvfv+Sr+4kYJv
	 m4uqorlQZFD2b2a6qWyXgqpBgbIkW6kXwx/eraMvJ5CwCz+iYIDUBjSzqGBYv0vErdR8I
	 0PpYo4wIXBeVgfc1/XFl5QxQg7+WD71EshiJByF2uC2iSt35tErPeT/2xt3TVkfesPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368347;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7xg67vx6lQdL/c0IQn+1b47zy6zjW5lHsOpbO18EQ1s=;
	b=ei3T19F7Jh6spdoKBi5VZtWnkEiTjxCh7G4GXKWyvdeOpI9rg97DoXBblk2dvH1KCa5C
	 wfiLAcJv4r1AgXaJO+D1KNp+b3ERZdQ9k73p82NFdXjQCbFqdABEFRNEUqmA3iQG3ocer
	 5Jk3oPzz5iZjHeeg/3borQElf6EnQsnwSC3qAV9Joo/gTXMs8R4IWb7sL84cBL0WikZCi
	 QEAMMBZD1OEbxz+SdhXe5pCi8hUlZRaNzh+PtaZ1JDZ6wIYFg7vyW/mSkoeODFF+9Ql9v
	 tQdhH7Q8JYNuOmGOPFeo06KaGCDKpCRYJSKDZcuI9q2w/jK133MFvaDIjtYjPE90q5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=ijvQYTyH;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B049C606A33D;
	Tue, 15 Dec 2026 20:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B049C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=ijvQYTyH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=7xg67vx6lQdL/c0IQn+1b47zy6zjW5lHsOpbO18EQ1s=; b=ijvQYTyHrt8qT5UJjHQjeki9uh
	6Q3xJVJ54GN04SsDHOhOot++deYRy774g9X+io+9wr4vUbdLJgsTPzVtEc4H546Lxcu5/4s3MsgMC
	AtcLja5CzyJvTc9MIIcHHEYgsSK8qgyO0PW9j35wXUnS87YgQWOrbEcuv799w7msAUDpc14BnrLDJ
	IZ/QGl4KOO4MF0Qdwp70f74A3jccEiVtHimaJEnN0HsrGxGK6FZsvGjlYRjek8bKJCNIDNg5GAzqI
	vOPOfMs+awtreX2lYB9wmdopEQv1nRrqlkPzJtc0Gg+bkw1XEgb2R2QfkweOs9MmZHJYuFTnXiTgw
	IhjpTH5w==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZbr-0000000EZEx-0FN5;
	Tue, 15 Dec 2026 20:58:55 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 16EB5300324; Tue, 15 Dec 2026 21:58:54 +0100 (CET)
Date: Tue, 15 Dec 2026 21:58:53 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Tejun Heo <tj@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	John Stultz <jstultz@google.com>, Andrea Righi <arighi@nvidia.com>,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH sched/urgent] sched/core: Don't lower rq->next_class in
 proxy_reset_donor()
Message-ID: <20261215205853.GA2982931@noisy.programming.kicks-ass.net>
References: <20261102192907.2177529-1-tj@kernel.org>
 <aa0f9d9e832efce97acaebc4656e8dfb@kernel.org>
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
In-Reply-To: <aa0f9d9e832efce97acaebc4656e8dfb@kernel.org>

On Tue, Dec 15, 2026 at 07:19:59AM -1000, Tejun Heo wrote:
> Ping.
> 
> Thanks.

Sorry, drowned in the noise, have it now. Will queue.
