Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666800;
	b=bKIoujb9Qa2P20IcYV5elvf2PuKql0PfEPhgj/AcRqshi/VBDLanlJ7qVnO7fCbHoXxp
	 0mQnKxkoJMYa1iURGRkWIJV6QOz9PF/PgYgK7hTqTt5xB6Phhh2coqpv+0IjMjQnW8U/B
	 tCU3f4ubkhVwbrxESb/+OAeCKKvwpjHmlyFber4d6pIV7v1BqL0HYZ5f1dywqYq3wLeNW
	 DJ5dCDB5YoXyVeo3vKPriW2/DXoxn6L43JwE1j2fmE8MAP0iztYi9Ashf/0i4y6vx+dfs
	 zX++Nfridt8jc7zQ+G1/poimxUWQu0eMZQinEafjyKfmTKE+sGTAbmhcWvI8Zjv2eZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666800;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pL/H8DJh3m+tv4V5mie576MCRuaZZEPH75l1rySWV/o=;
	b=y16Kh3uSkQaayUZCqvjjn90veC2By2ccEVq242EwWAnffVfEVWy6eZFfwe1BjYriOn7K
	 62b9fWJDRctb+rfkkT/7Uz2WKNEeDpCvci61v1X92e/iI2gbNV+Fxg/J6en8PFSI80DJI
	 xqwjItzXeevEy6hW86TIF/TczVkRSvSF/6oJkhR2IEWu3+H7aHCQ04cDzAvf877yF7UCA
	 sIv391U7i5EFPs/PX/jn9zPCUX9EaEfg8/AEKGjwDEICGjdNpEZsG8OWAH1ihUW05B3C4
	 fvQ556Ka4EQuO+myezkE5WBKgi2hdZ6LW3iCYZ1Gn+WHDg0qkFhhY10tvDvhPtXdeXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=br+SDcnA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41BA606A330;
	Mon,  7 Dec 2026 18:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=br+SDcnA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E5551F00A06;
	Mon,  7 Dec 2026 18:06:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666799;
	bh=pL/H8DJh3m+tv4V5mie576MCRuaZZEPH75l1rySWV/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=br+SDcnAMx0WoU8ecgjZUd3FOLaLjkh0yJMxe//jUA6SNx/2aBaGAWhj6T87HJkIl
	 ebfGFjz2M9QDKHDuzbvxacS5vauyhj8rmqMdmwKfPT3tMlQdBjpxjA3DZEXjLQEm2R
	 FguVGOiPKYxN0DKaEEe4lGJlQOmw5o93wirPR8poatgFwT3FSPEHy6xbtQMfJq8jUt
	 h5ezCx+qbi0xkjgx2nK98UX0s1qH0snO9wl1ykYszJkSeyM+pVt1uqIb3LQwnyEOtQ
	 eGJxLtRl2tv7FW8Ep/3VNlBPca1QV0dYEQvasAeTmEtKiri95Cbwzwr98ErTKgXryc
	 zkwPX9Sq++zvQ==
Date: Mon, 7 Dec 2026 18:06:33 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, 
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	Thomas Gleixner <tglx@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
Message-ID: <axb0aKbLk-kXzDk4@gremlin>
References: <20261204093507.424049cf@gandalf.local.home>
 <20261206072525.GA1047183@killaraus.ideasonboard.com>
 <20261206184055.541468d0@robin>
 <CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
 <axZ75jXxF8qStvdo@gremlin>
 <20261207123009.4973d368@gandalf.local.home>
 <axbtv-Pb6v4qvH07@gremlin>
 <20261207125319.61965ab9@gandalf.local.home>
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
In-Reply-To: <20261207125319.61965ab9@gandalf.local.home>

On Mon, Dec 07, 2026 at 12:53:19PM -0500, Steven Rostedt wrote:
> I'm mostly talking about new contributors. I rather have someone
> contributing that has a vested interest in our project. There's way too
> many AI vibe coders that just want to check off a box to have their name in
> the Linux kernel.
...
>
> I'm talking more of these people that spit out a bunch of patches and use
> my reviews to simply feed their AI bots to do things better. I'm not sure
> the people I'm talking with are even reading what I wrote. That just makes
> me feel sad :-(

I mean yes, it's pushed me to the point of dropping all my reviewerships,
but where have you been the entire-rest-of-2026? :)))

Been a daily reality in mm for months + months.

That's why I've pushed hard on this stuff on AI threads, not _just_
masochism ;)

--
Cheers, Lorenzo
