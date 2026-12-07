Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638684;
	b=Yu67aT3tGGU3n3pi0rwPTYAiDaaj481kw30ivE82FKuMaq2sLENm8B0ZG+ScW7p13d7r
	 Nxt5TBwY93PswYRy7pfnDvTZm8ukPh9JjD27qXC9FD6qncvCUmCyeLXu9YPD3XwhhLGfV
	 5l0ekTU8xmyr4Xurla78/2u09va1TFlOn8WMApHDXnMmTbb2P1l9HPpicUfpz8r7QJ3uW
	 RCqKuJad599tbOTrSZhiy3p+akxV21GB3lG5LY4Yh6CJV7HP6GDMYZ756hvWFDaGpSz5L
	 ob7d5JJ2ZqOdsMOpRXL9zvBQBihKqSbGVQTCQZg1Y/zNWcLF9fvYoFnDBjBCVu1XBJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638684;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kJJ/uC3Evgyq+/ZrHFtsbWCvS7aNpkLp2Yphqzm+xJc=;
	b=UlCa0IGLuX9CW+sZpKY/pS4pgi82Utenjy9QbPoexE8JPA+k56EgNycpx67/9WlOzr39
	 GTr4jQGbGnVBWBBY4+BX3pWSFMCnLoR8He/QUaMzOspXG1HLaQJo15o+ipPdv0M7EEJYw
	 SSYCKp1hHMQWRDZMp2hq47hVbcbHo/mGk7UF8VYH7lifeJk5zwW4cmb5UWwkp49M2Zlmj
	 1hQ89WPAl8AnrZUZLbTXwsNmc7CjT82aJk/4NJUn5jkJ0a1BrQf34/o/eeDoMAIyKKIZ6
	 KXeqeWTbXd8SD1rAAhSzGiuCmUR4e6xysuxE+Qc55vVHfLN9CCbKgesEDnPkE8dbJ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzddpd2j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C205C606A31D;
	Mon,  7 Dec 2026 10:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzddpd2j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE5BA1F0093B;
	Mon,  7 Dec 2026 10:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638684;
	bh=kJJ/uC3Evgyq+/ZrHFtsbWCvS7aNpkLp2Yphqzm+xJc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mzddpd2jcZYTgBJ0c+NhQScXjZcBxLqLwm3M8zRWSyeKFTCZDyS0VIY7UHroWCSh1
	 cTh+bJF7K/1uLke6XXMkKjFCm+wfJ/w8u68fgxkI7VpjLAiE5b5AdnDstKBq28U9v+
	 aXEtMMlu+dUdOdI46xxEuxplFFI1s2iIwl+6R4gVJSbpkYuA7IPMXr7XUgXGFQ8QtE
	 +DGfCYjtBWV6hQnNAqUZQXoahodo6xlJhdmkYu1otj3C+45okaDuAUgQyTguioCD3a
	 lMDlqwb1qz3CzpQqj7kSiUt896qPoNIkmh3/uMG6Un+r4IOBMhopA3wnkeFzBDEtRM
	 WZuLd9/G7Iq0Q==
Date: Mon, 7 Dec 2026 10:17:57 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, 
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	Thomas Gleixner <tglx@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
Message-ID: <axZ75jXxF8qStvdo@gremlin>
References: <20261204093507.424049cf@gandalf.local.home>
 <20261206072525.GA1047183@killaraus.ideasonboard.com>
 <20261206184055.541468d0@robin>
 <CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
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
In-Reply-To: <CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>

On Sun, Dec 06, 2026 at 04:21:54PM -0800, Linus Torvalds wrote:
> But those days are gone.  Sure, you can use weak models, and you can
> give even good models bad input and bad prompts: garbage in, garbage
> out.

I think that's the crux of it.

For me:

1. Idiot + LLM = appalling results.
2. Expert + LLM = force multiplier. Undeniable now.

I deal with 1 daily and hate it with a passion. Review bandwidth is
finite, schloppers are not, so it's an existential risk to Linux.

2 makes my life much easier on a daily basis and allows me to explore
and deal with things I otherwise couldn't.

That tension I think is exactly why people find this so difficult.

> The important thing was that you reacted to the problem and asked it
> to do so and got the result.
>
> And yes, that's different from even just a year ago.
>
> Welcome to reality.

The world has changed, undoubtedly.

However, I think people miss that you absolutely NEED expertise and a
disagreeable willingness to push back on LLMs to be effective.

So every human part of this, every bit of your skill as an engineer, is
needed as much as ever.

Let's not mourn the death of the software engineer just yet.

--
Cheers, Lorenzo
