Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826715;
	b=d7lUPu6M8wCA00CGZsH0+aPEmV83aweyZq1Ts2Mkk0DAy47FTTpQM8x1FXCTcceK4BP3
	 2b5E1fEl0JOJBU9B5uTHlHlDoso+ppOXR78EVwMBCPQPJFrCFNu/gzmW7tGOfN6g7LgkD
	 xKJmLfQOMppOS1aA6mjFQ3rVbFqn2wq45LNJWyWI/p2/d3KqkSxi7/owQefHz1EdNvSRC
	 736U1gGN7D7ymZIG8UkNQr4Xri2yQRscFwrpIJgDVkwq2NrYxJVP1d6IGgZLmR/6tsVOl
	 zkqoRYdx40/kqAVGb7ej5escfw5Ar9q+gXweQ1aHO/bvsDc2lZxIN9fkaS/KLfUHcjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826715;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=/ShLRZtf0std/hFKooQhUIwkFTPKlqBPu3viil/131w=;
	b=o3x+La/ZNVyvnHltpceISE4801ur1NERmx0Tio6Z34Kx8T1fwCMHFl7y3qUWQJTLDHsO
	 j6Ve2FwS36z17R7k3boSKRj1Ot2oGsHBKqIWGnIwdY0LrLHp3OMsW43a9/Vi/+Fi1bcX8
	 LZNkBinxIIYulVVQwiLjGxXQit52qXGa5n8qG3Jx1USJ/yHMKFagsVJ1ztHYq4sM0X8ey
	 DmC+41emad+UYyotwkqDibI6Kuk0Z8HiXrd9ijrCp3mhb7Q6Glh7hDX7gghh8Fqlo2ppy
	 NtA1q3Sg5JY0uqCNeVV3YBuo0lo6VRTkTJ2fEbEb/wSb+5RqTr0TlEmJ+R9dBxu4w8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="AVC/BVo/";
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DA1606A31D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 14:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=AVC/BVo/
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5962F1203DB;
	Wed,  9 Dec 2026 14:31:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id 113D82000F;
	Wed,  9 Dec 2026 14:31:47 +0000 (UTC)
Date: Wed, 9 Dec 2026 09:31:46 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Keith Busch <kbusch@kernel.org>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, LKML
 <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, Tejun Heo
 <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi
 <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, Thomas Gleixner
 <tglx@linutronix.de>, Linus Torvalds <torvalds@linux-foundation.org>,
 Jonathan Corbet <corbet@lwn.net>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after
 renice under SCX
Message-ID: <20261209093146.2cdc89c3@gandalf.local.home>
In-Reply-To: <axjjgk0qbrFKl4h9@kbusch-mbp>
References: <20261204093507.424049cf@gandalf.local.home>
	<20261206072525.GA1047183@killaraus.ideasonboard.com>
	<20261206184055.541468d0@robin>
	<axjjgk0qbrFKl4h9@kbusch-mbp>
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
X-Stat-Signature: c4mewh6oq6nghi1nfr8i1jfdkqiht4je
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 113D82000F
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18zXqn9RuFhASAjuxMJ471+sBdU092uxd4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=/ShLRZtf0std/hFKooQhUIwkFTPKlqBPu3viil/131w=; b=AVC/BVo/paXY3MXqW+W0wwh3sDaTInSzEGe/xefrPJorKaiqngzs92C6JGvFLsNhpi+7Cc1cpaCpND8pfQJj/5NvMAZgbx75dBm6uoHEvUZbT4uqIF6o0tSh4SrNqImSz6zhdonL92exM2e3VGU/lp0YW++FnC+/6tCtsQf0gyI=
X-HE-Tag: 1796826707-726200
X-HE-Meta: U2FsdGVkX19tFaUEGWdLldMvMuQnkLBIHuDSh4ohwhmg5pKDua50ssZU5xuIdWCPv+qnYS6xyZtNmQ7MenpTV569TdNeHdUwZLiWNVvv2h+PcUD2+jDbNwNF1op8sM/ePPhR2KV9OdLd7r1ELss85jRTt/RzIWWxcK3uVih4lbiyWAfxjAvYsB8qAg7SBJgoE/5hqEy0o25yUhRslU3UvRL6fQkzilLALk+330IhK+QFppIveqruyq3jmU76+mKE6CCMqhRpLIKWQuEmhJEW37r32l/Ygyl0ZSqwoLb22hsXiyh/G7iA6saXHtF5XKu9zrR/iUEEsZOCANETYBxBHZ3C7v/zLeI6

On Tue, 8 Dec 2026 22:13:39 -0700
Keith Busch <kbusch@kernel.org> wrote:

> On Sun, Dec 06, 2026 at 06:41:06PM -0500, Steven Rostedt wrote:
> > All this while I just watched the token counter go up.  
> 
> Contributing to open source is becoming "pay to play." Most people don't
> get unlimited tokens.

I actually disagree with this statement. Not having tokens means you are
forced to learn the code yourself and make changes manually. This would
give you an advantage over those depending on AI to do their work.

Open source is the perfect place to still learn.

I would be doing the work manually myself but I just don't have the time
to. 15 years ago, I would have, but today, in my current position, I have
too many other responsibilities that I must prioritize before doing major
code development. For people like myself, AI is perfect. I'd also be very
happy to mentor someone else to do this work too, but I couldn't find any
volunteers. It does require a lot of knowledge of the kernel scheduler
which means this isn't an entry level job. It would require someone that
already has deep knowledge of the Linux scheduler.

-- Steve
