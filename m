Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412592;
	b=ZawHSo5Rea/Qw0XrVDSRXS4KTIBekh4Wf72OU1h4L1f3tfjMQjnA7SU97q4EvZYhe5Ed
	 Vx5mJFKZXRVJmkiEVqQkxPpHEpGS2WFPppI35QGDk0hyABF0FnF9ZZ7Oh/+/R2vqGCNqO
	 ztYf344vKHr8/R89axyWc3w7zX+9VpIndRjI7YkK7BXOiQyZGOGyVSDpVy6swtxlozo1V
	 WeXkb57QRLIb+98A2UF9atMc8U3ppbQ24mlWvXx4wFPY83OHPkhJhBByIuAZPnWHobC8w
	 dnrQPVdodNqDfDhWveNNB0DYvJ3HCGJihoiCQqKO5NjhHcrvqj2BFuwe4KyPZIylxYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412592;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=snw5dQ+I9jF54YWYWpCnc/PE9o6noHxhEsY3yQ2mkXE=;
	b=RoKwG9SsC5JdSFnA7j5rQAetITA+Wg+Uj/3q8wSVEqrXEW/6Htu4vr2epruvbedGSd0Q
	 W6RxFOVVBwYvyesmi5Re2vu2lckvY7ma/RjFWU39y3zqSTgmrmAKpirYPi5XdjZLoVM6S
	 ZzcwIt6Mmiyb0fcTPbWjOXTOA+ycD7rPCkNvE/g4Y2xnCVQlumYMCYyF7nFKZDX09OJTA
	 04m2APNzMGcI+sQTm1xr9twuCTRnpRazvMkCjuXzPnnZj3Jl0i1vOeoWEyMrJ/J1BsxZt
	 rh90fTlhskQWZeaiUGDMAYaG+wwIvTeWR6DSaOFaFHwfq0taDmlrn0rG6iEtzmFshEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=EgufWZCV;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D12606A32C
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 19:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D12606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=EgufWZCV
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8C941C015E;
	Fri,  4 Dec 2026 19:29:42 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 0A0461E;
	Fri,  4 Dec 2026 19:29:39 +0000 (UTC)
Date: Fri, 4 Dec 2026 14:29:38 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, Tejun
 Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi
 <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, Thomas Gleixner
 <tglx@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after
 renice under SCX
Message-ID: <20261204142938.6e6d2215@gandalf.local.home>
In-Reply-To: <CAHk-=wigKJ7fnNmt_Ree-6jLN0So6jYNhCra=5igksKo1Vi5LA@mail.gmail.com>
References: <20261204093507.424049cf@gandalf.local.home>
	<CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
	<20261204134723.235e373b@gandalf.local.home>
	<CAHk-=wigKJ7fnNmt_Ree-6jLN0So6jYNhCra=5igksKo1Vi5LA@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 0A0461E
X-Stat-Signature: pqomfrajgyx6fwh8ojugt8o9owpfpzuq
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/nw070jE+WNIlEl7EUK49WZf+0W3BYPWs=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=snw5dQ+I9jF54YWYWpCnc/PE9o6noHxhEsY3yQ2mkXE=; b=EgufWZCVSGffT9sBtxDoqPS7VqQgxo0U4yYpsHTXiJFup4QLPQROtfecv7ybVpxn3QO6xuyy7WByckEn1XaKQMQfcw+m7IpkgTdxcHVthZypCvgYhJDIOrJOX+ygQHGLRDd25PL9PG1X0YPmQ1G+xEPddTAso1HoI74aglhvfF8=
X-HE-Tag: 1796412579-487191
X-HE-Meta: U2FsdGVkX199B5xja//P9KwgkE/NK3m/8F+0Cfp1gLy4/S0vhjMbruSEcCb/Pv9i4uExK4sacOMkIIVAtqQonweizOVqc2X8tPX4yc7d0B6t1AviEBYRsfkaXRhiyzfT/L9uqbq4YaygpycNlwi5i0MHuzYvteX8QUe3FS7eLmxSG3SXjkIm4CzlMMvVky4zro7bWZHMvPFwyZc5CU45+HJpQ5O+AhUmBInx3Z8v7KsBOm//PWBa8qU6MCtXXG3ER3WcCIyBoBaFgWEWoHKM4c71aVH3NGOcVRniyLWH4L5Xrgy51hY1xUwdi5arvU0eNeGvY8dFH3akc1hxPRDFrlUyyIJFKWzT+/PMGQtkLIRQbH+NctjywBZT/y7Eeqc/AwvPWZlCU6ofuUcKR2yrsKQsR76zfnQCTvpaoJxRCc0kg40k0uipRf927UPk3UIx

On Fri, 4 Dec 2026 10:57:12 -0800
Linus Torvalds <torvalds@linux-foundation.org> wrote:

> On Fri, 4 Dec 2026 at 10:47, Steven Rostedt <rostedt@goodmis.org> wrote:
> >
> > But isn't that what the Signed-off-by is for?  
> 
> Yes - both legally and in a "if problems show up". But the first
> author is special.

I don't understand how much special it is compared to the last
Signed-off-by. There's a lot of drive-by authors where if there's a problem
with the code, that ends up on the maintainer's lap and not the author,
because the author is nowhere to be found. AI is even making this more of
a problem.

> 
> And tools are not authors. Not dumb ones, but not even smart ones.
> 
> Coccinelle isn't an author, and the fact that coccinelle is hard to
> use is not an argument for why you - and not it - isn't the author.

I already stated I'd be happy to give the author credit to Coccinelle ;-)

> 
> Yes, claude is easier to use and a lot more powerful. But that doesn't
> change a thing.

It wasn't just about ease of use, it was the fact that it did the actual
design. With Coccinelle and sed, you are still 100% in control. But with
AI, you just sit back and watch the token counter tick up to relax as it
does all the thinking for you. That is the main difference and I didn't
realize this until this patch was created. Very little thinking on my part
was involved.

It was how the AI found the bug, created a fix, found a reproducer and test
case for it, and posted the results. This isn't "ease of use", this is "Turn
me from engineer to manager" level of change. I've never used a tool that
was no different than helping out a human do the same thing.

One big difference between an AI tool and helping a human was the lack of
accomplishment I felt. I'm always very proud when I help mentor a new
developer that makes their first kernel patch. I did basically the same
work here, but without that satisfaction. In fact, I feel a bit dirty for
doing it. :-(  That's because I wasted this effort on a bot and not an
actual human being.

Note, I'm not against using AI in this manner. Quite the opposite as I see
a lot of advantages for it. But I also see the danger of this being a brain
drain for up and coming programmers. A lot of my experiences come from
making my own mistakes and learning from them. AI will be making similar
mistakes, but will it learn. Will AI be able to mentor people?

Anyway, I still hate putting my name as author to something I obviously
didn't write, even if I'm willing to take full responsibility for it. In
the near future, we will not know who is a skilled programmer from who has
a good AI model. It may not make a difference in the project, but it
certainly makes a difference from who you want to learn from.

-- Steve

