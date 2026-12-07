Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665322;
	b=VBTWoY6OqU/kur1He062TLP6Lz1MI8kiDus7dwvSJIXAn20TbrkQ+sRZZ4b4bb+Gr8Gg
	 wSZNrW4IckKHGmvdJXY9ZNH1k9Fn0O1TrYMmrs69RFfoKrDI9c7YfJ3M27bPnY093Dc4y
	 gxHP4/RbRq7uw+hh3kecbdMe9kN6yvC9HzBBwlBvjh6dIBjr0PNOwSwJ8mluVUp17t/iz
	 DtcwJwq+rvJTBx7W4VmMo1PzmuKcpalPG6Wz6Jws5nKwoFBwZmlkg06y7FRtPYjmvsFH3
	 c3CRo+nh5yrFcUI8guD9Yym4iJXyq0ZOsr4f6/Vqc46XdRs93wmYhIQ51+ro1VY4czg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665322;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zc5tQrvEm4++ZWC6HRbiKJSnlzw3eoWoxmwDlLpPpIE=;
	b=AnzSthIHmC9zt+yOb7usEXEmnTP32D+wauHY9kyQ9Jg9rKyCbppqUBLvPWUxtB2T+l+l
	 dW6Q0NW0m2N+mi1lMj3KsrJdX9l0PNnireHbKXmh/2AdAwLHWQf+F5hiQmaGBGwifJFX/
	 3nQBrUWWGKTcAx4glmRF5eU45VRFIZmCrDEfKMOG03bznasZbpsi0+Q5BzIy7ov2FpVJm
	 1qy8NLbNE+mtp41/394mKRPMLG7xTM+BXdiHJhfVOQgKqj0tSp0F7npv83xwnPK9Vsto6
	 BJEpJ501EgCvWfJAA9Sjci/JnV0eeIhKOI4bGoIVfQdD+ethhg0CtO0EK2mhQrb79XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AdzrR/go";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D6E606A32F;
	Mon,  7 Dec 2026 17:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdzrR/go
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCD671F00936;
	Mon,  7 Dec 2026 17:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665322;
	bh=zc5tQrvEm4++ZWC6HRbiKJSnlzw3eoWoxmwDlLpPpIE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AdzrR/gobNdzV8nAlK9lzd0DcGS7/+QZPv94zpegyS/m0w9u33Slahg6EgDMIrr8f
	 r1kceAa4SgKwt+9pFg8LSVkOOjMDa3/DzhLmDPlggLgyuWiN1XJodXQEmicXyPogQk
	 zwb30+/e3Juwky6nLWuFvow3Vf40xDIu9XzLV/TaEjrFcdPG+qreqobJLqn4sFmnv+
	 vL7/D87xyjObItDYnRkewJN0UICPMP2EFfGgWZ14dvLjJdL+Evyxe8fYc50K5p8ql5
	 winmx/piPa6fu/P7yQSRy3TtnRdGbpCepiy79zselLQR9B3+oBcOTIPbW0FT+tjgcp
	 SygfPwa2FdJvg==
Date: Mon, 7 Dec 2026 17:41:57 +0000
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
Message-ID: <axbtv-Pb6v4qvH07@gremlin>
References: <20261204093507.424049cf@gandalf.local.home>
 <20261206072525.GA1047183@killaraus.ideasonboard.com>
 <20261206184055.541468d0@robin>
 <CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
 <axZ75jXxF8qStvdo@gremlin>
 <20261207123009.4973d368@gandalf.local.home>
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
In-Reply-To: <20261207123009.4973d368@gandalf.local.home>

On Mon, Dec 07, 2026 at 12:30:09PM -0500, Steven Rostedt wrote:
> On Mon, 7 Dec 2026 10:17:57 +0000
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
...
> > 1. Idiot + LLM = appalling results.
> > 2. Expert + LLM = force multiplier. Undeniable now.
...
> I wonder if we should establish a new requirement that you must have so
> many non-AI patches submitted before you can use AI to submit ;-)
>
> Sashiko finds a lot of bugs for me, but I still manually make the fixes. I
> would love others to do the same.
>
> I'd like to decrease the number of 1s above and increase the number of 2s.

There are near-infinite 1's + growing. 2's are being chased out and
potential 2's are being discouraged.

That's the problem in a nutshell :)

> Having people who understand the code and use AI is so much better than
> those that do not understand the code. Unfortunately, I think the only way
> you really can understand the code is to work with it manually without AI
> assistance. It's fine to have AI review your code, but if you are not
> making the modifications yourself, you are likely shutting off your brain.

Asking smart people to not use tools as they like is silly IMO. And it's an
unwinnable arms race to try to identify it, long-term.

1's have to be ignored (only viable solution), 2's have to be listened to.

--
Cheers, Lorenzo
