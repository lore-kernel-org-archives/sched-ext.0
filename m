Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798472293;
	b=yRqqjqJXNoLSbKZESU3w5vuTqxx+GrzcvK/LvB2DvPmqY9JUdCra0IsC5d7r543wVhBU
	 QAdRsNvH+xaJo0mYfnoPeHBq/tXJe7zioD6ZJJ3xDN9klmkV1DsC3yMmgzD8gmjKnkiYq
	 qtzPy64+yXOOeG8vs+cvtBSt6JKyo/NmkAK15oLqKTXx8Te2AAMrXDBYq8hy8csSBLVo0
	 Yq9zlYRqy1Z0O3f97/hAyQRXKMZhPVADabRqTZOWY9ULOVy/CUsVEwBLYLkNMvauKbReZ
	 IM+314l0ndEBbqBWwYzetli4IUbJwOvIp7Ohuc5hs8ae7OC6tQ39JHWNf64a8LqLBXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472293;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:Feedback-ID:
	 X-Zoho-CM-AccountID:X-ZohoMailClient;
	bh=5fqbIEoyBld3LpUApw/Li+Q0tR9gT4NTL4/bhonwln8=;
	b=ksNR8wZm+6AurE6m/0J1CMnTsQ0WVWJ2miVOHpjgARRyQS24b8HnTgg91ZP0VJSuJD+a
	 WZonzFTeOcfuWnd8o6jkX9DI9vtuBIXcae7a3a+fmnGRTVce/yu+MiA9lT6eGqRsvZ9+v
	 DUuvSc8x/VOuMhbJYBee+CV+L6+YVG14pK6UKhtw7gumBV3x1O6vR/R7vVuTijT3nt0Qq
	 XANO9KMpowKeoAG5P7N3xTW/oaUzHkpAKQ59cPTO7nn++wKEl8d6w2xdYNTHQJEXMB/0x
	 WWBQ1CBx8xnQ2JNPjyokCuo0COn7RzwwRar4GctsCnliO9viUDbYZn9ICfKSAUVw9iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zohomail.com;
	spf=pass smtp.mailfrom=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=YAWSI3+M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.91
Received: from sender5-pp-o91.zoho.com (sender5-pp-o91.zoho.com [165.173.182.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC42606A31F;
	Mon, 28 Dec 2026 15:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zohomail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zohomail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=YAWSI3+M
ARC-Seal: i=1; a=rsa-sha256; t=1798472291; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Avn5T3etAvydoAQBEjomz0EH2djn0pYvtkn0kSFY1yPmt9bXQDKe+cpXZPwtDDZRVU4QksRf0tYZjXfhH/M1N4RhUNdvWx7dejObdrSW6c7zW7X6hQ5JtzQxGr2AXazI1zg+v0QHM7sxRsbB1MLw8bnaODIbPp1yEMEV5xGoXnQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798472291; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=5fqbIEoyBld3LpUApw/Li+Q0tR9gT4NTL4/bhonwln8=; 
	b=P5Vq3QcbEYkXlQGNhPmRYSK3UWmUhzc8f9uqGKGwqKPVzKPC7T4bnm4+vNI3LPjnecptrKlhE4kZHI6apODdcoon88ZIIFdfmZT1lBVjkDGm8iqjpXIkde0b8VFDX9zbZPI3qF3gdb2bJ/SK5HmX3Gva0OOQqEnKVxC37csiXhk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=kingxukai@zohomail.com;
	dmarc=pass header.from=<kingxukai@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=YAWSI3+M1NhS5fJq7i45cGR2F+S2cowBdKP8jyZWbMOf4Kk7CCiMd2cTSS1flhnFnQEXUCUhtRDBO/rNpcieaPSLsSvkjRtQpQGrJ65xE8RIgDb294YGplbP4a8gOkUpXy+e8YJi4paUQi7bCHHCYUpH8gAfx/CsNcErYSFxiTA=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=5fqbIEoyBld3LpUApw/Li+Q0tR9gT4NTL4/bhonwln8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798472290443700.4575541795488;
	Mon, 28 Dec 2026 07:38:10 -0800 (PST)
Message-ID: <636289a4-c7e5-4a0d-89ea-9f10fe115ec1@zohomail.com>
Date: Mon, 28 Dec 2026 23:38:07 +0800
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
Feedback-ID: zu08011227711f177f5ce14e18f87661280000be6796ae98c1b8b79fd243689f567b6b9caf18b721fee60791:ZohoMail
X-Zoho-CM-AccountID: 2ee5dd3c83366259b2ba1e9826250ffebed1ef2dd213857d649ad25aba73b429
X-ZohoMailClient: External

Sorry, my email client messed up the line wrapping in my previous reply.
Resending with the formatting fixed.

On 2026/12/27 02:53, sashiko-bot@kernel.org wrote:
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

Yes, this can happen. Thanks for pointing this out.

If a higher-priority donor is committed on the retry, the previous
donor is already idle, so sched_ext misses the cpu_release()
notification. The IMMED reenqueue path doesn't cover non-IMMED
tasks left on the local DSQ.

I'll address this in the next revision.

There is also a related issue with the pre-patch ordering.
put_prev_task_scx() can invoke ops.cpu_release() before
find_proxy_task() has resolved the selected donor.

For example, a blocked RT donor may end up being migrated to the
mutex owner's CPU, and the original SCX task may be picked again
on the source CPU. By then, ops.cpu_release() may already have
called scx_bpf_reenqueue_local(), whose effects cannot be undone
by a subsequent ops.cpu_acquire().

This seems to be another example of a provisional pick triggering
scheduling class callbacks with irreversible side effects, which
is one of the motivations for this patch.

For the sched_ext folks, should a temporary switch to idle during
proxy resolution be transparent to the cpu_release()/cpu_acquire()
pair?

In other words, should cpu_release() only be invoked if a
higher-priority donor ultimately takes over the CPU?

-- 
Best regards,
Xukai

