Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664618;
	b=VLkx6/bvPaBlhz3hevPYrRxeZYinL+pr2Q9A1nTW+1QAfL21ekXkttL+Lw9qF2R04L2b
	 cZywjs0C3e6dcsuRSzMDkvXjYNlQ6CUtgIIPv7RxC6bu+Npp6PmOCt3ensBXHW3Duwise
	 fvjezoFuyOMzG9YLgjPe0IG057ioYbmWYpf4hSXjm2SuTFRBR5elEKpB1QlbtxIR508VL
	 37p3SR7hdVK0K+Za2j2DaxyziZfQQt2M9wKr403P0GtifVTCFo3lqqTfYAZPo1kxaLhjh
	 UC66jYhXLNh3OuDwHb303C8TRND0aE+0/Y8crwTH3icWb+E4TfgQdkZnfyr0kgVYvKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664618;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=PXPMhpKICudFz9c6m832FyXeAu+Lju6ruGaQwCcTI5Y=;
	b=X1+BC/9FtHTmJF8ESkKcB9tG51HNnZyiTNR0r4JZVs7VrPuOxz6i0+bHda0WmCHrcr1o
	 Aq1ukaq6l/UgeSnPf+7nkXPzB4BifkZTiN7rYj3sMBYYFAMHiPGPThfUNPjyQKrFwzcUq
	 eNlby4ZEH3f+eQXvWpJuSo4LLL6S88TAacgBP02KXEMNnshO9ys6mSFWko3imM8R51a3q
	 HgkR/W7jlbRIvPCOFGGJ9Eech3gSvV2p0ZaDR7ClVkRry9Kv8Yf/mk0wN75FZCws5m8Qh
	 0uGz6lZmpkAgUJZl10U++H69M6EDQ3F0zKG7sK62MheJcfmvrkmeD9Uj79Pon64kc9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=iJnAkquX;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7AB606A326
	for <sched-ext@lists.linux.dev>; Mon,  7 Dec 2026 17:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7AB606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=iJnAkquX
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 39A071C41E9;
	Mon,  7 Dec 2026 17:30:14 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id 4792020010;
	Mon,  7 Dec 2026 17:30:11 +0000 (UTC)
Date: Mon, 7 Dec 2026 12:30:09 -0500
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
Message-ID: <20261207123009.4973d368@gandalf.local.home>
In-Reply-To: <axZ75jXxF8qStvdo@gremlin>
References: <20261204093507.424049cf@gandalf.local.home>
	<20261206072525.GA1047183@killaraus.ideasonboard.com>
	<20261206184055.541468d0@robin>
	<CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
	<axZ75jXxF8qStvdo@gremlin>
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
X-Stat-Signature: wopfidthgaqo6srmgtpwt3jeaeprnf31
X-Rspamd-Server: rspamout08
X-Rspamd-Queue-Id: 4792020010
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/JlJsvfO/1wadkKH7FdnnpSKNc4FuOgF0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=PXPMhpKICudFz9c6m832FyXeAu+Lju6ruGaQwCcTI5Y=; b=iJnAkquXjMpEdnV1zs23aNoqnnJgqcM7J5NmYeX0bHsxJXXrjCDykwK6U8z9sMAx3RQCT5mF1ppVQzxgZPmiNn2pOkHm4TYUzDzg++S1OgGeXGQ6IEHwkckqHkQF39vF8QVFBtyncTcdodBTwtAanlGiXbH/nJYwRaOAdDjUMKM=
X-HE-Tag: 1796664611-486901
X-HE-Meta: U2FsdGVkX1/AO5sdD7R+QBK5Mr++X7fS9mGqo5xojh1NKWas5Xns0Qnv1B24kpdzGvnt715luQ0jPo1McnN/yIRimGKNRNg6vPWIfmHBfWZGkf3RJz+f5Vw2obHyi1qM8kOn6JfgFWRKbVz5cXwid1DTmbdK1s8eHGIVo6kTtw5mlrga+O4v7xGGY53duuD38mVMjkSHhYzfuknihyltmLpB9aPY3mfltQ8qfOzUnNaZwagb50oAbzswO21b0YaB4wTRdDqRHzb/SkDUAS2ctSWWLvdDX+D9T3/djSe2iUYMMLslUPEmahvucgkCc/Wqit90wYOsxcS5fBHC7ufRuvBEXG8vP5Ht

On Mon, 7 Dec 2026 10:17:57 +0000
"Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> 
> For me:
> 
> 1. Idiot + LLM = appalling results.
> 2. Expert + LLM = force multiplier. Undeniable now.
> 

> 
> The world has changed, undoubtedly.
> 
> However, I think people miss that you absolutely NEED expertise and a
> disagreeable willingness to push back on LLMs to be effective.
> 
> So every human part of this, every bit of your skill as an engineer, is
> needed as much as ever.
> 
> Let's not mourn the death of the software engineer just yet.

I wonder if we should establish a new requirement that you must have so
many non-AI patches submitted before you can use AI to submit ;-)

Sashiko finds a lot of bugs for me, but I still manually make the fixes. I
would love others to do the same.

I'd like to decrease the number of 1s above and increase the number of 2s.
Having people who understand the code and use AI is so much better than
those that do not understand the code. Unfortunately, I think the only way
you really can understand the code is to work with it manually without AI
assistance. It's fine to have AI review your code, but if you are not
making the modifications yourself, you are likely shutting off your brain.

-- Steve
