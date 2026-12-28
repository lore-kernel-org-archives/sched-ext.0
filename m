Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798471765;
	b=G4VAEebT4VVLFth+O/DEPABGKn7h3YR8cZsjSDr9uWgh4Q9M9q1B4Tx1kRp0/538I2Lb
	 DdOw/u5xBgRkg8ixfKy4wm0ari7tV//bYWsUpzei1PtcUefoC3aoDiypx6Vu5cW2BGYil
	 6j1WnBXazxSOi65r6FS0VrzToLdJBhbJw0dg3QEWyFojmadjphBhRfyuU+rYS+z8Q6Y0f
	 z9nha6W3jOE0U15UI7ZJtDbgjAjewLKR6MRqkN1bhPGPNj/SIsgmGYBM1MwjLGxund/MI
	 nGxmMVVC5NLs50bFB2aljWnHJx+Qp5pnPylhE0e60sBSiJdpM2066p+WjeDifQyhcfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471765;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:Feedback-ID:
	 X-Zoho-CM-AccountID:X-ZohoMailClient;
	bh=6Gnhv7n0/foI1YtMdmTVlsXRHiyrJvl4UInMz/xlE3I=;
	b=UF+bLnEAgdT316+TDu4KEfumt9GMPzPEQ245ZFEze5dzvd+AZfZWiZv3T93Cfj/i/rBV
	 MAOOf4yGjhjvyhAQe3yGeLuycObd8oj8XOHS9BB5CY5ExXIZoWgEx1+XJ2LEAQmyH/Wlu
	 CGnP2OMUaZR9sPqmLCCv9T+s+DvwOaZaO/NQnTwntm/UB4biLwi8AyYKYz8WTKFtEaI0q
	 PCoBTaLTcChJyUthq1ne+QifGjXQPWa6gwaX12fSPRRuc+hcEnlaEoD/FZhh7EMMA7cBb
	 +uUOl7AIcHU0ORIBfk2v1NKpRGrJKRD3ChjkgFc/Yq6rgvG7Hk+aAVagc3tpYgWmmUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zohomail.com;
	spf=pass smtp.mailfrom=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=V9S41Nti;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.91
