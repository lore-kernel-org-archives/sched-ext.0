Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405767;
	b=wZn6wZ9XOrogsDfHYNPTrisF4GnYDJX3txNjf1o0i6mfDugZVqNNe5MqKkiXS1anXZMi
	 NltVM45uzd6Db5+uKyf45avut17ot4IBOePN+uQU1cryYNMnFtrhvECWzafqW8Fv4miJr
	 FaAc2gZXimFLX4Zsv5/TrYS2m5UEKK/bAVQakKsINKXb90xNKqqkhT+WLYzTKkIQ0TMno
	 mHIi+hgFU7+mz/waS9XCWcyYyAPTlG5LaMfA1iq4bJd+MaIESuYIRh6JusWaLPZbrVu2P
	 3/d8jfx84khTdk77lFZj+AeirB6D9Nr5+kljr0FAZlWWKmrZvup0NwiJJTc3vqsRIeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405767;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sd7G0HsbwF7UCyBPqyDxQHKF6rxwk1iVoU64EdW8dhY=;
	b=cEDyblrG0s+b1Ronh6Z5GKZop5z+MpNDwyCy5e5jt+pizC30qJWyibbw3sJ+UKW1+UIj
	 0Lnsnn+Co1Jr/p8Bttff56+9w0vAsMYrGXHKv8uuNGC8E+0Z1HlXk+5zgUlpDJ2bA1BBx
	 cZw1+MoTa56wkjcXssM7CceRatiGRZ9Ml9WRSOfhWlEgAVmtKkh2BAFtus3RiaWr7T87/
	 wNeV4lKticRGRfDzQ5j1LThqiyCFaFEVhq67uuKHTcppeUiS5DDgzZtMiG17xcu6xjfNq
	 dxiIGW+Gnn9JiwfZPGoSEKBQw5guB6P+GiIlLYQN1GBBqUzzue/pqkOjBN00hP8gEwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5Pf5u4f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9278D606A322;
	Fri,  4 Dec 2026 17:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5Pf5u4f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9A631F00A06;
	Fri,  4 Dec 2026 17:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405767;
	bh=sd7G0HsbwF7UCyBPqyDxQHKF6rxwk1iVoU64EdW8dhY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R5Pf5u4frEN+Rhr8RaW+mFolBX3958f/K6NcVjQI/RtmmqB24q4fmcquUWdPmXful
	 pZ0nYB8XGi/Kb23vi6sA9LVT526xctOksQSHhERvjpP0t4TXkScFkl1hJeWVYHTnWO
	 YsOAg+Ot5c8CEfioE22no/d9nNU62LL6vKRtMjgAqLi5i4dv9Cwt35gUGloAGqlbjn
	 cSvTzP3xRbNJA41o5VMUW67cyv13zsNa98wdPGtmAKO8NImI0+0rw2txTsoZu8f1rW
	 wfgv3/Ri1f9blrOZ4Y3xWGbvvC7wh0U/l/YNlJG4uNvdV3LMkorXnWRaG0tsfbcN+L
	 GZP0vWYKhStcw==
Date: Fri, 4 Dec 2026 12:36:05 -0500
From: Sasha Levin <sashal@kernel.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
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
Message-ID: <axL6BWaCj-_M_Vb_@laps>
References: <20261204093507.424049cf@gandalf.local.home>
 <axLe54vTUeRzDJdk@gpd4>
 <20261204105914.51a4c499@gandalf.local.home>
 <axLrTuS-7A1nfa3_@gpd4>
 <20261204115331.01dcd127@gandalf.local.home>
 <axLyrpPnFLGgBREH@gpd4>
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
In-Reply-To: <axLyrpPnFLGgBREH@gpd4>

On Fri, Dec 04, 2026 at 06:04:46PM +0100, Andrea Righi wrote:
>On Fri, Dec 04, 2026 at 11:53:36AM -0500, Steven Rostedt wrote:
>> On Fri, 4 Dec 2026 17:33:18 +0100
>> Andrea Righi <arighi@nvidia.com> wrote:
>>
>> > Hehe, tell your junior AI engineer to check on the list for similar
>> > fixes. That should work. :)
>>
>> It can't because lore blocks bots :-p
>
>Try the following skill.
>
>-Andrea
>
>---
>name: Use b4 for lore.kernel.org
>description: WebFetch fails on lore.kernel.org due to Anubis anti-bot - use b4 mbox instead
>type: feedback
>---
>
>Do not use WebFetch for lore.kernel.org URLs - they are blocked by Anubis anti-bot challenge.
>
>**Why:** lore.kernel.org uses Anubis JS challenge that blocks non-browser fetches.
>
>**How to apply:** Use `b4 mbox <message-id>` to download the mbox file, then analyze it locally.
>
>When reviewing a patch series, consider `b4 mbox -a <message-id>` to fetch older
>and newer revisions and save them in revision order. Comparing revisions and
>their discussions provides context about how the series evolved.

I have something similar, but it also points to "b4 dig" as well as lei :)

-- 
Thanks,
Sasha
