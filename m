Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405883;
	b=UN3a93Oc5ViXUOW5ijJnCM54lb2nNdbu763qYeXXzozg7PO54nELerMIJQwZk0kS3Yw5
	 /2Twle0DuSQ8x6mmep+0IVfzbRuNsbybHEvoFi2/zgeGZ014BFvlXCRYug+NKZywL0wil
	 8sl4z5hDoYAzUeTXhTKeTRX5E2Ww0o1dz/jSUp6Fc1Rle18sYoubDAKa1zfbmec8huD6b
	 Yne8VGv7mKasYlx9SAneVCwWuOPL/jjYk6jLk2p54p59od3YvthS7KyRms/Swh2IGTk36
	 3vkRgy3J4gB+4QBzbhAyZh9gYMvAVHwpqj2v8jEF7QVAKtEZlU2Ld7B4KBEsa+OijmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405883;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=++WXFh0uexg625yEWnsXXLzq7uqlSoh5LBOFtgZwac4=;
	b=JXK8SSEzsabZPxdsWc3EWwViyFN1mrE63+xHjmgvQKpdFoFgAdeFSsY20L5aotFMgmkr
	 385e6la2Do33+L2q5Wzjr0lzpdf8PA1wH1cWPcL2noYhAoOz/0wYhnaU9r5hlzLTq+9fR
	 3Mv9LvF0wUXbVYnOrqNkd+vgnviLEeYeZfMID8tYCrueDmdiHqYb/32l3vljYa+hK27+N
	 cLtQgzVUJK0GBhNUinw1Fwuf21tsrSW4XtLoKdiIMg33j+fQkhE4BVkhnWvQIglhLP0WM
	 tI/m9CIgfzhxudUM8HlNg1o3aIJ4qP32cRv9j2mUonvHQxxqp+986Otq5JJz8yYzHxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahdm84x9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D1C606A32F;
	Fri,  4 Dec 2026 17:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahdm84x9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 299BD1F0093B;
	Fri,  4 Dec 2026 17:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405883;
	bh=++WXFh0uexg625yEWnsXXLzq7uqlSoh5LBOFtgZwac4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ahdm84x9IHgWjGmIAonSYnC+3d3drbUY6eA2foJtL3AYuGtBbUaVLDcKKBuIcyoMv
	 WfB6I+kZSGIy5SRnqjxuVCGLaPQUG515N+PO8ryjzVtqrXDrd4tplA1T1EulayF3nI
	 iUomlT6708ZxcdjeThw/gPc2EmswvTab7YGI5MZJflr7UYN5/WVpK2/hcxzsxRbyFe
	 ngFN1BDW4LUlNM3lPqTyyZGekFv5Engbl1BhS96/4k8IczhO/b8kSzNBe77BRkX5C8
	 dZBxk30LTiO8q2QzouqJ07WKa+LtPKMwWc/vVbs/GQfqc+Vv/2MOoHq21OfHTJ3Rxe
	 tHObVAgYoYUww==
Date: Fri, 4 Dec 2026 12:38:01 -0500
From: Sasha Levin <sashal@kernel.org>
To: Tejun Heo <tj@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrea Righi <arighi@nvidia.com>,
	LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Zicheng Qu <quzicheng@huawei.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
Message-ID: <axL6eabAO6Sudt-X@laps>
References: <20261204093507.424049cf@gandalf.local.home>
 <axLe54vTUeRzDJdk@gpd4>
 <20261204105914.51a4c499@gandalf.local.home>
 <axLrTuS-7A1nfa3_@gpd4>
 <20261204115331.01dcd127@gandalf.local.home>
 <axLyrpPnFLGgBREH@gpd4>
 <20261204121618.2f8f71ad@gandalf.local.home>
 <94386bdc677ad17b19cb824584138dd7@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <94386bdc677ad17b19cb824584138dd7@kernel.org>

On Fri, Dec 04, 2026 at 07:27:31AM -1000, Tejun Heo wrote:
>Hello,
>
>On Fri, Dec 04, 2026 at 12:16:18PM -0500, Steven Rostedt wrote:
>> Thanks, I added that, but that still requires me to pass it a message id,
>> as I don't believe it can browse the list.
>
>FWIW, this is what my agent does for email / lkml accesses:
>
>  https://github.com/htejun/kernel-agent-workflows/blob/main/mail/lore-thread.md
>  https://github.com/htejun/kernel-agent-workflows/blob/main/mail/setup.md
>  https://github.com/htejun/kernel-agent-workflows/blob/main/mailbox/inbox.md
>
>The first one fetches threads with b4. The second has "lei q" for searching
>lore without a message id, and the last one is for reading a local mailbox
>instead. When lore serves the JS challenge to a web fetch, it falls back to
>a headless browser which runs the challenge.

Any interest in adding some of this to
https://lore.kernel.org/all/20261111225940.1573565-1-tytso@mit.edu/? :)

Rik also sent me a link to a similar repo he has of his own skills, and it
sounds like a whole bunch of us have something like that too.`

-- 
Thanks,
Sasha
