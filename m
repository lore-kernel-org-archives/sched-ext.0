Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666024;
	b=aL4GNHsBgnaPtwyC7ujt1mmgKcZz2AohLx58/f7Gj+gEiJBYiFNJV6NILko6HccqJNA3
	 jbVqmYrM9FLj1m/TZBP6JE1KzPna7gDlJMvqH9dV5zZ4UuMMmtEZyuFrnBdSuQZ7+ybZ/
	 cjg08ydBogMEY+X8TDHhstMjohvQaAGLmsck48TWDbeAmevTMTJNVPJ8kiwtUbfGEPneV
	 +RAe4ZZ2+4HEK7Bf1E/zeky614UGr5wgd6vpbGFIZVzl1yV9RTWVkpRbmyL6RPFQCFm0c
	 a5QzoVMbDzDJZGSX0kCzcuIrbUgHc/eM5w7pFPENTIq2faw19M+7BUoDkMiemEpaPrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666024;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=WGRjn7yIEl6m0l8/OaYx4uD2cBYyapHoCB+upAUmG1c=;
	b=TXF33qzsZh1mmtvFg/5F1q3lNlIs1inLdN+78IvplK3HcToHLW6bM6LNVDWfuf9uxKM2
	 xBxqnSsW8bmX6tD+coIQf+rwuFsj27y6eD15AXHQzbEzFRLGkmclDpAsqt33JpDYzWKrD
	 FGRJRpivRL8vs3gLMjzUWRI6GIX1loCRgoB0BnK8b6D9kUPxZLOZ0ntmy3SsjGQywneVT
	 3brHj6UgKdmuA0hNaoRTZs0Q2TZs+RvxVqv6jXYtBIkwqsmP4v07f4CxnvW530WDsZayD
	 +KWFGN56Gwp04iTNecRLDZ+RbdADHaDO5tM/MD7vQU6knwrsc+6QO/iFX9rqPPqPVBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=oElQCMAm;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EB5606A32D
	for <sched-ext@lists.linux.dev>; Mon,  7 Dec 2026 17:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42EB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=oElQCMAm
Received: from omf19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 957BB120A73;
	Mon,  7 Dec 2026 17:53:29 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf19.hostedemail.com (Postfix) with ESMTPA id 829B220025;
	Mon,  7 Dec 2026 17:53:26 +0000 (UTC)
Date: Mon, 7 Dec 2026 12:53:19 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, LKML <linux-kernel@vger.kernel.org>,
 sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>, David Vernet
 <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min
 <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Jonathan Corbet
 <corbet@lwn.net>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha
 Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after
 renice under SCX
Message-ID: <20261207125319.61965ab9@gandalf.local.home>
In-Reply-To: <axbtv-Pb6v4qvH07@gremlin>
References: <20261204093507.424049cf@gandalf.local.home>
	<20261206072525.GA1047183@killaraus.ideasonboard.com>
	<20261206184055.541468d0@robin>
	<CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
	<axZ75jXxF8qStvdo@gremlin>
	<20261207123009.4973d368@gandalf.local.home>
	<axbtv-Pb6v4qvH07@gremlin>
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
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 829B220025
X-Stat-Signature: ftcjimj3n3xz5mihdnmp8btoztz6jujp
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/PBpXKPKZ+vifmit26pjUuN/fvgzWD2J4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=WGRjn7yIEl6m0l8/OaYx4uD2cBYyapHoCB+upAUmG1c=; b=oElQCMAm5tjuHstVMGh6+1CWQiiUVgclMGr6NpzabXkEtPNxEaBRq8xh9CzuNmzcCOpq+cbjR+wlt6hL4BW3YOOWQW+FOOHT0qj5yboqJNDlKKbigDX6Sy8dn/klCaR0zpt/oUbDBuGfa1CfvpKS7eh+RSLxQtxROBfI5+dJx7U=
X-HE-Tag: 1796666006-195329
X-HE-Meta: U2FsdGVkX182eRmeZPQVgkNPrbqoXy2xMRYxLCWlks1m+tXaOHq48m3rZuIhZ0jXYQhAszrLQYulq9oL0vnNPRbHpKm2qBmK9LNkso2VFc1vdH/j0Rw1w2c1wn+biJN7E4OtKptzn8kmFJ/0dOtjaH/cWd/MKgiW3A3lmFwvSbdhsgCRxDWLklo1ftJncEF0pbksSX71J2Qh8M4asooF6BQPBlJ8AYw3OzpaFOLkWwCz7Dob3KjEnBvESAYO7iiplhuzlClICDpQKlD/ZkTQwTmaCrVXFDdM+D1dTIl9D6nBJ0vmT8MlLFoiOYNyTnkgE/MWrRX1f7WkSsTCIApYUjXUFX6OlRPS

On Mon, 7 Dec 2026 17:41:57 +0000
"Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> > Having people who understand the code and use AI is so much better than
> > those that do not understand the code. Unfortunately, I think the only way
> > you really can understand the code is to work with it manually without AI
> > assistance. It's fine to have AI review your code, but if you are not
> > making the modifications yourself, you are likely shutting off your brain.  
> 
> Asking smart people to not use tools as they like is silly IMO. And it's an
> unwinnable arms race to try to identify it, long-term.

I'm mostly talking about new contributors. I rather have someone
contributing that has a vested interest in our project. There's way too
many AI vibe coders that just want to check off a box to have their name in
the Linux kernel.

There's no skin in the game from those that send AI fixes for the Linux
kernel. Sure, if someone with other credentials (like contributing to gcc,
clang or Rust) were to come in with AI code, I'd be happy to help them. For
people I've never heard of, I rather have them learn to write code by hand
than to just feed me their AI output.

I'm talking more of these people that spit out a bunch of patches and use
my reviews to simply feed their AI bots to do things better. I'm not sure
the people I'm talking with are even reading what I wrote. That just makes
me feel sad :-(

-- Steve
