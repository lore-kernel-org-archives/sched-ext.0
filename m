Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518926;
	b=jyH5cTxXBaoH4H7JDmL0gduFGo4WMQ99dWtmfZXyRdHfkri0ZP9oPbjI5Nd9Z+ozw+6D
	 dMntetj9ZXl/WFeL9+IQ+UaaPLUtZXBTkDuLYBwxZyCPSp8wdYb1BcyQQKICxCJ4qCo4f
	 d72pr14BKFyDGi3t4JW2Qy2Of7qDsU5gzG3F/usVvkETwKFXb+5qMnxHLE5FJ1aHbuBAq
	 jGg4wGC6wd+R5cHTBTba5Jb6/Ic/erDsBIjvEZfzaDq2thGFOqwmdK5RPUiLyPf5qY2Ab
	 lBmmkSh/7ZIIKEmjBoVQs5Gi1oOefPbYZL1kuE8ahookdaHFog0DLQ7WRNj6vG/4paw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518926;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=M0YU+xP6ueTRzAxCfgLAfumI9lsbkm8kzqr8xp2PFkc=;
	b=YGo7dI2StMSC7qx0ZkgX8L5m5BrtlhcLZVjEeIrDTzwfMjAFR/dUMQPkOAaKoRTelBsU
	 6PvBaG6R5hraTUBfcqi3HRN+fhIYWfpo0VdFnV75swxPjAoWT1umXD4eOo6l2/Xc8OqUg
	 AawVu5TYqt7klQ6SSqx6e1lom4HMOjdcWiRf9IPU2NPmADBfaCNtQiX1ofluOfIeKwk/5
	 X5V8lXWVNz2lr9c3XK64zzslgLYI/tdcb+KACxX5+nKI6rjkYeZYP1jpaHPQkprjOavXf
	 RVqYyoXhoyRQjgsIsBzi7fDwyA9Ur0Z3zTA56ABq0n2XbH81eHNKzpHaK0quXxuxxHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b="Vq0tgZN/";
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52937606A31D;
	Thu, 17 Dec 2026 14:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52937606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Vq0tgZN/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M0YU+xP6ueTRzAxCfgLAfumI9lsbkm8kzqr8xp2PFkc=; b=Vq0tgZN/eetUlLrI0ro7isLlQH
	cIqYkYXT4e9HLlo9Md8UueDHbykVcvcOjo6q7rlkbZ+WenhDB6ToTK2flwOSh2XfeWoJakIt/Sd1Y
	/xLNZd0sAGDOI2McGKZiaiTkqrYa9bkN/yP4Fzg6eqkO/7vTQQtEcAcPYu232d/Hkz5SBxbwtV6r/
	a/2QTvdG7TQHWvbY0sZC0ZMMC22k7x6P4k1hddqy14bXaGu3M/0r9k9/+k5GiYeM5Zd6z0/ZsS51Q
	iXmHorzR2mjNdsjyPCJzw1LnjYjShb1Ez4dx181aXzh5/xxRWGjYeRuW+AAE051cTpnbr1BcKFB5E
	pqOWDLJg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCmg-00000004miY-2sLz;
	Thu, 17 Dec 2026 14:48:42 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 93E62300454; Thu, 17 Dec 2026 15:48:41 +0100 (CET)
Date: Thu, 17 Dec 2026 15:48:41 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Kuba Piecuch <jpiecuch@google.com>
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] sched/core: Preserve WF_RQ_SELECTED across queued
 wakeups
Message-ID: <20261217144841.GK2160990@noisy.programming.kicks-ass.net>
References: <20261130130447.2225810-1-jpiecuch@google.com>
 <20261130130447.2225810-2-jpiecuch@google.com>
 <20261216090127.GG2160990@noisy.programming.kicks-ass.net>
 <20261217143400.1425832-1-jpiecuch@google.com>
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
In-Reply-To: <20261217143400.1425832-1-jpiecuch@google.com>

