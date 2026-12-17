Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526851;
	b=RFFR0P7pPAAjFUMJ+H5BkSBmxX1eXZxMxlsRpattYrRLia/4n+IqYz7y+SpEwRcSpPfJ
	 vVJiIWs9bCbsM+/nsr2YRSn4DTfcwm861M0pnLxaZCnoYkFJagYdxZP0wblNAqIeQjeop
	 +6Kdu11VFiBSt3Tg41kummTI9jb9/BNALCzZ8DtFBT5igxsaV0LPCgI0EHBbe2SJgk6HF
	 gtIvzQeOwFQDKeKD+pPOiLCSdDEzoOwohf5cgjAgxBamI15gXDOsfhv7qi9sL6g46djoT
	 5lh2Fz/n0bm9RE1hOHez7h9zpD7omM/sPc1lnyFCQ+TI1uodX2Vk0NmeHNaL9rfaEUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526851;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jZPGqh2XnX4kZdo6pEHw+4gOdUxDcHSkhNZKRnedw98=;
	b=0Km0cNkdkeUW5Kf42QNaXGhsx324y7nVy8//Xy8muRudXjtEltO58we4nYRbfq6kcNuC
	 6slyRKw5IdTeSNA/a3U1Tbs3Tb43o3nyzVEjSMyRv61A2uw3K+JT+dNDULClDD31xPtFV
	 KQR7U0j2lEvGBtZWDc0NV3JxIsv2hP8cXcl6AjWwQGOldPXQ6pTgz63Tdt3ypCAO9M6kZ
	 RO9iIEsZGZlrYLCjxfagT60F0QFEWHbooHiDbVEXnEDV3DYu0gGalcEm8BzuG0CRNpx1A
	 KhMkQw1YwKjw60kuFJcV8WtXzsRZfmEaX9oHrQSoQplMgahQVfkqcj6BsYsPRpGOwqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=QgOuq3z1;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7C6606A691;
	Thu, 17 Dec 2026 17:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7C6606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=QgOuq3z1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=jZPGqh2XnX4kZdo6pEHw+4gOdUxDcHSkhNZKRnedw98=; b=QgOuq3z1LjhNjYp1O4K5rCZlsy
	biQg88alQuL4ZxWlldiIBxVBg5UrEYO+SFRxh7gkOOXjnrMPQuaE+/HuN7lDfq+yDo7hc6ewTSF7L
	zlaLLSP6jw07CWpLkG6Twb0UBMzlF2GFP4DYeLgX30VnYPPnrr8qnzNQrymKlbDWN7qh1gy0SpnMt
	9vrIiajCLW57FwcRFIuu+xMe8sqdynxFQzePZyYyBl36gIuX8ahZbEVnkZ6oNsDO08jnrMVMuQeaY
	q58T5bzyJhV1sgWvybB/Cpzw7IBUH9pKcXQQKj8hvpVK8CMsThw47puR4ZioVYs7Gt6zFl3t04dZ6
	D98Jplfg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeETh-000000096q0-1jJE;
	Thu, 17 Dec 2026 16:37:13 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 52487300454; Thu, 17 Dec 2026 17:37:12 +0100 (CET)
Date: Thu, 17 Dec 2026 17:37:12 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Kuba Piecuch <jpiecuch@google.com>
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5] sched/core: Renumber WF_MIGRATED and
 WF_RQ_SELECTED consecutively
Message-ID: <20261217163712.GL2160990@noisy.programming.kicks-ass.net>
References: <20261217162921.665049-1-jpiecuch@google.com>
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
In-Reply-To: <20261217162921.665049-1-jpiecuch@google.com>

On Thu, Dec 17, 2026 at 04:30:32PM +0000, Kuba Piecuch wrote:
> __ttwu_queue_wakelist() and sched_ttwu_pending() propagate WF_MIGRATED
> and WF_RQ_SELECTED via the adjacent task_struct::sched_remote_wakeup:1
> and sched_rq_selected:1 bitfields.
> 
> Renumber WF_CURRENT_CPU (0x40 -> 0x20) and WF_MIGRATED (0x20 -> 0x40) so
> that WF_MIGRATED and WF_RQ_SELECTED (0x80) occupy consecutive bits in the
> same order as the task_struct bitfields. This allows Clang to fold the
> flag extraction and packing at both sites into single shift+mask or
> bitfield instructions, while keeping WF_RQ_SELECTED at bit 7 avoids a GCC
> code-generation regression in ttwu_queue_wakelist().
> 
> No functional change.
> 
> Link: https://lore.kernel.org/all/20261217144841.GK2160990@noisy.programming.kicks-ass.net/
> Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
> ---

Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