Received: from sender6-pp-o91.zoho.com (sender6-pp-o91.zoho.com [165.173.180.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A455606A31F;
	Mon, 28 Dec 2026 15:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A455606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zohomail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zohomail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=V9S41Nti
ARC-Seal: i=1; a=rsa-sha256; t=1798471763; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=auxD0wHhX9qi/y4N6yibV2wJbvzepU4DdtwBHiAMFhI13BX0CmhJxY6gZ6Jy5mzMXq2WmJsI5AYKcEikvQuHnI+Wj81mIyQZdgOQZJuE0TXuMgWGS2Q1aVS3Q9jwbv/Q6Gw1s7jPsOK6pQcongnMtMWrCbSktjhc5xyPrymM0xU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798471763; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=6Gnhv7n0/foI1YtMdmTVlsXRHiyrJvl4UInMz/xlE3I=; 
	b=YvZvTLXeoH1nO2rjgii/6eGXSZUIAJjvQCQKe/Hxbz2bcSeixKJCX1j8oTIZAyj2l3vWmCLRRH1K1kUOs8GiMvLZL5Jwp87aM790gKkx7hgZWyjeRF7lxMEbF2yO6AyuCO9xpkhLfXGoId43hig5KTEUIngEzIDnj6hHsActwHs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=kingxukai@zohomail.com;
	dmarc=pass header.from=<kingxukai@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=V9S41Nti6N9jA0ccT80CB5PPS+gvg4lB90SjIF9h6XeSekrpj1ap/T7wjKZW9ueW9gIMMtOjiWmpPvxXXyqTVRC0C6scXOn/9sIpOsbQYiOIhtjRYvRIv4POBdUHLCZ4tLg75Qy2RRLaiQeQfpXdn456P8bPe/eA1QaS712EqIg=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=6Gnhv7n0/foI1YtMdmTVlsXRHiyrJvl4UInMz/xlE3I=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798471760966236.00418238707528;
	Mon, 28 Dec 2026 07:29:20 -0800 (PST)
Message-ID: <2b41eecd-cfd7-4f76-9f0b-5baee8117259@zohomail.com>
Date: Mon, 28 Dec 2026 23:29:16 +0800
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
Subject: Re: [PATCH RFC v4] sched/core: Separate task selection from donor
 commit
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev
References: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com>
 <sashiko-outbox-289189@kernel.org>
From: Xukai Wang <kingxukai@zohomail.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-289189@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Feedback-ID: zu08011227a5b2c66dfa095e9b1a577d5500004ed90bb7a1dfd6da685474351a6a43add73da1b6701931ef3e:ZohoMail
X-Zoho-CM-AccountID: 2ee5dd3c83366259b2ba1e9826250ffebed1ef2dd213857d649ad25aba73b429
X-ZohoMailClient: External


On 2026/12/27 02:53, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] sched/ext: proxy_resched_idle() skips ops.cpu_release() on
>   higher-class pick
> --
>
> commit 4d53b419ccd275e75b31178eb7f51825ff5c258a
> Author: Xukai Wang <kingxukai@zohomail.com>
>
> sched/core: Separate task selection from donor commit
>
> This commit defers put_prev_set_next_task() and rq_set_donor() from
> pick_next_task() until after proxy resolution succeeds, and updates
> sched_ext to scope its proxy-idle handling to proxy_resched_idle().
>
>> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
>> index 4d6353082339c..2eb0216de501f 100644
>> --- a/kernel/sched/core.c
>> +++ b/kernel/sched/core.c
> [ ... ]
>
>> @@ -6934,32 +6925,45 @@ static inline void proxy_set_task_cpu(struct task_struct *p, int cpu)
>>  	p->wake_cpu = wake_cpu;
>>  }
>>  
>> -static inline struct task_struct *proxy_resched_idle(struct rq *rq)
>> +static inline struct task_struct *
>> +proxy_resched_idle(struct rq *rq, struct task_struct *donor)
>>  {
>> -	put_prev_set_next_task(rq, rq->donor, rq->idle);
>> +	struct task_struct *prev_donor = rq->donor;
>> +
>> +	/* Do not attach the candidate's DL server to idle. */
>> +	rq->dl_server = NULL;
>> +	scx_set_proxy_idle(rq, prev_donor, donor);
>> +	put_prev_set_next_task(rq, prev_donor, rq->idle);
>> +	scx_clear_proxy_idle(rq);
> [Severity: Medium]
> Can passing rq->idle here cause sched_ext to miss ops.cpu_release() when a
> blocked higher-priority donor preempts a sched_ext task?

|Yes, this can happen. Thanks for pointing this out. If a
higher-priority donor is committed on the retry, the previous donor is
already idle, so sched_ext misses the cpu_release() notification. The
IMMED reenqueue path doesn't cover non-IMMED tasks left on the local
DSQ. I'll address this in the next revision. There is also a related
issue with the pre-patch ordering. put_prev_task_scx() can invoke
ops.cpu_release() before find_proxy_task() has resolved the selected
donor. For example, a blocked RT donor may end up being migrated to the
mutex owner's CPU, and the original SCX task may be picked again on the
source CPU. By then, ops.cpu_release() may already have called
scx_bpf_reenqueue_local(), whose effects cannot be undone by a
subsequent ops.cpu_acquire(). This seems to be another example of a
provisional pick triggering scheduling class callbacks with irreversible
side effects, which is one of the motivations for this patch. For the
sched_ext folks, should a temporary switch to idle during proxy
resolution be transparent to the cpu_release()/cpu_acquire() pair? In
other words, should cpu_release() only be invoked if a higher-priority
donor ultimately takes over the CPU?|

-- 
Thanks,
Xukai