On Thu, Dec 17, 2026 at 02:39:44PM +0000, Kuba Piecuch wrote:
> On Wed, 16 Dec 2026 09:01, Peter Zijlstra wrote:
> > Can someone test if we get better code-gen when WF_MIGRATED and
> > WF_RQ_SELECTED are consecutive bits? I think it should be able to do all
> > this with a few less bitops, but who knows.
> 
> I tested on sched_ext/for-7.5 (defconfig) with GCC 12.5-15.2 and Clang
> 19.1/21.1 on x86_64, plus Clang 21.1 on arm64 and riscv64.
> __ttwu_queue_wakelist() was inlined into ttwu_queue_wakelist() in all
> builds.
> 
> Making WF_MIGRATED and WF_RQ_SELECTED consecutive by swapping
> WF_RQ_SELECTED (0x80 -> 0x40) and WF_CURRENT_CPU (0x40 -> 0x80) gives
> the full win on Clang, dropping both sched_ttwu_pending() and
> ttwu_queue_wakelist() back to pre-patch instruction counts. GCC does not
> fold either site on its own and slightly regresses ttwu_queue_wakelist().
> Replacing the two :1 bitfields with a single 2-bit sched_wake_flags
> field plus FIELD_GET()/FIELD_PREP() gets the full win on GCC too.
> 
> Below are the deltas for both functions (instructions / bytes, excluding
> alignment NOPs). "swap" swaps WF_RQ_SELECTED and WF_CURRENT_CPU with the
> C code unchanged; "2-bit" uses sched_wake_flags:2 with
> FIELD_GET()/FIELD_PREP():
> 
>                           sched_ttwu_pending    ttwu_queue_wakelist
>                           swap       2-bit      swap       2-bit
>   x86_64 GCC 12.5/13.4    +0 /  +0B  -5 / -15B  +1 /  +3B  -5 / -14B
>   x86_64 GCC 14.3         +0 /  -1B  -5 / -17B  +2 /  +6B  -4 /  -9B
>   x86_64 GCC 15.2         +0 /  -1B  -5 / -18B  +2 /  +5B  -4 / -14B
>   x86_64 Clang 19.1/21.1  -4 / -11B  -4 / -11B  -4 / -16B  -4 / -17B
>   arm64 Clang 21.1        -2 /  -8B  -2 /  -8B  -4 / -16B  -4 / -16B
>   riscv64 Clang 21.1      -3 /  -8B  -3 /  -8B  -3 /  -8B  -3 /  -8B
> 
> With "2-bit", both functions match pre-patch size and instruction count in
> every build tested (the 1B difference on x86_64 Clang vs "swap" is just
> a REX prefix on the store).
> 
> - Clang: "swap" collapses the flag extraction/packing at both sites to a
>   single shift+mask on x86_64, and to single ubfiz/bfxil instructions on
>   arm64 (down from 3 and 5 bitops). This relies on WF_MIGRATED being the
>   lower bit (matching LE bitfield order); reversing them prevents
>   folding.
> 
> - GCC: "swap" does not fold the two :1 bitfields (the -1B on GCC 14/15
>   is just 'or $0x80,%sil' -> 'or $0x40,%esi'). Moving WF_RQ_SELECTED off
>   bit 7 also drops an 8-bit 'shr $7' (which needed no 'and $1'), causing
>   the +1..2 insn growth in ttwu_queue_wakelist(). Putting the pair at
>   0x40/0x80 instead (WF_CURRENT_CPU=0x20) leaves GCC at +0 / +0B while
>   still folding on Clang.
> 
> - Other functions in kernel/sched/{core,fair,build_utility}.o: moving
>   WF_RQ_SELECTED to 0x40 and WF_CURRENT_CPU to 0x80 also shrinks x86_64
>   ttwu_do_activate() by 2B (GCC and Clang), try_to_wake_up() by 3B
>   (Clang), and select_task_rq_fair() by 1B (Clang); other changes are
>   same-size immediate updates.
> 
> I can send a follow-up patch if you'd like -- either reordering the
> flags (WF_CURRENT_CPU=0x20, WF_MIGRATED=0x40, WF_RQ_SELECTED=0x80), or
> switching to a 2-bit field with FIELD_GET()/FIELD_PREP()
> (WF_MIGRATED=0x20, WF_RQ_SELECTED=0x40, WF_CURRENT_CPU=0x80).

I'm thinking the FIELD_*() stuff might be overkill, also the code
doesn't really look nice when using that. GCC will just have to get
smarter ;-)

But yeah, please send a follow up patch that renumbers the flags.

Thanks!
