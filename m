Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469074;
	b=oGnX877QqcKwfAakz4ev6dpQvCiF/wvzWQQXeS/uy6eNqqi6JNCwPL3XUHhgDZagZn5p
	 YDI7bw7oSOubpbJHpzgCi+z13CeASH9U287AD7Jz4bL/7PhPr2a22VeXcm0sRFWQOt5k/
	 NBssCMxXWbWV5k8t816KkOsZbbhaIRb9huSMSaBIN9JoHXFqFtfZmupK9QzeTQyc5dkw2
	 qWw6rK7Vow4wDHWIuQJSSLb6dN34ktPsko3gbvbBPKUbi1f4oulsRDaKR9dx4sUt7YSfG
	 PWPKn1HKdBwEGJx+ZFbD3HNPq6/qU5OCpgqHCntul6jHQxtiTgmijIyAC3IikdkuPMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469074;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nwz3sll3XL6tllcg5ZqN2kxRvA4EM3cHWi4T0Jbjcjk=;
	b=4QBC49CypvvkaXY1rDqkrNeKZIcaRmnHhZUl5fWJS1GAEbzyACgM8GiuaKSrRSexK82x
	 CjMTbezD7yyKlzibfuMJXLcUf/K4eb2U7hwANbjJymLsqZPtLV+JNHhi2HLId3/GVkQCK
	 XFD6ehZqsfFjwo0+200TPoQU6Lq1l9jM9Of2oTaU3qI76PTwFq/pNV92T7pAf1SeYNLWW
	 ibhWiyqHv3oE2fwiWkrnF2EKu90Au4RgZzrd8syvGJ1kwnQypvjqLLVKkDcCc88gO+79l
	 ApTqFMj4xZAthXFA3+kM3pBnnRSzQjGa8CEuG/9SVNS/FYZGXMvxgVV3mvGKmXa9nWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=OkVdvaYy;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AD1606A682
	for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 14:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3AD1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=OkVdvaYy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=nwz3sll3XL6tllcg5ZqN2kxRvA4EM3cHWi4T0Jbjcjk=; t=1798469073; x=2113829073; 
	b=OkVdvaYy42DlXCY1viw2upQeW0zBXazqy2MYzxn4HLCyGgoGd1XLNjnVzyM3r/pDVBtxLn79358
	mjlDM743QnLCzAykU26ym+eX40wczAfmFckrHCxLG4NjgZlMjLT3tNX62jlCwB7og4XAMl8EDpsMq
	yLghrh47XrmyGN2KHhzxNhwks6mvAzZJynjLu4eUpiRxQzHL5WQd52i7KlbYw964vcuLmtZFAIm61
	FF8f19ErEUGTdi4p6NNVULof+m5ox1AbuS8mTAk+P3smIxOyh/V0lgAXGyIHML2ULTbXpYjfXycoF
	cp23PftA24jE/WDi1M5ZV2ZkbQEzaUaflO9g==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xiBxd-0000000AktB-02wb;
	Mon, 28 Dec 2026 15:44:29 +0100
Message-ID: <75c72aeb-b658-4870-8b5e-856ff2cf8205@igalia.com>
Date: Mon, 28 Dec 2026 23:44:22 +0900
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7] sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <e82a9c7e76c6b9a004b4fe8d0773c7e1@kernel.org>
 <20261223130259.311038-1-changwoo@igalia.com>
 <22a54279ba705e0b247d864a25e7ca5f@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <22a54279ba705e0b247d864a25e7ca5f@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Tejun,

On 12/24/26 7:55 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> On Wed, Dec 23, 2026 at 10:02:59PM +0900, Changwoo Min wrote:
> I'm worried that this is too easy to get wrong, and too subtle and difficult
> to reproduce to debug easily. I don't want to push it onto each scheduler
> implementation either. Would it make sense to have the kernel also keep the
> owning sched's id and a sequence count next to bpf_priv, updated whenever
> the owner changes, and have scx_bpf_task_priv() do the safe thing? It can
> read the sequence, the value, the owner id and the sequence again, and
> return 0 unless the sequence is stable and the id is the caller's, caching
> its own sched id on first use. A scheduler which knows better is still free
> to read the field directly.

I agree. It's worth spending a few extra bytes to rule out a misuse that
would make a nasty, hard-to-find bug. v8 does what you describe.
The id is the low 32 bits of the sched id, as with p->scx.slice_oob.
That squeezes the value, the id and the sequence into 16 bytes, so a
lookup can read all three from a single cacheline where the layout
allows.


> 
> The reads would need to be acquire loads for the weakly ordered archs. An
> acquire load of a task field written in inline asm loads fine here from the
> ops' task arguments and from a DSQ iterator's task.
I used plain loads with read barriers instead of acquire loads. In
qmap's lookup_task_ctx(), for example, the same load instruction gets a
trusted task on one call path and an RCU task on the other. The verifier
accepts that for a plain load but rejects it for load_acquire. The read
barrier is barrier() on x86 and s390, and a fetching atomic elsewhere.

I'll post v8 shortly.

Thanks,
Changwoo
