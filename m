Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535514;
	b=KuYaQ5VYSrhFh8q+EG+jrT776BSQHnmkDx7SGtzxpq5JutJnShv3T9PkAQIVdY7CQRMR
	 BJ5jX5nA1WaunYKLmTKHs1TmQX7nDSarVch0KrLscul5K1jRksHIHIXkvumNZnwG3gIOu
	 KBK0HgJpodd0cWXiIGwRdEauyCxcoWGcnjVXLCFY1NptoLpN6GvEYHuJWp3lpesiEQFxL
	 6DHpH9jlaaeFFoQlHAdFPNRU2cjdUPk/4EjxPNQ41cq4QBGS0rlVKs09P1PfQCijNAToL
	 JwTamfm35G+2dUsVbeYKgOmpym1VhUpIdtCxTZatam7nhHQ9sJ/YtwPLIavHlgn9Ktg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535514;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WUTa5zkRXbOZpB8n2sc1xSLZZQ48N7QJmVH9Ei7Io5o=;
	b=oTNeKGIKiVO8ITde5lfeGCCHxc3J6C2V3c6u8dyfWBVMvHyv3OWYxmcHhF6LoKgM4TM5
	 91eZP74Wz3A9k1wujg4CBC5TnC2ybYX+3pcfzQsnCafFrx/v4vkiziS4F5lefj4IOO8/G
	 iCtTTOxtwjgshA12CFOTP54QALiWNhbnybM7sS/bRI9oSO/PE8UiSYXUNjyNd5o4YyjOS
	 8XWVCdz0NrzXckgfmczJH+YmdejRMO2B6u6jt0874Ws8Eq+/uKJ2QPO9zIT2YGaEJKRdk
	 RNskvLbRJ7htYPK1Epyq4PmQJ/TtIYslkCO+6uG6DAWXOiV+ITJt0bktiE8vznUqE+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=cvyernGD;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6AE606A31F
	for <sched-ext@lists.linux.dev>; Sun,  6 Dec 2026 05:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE6AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=cvyernGD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=WUTa5zkRXbOZpB8n2sc1xSLZZQ48N7QJmVH9Ei7Io5o=; t=1796535513; x=2111895513; 
	b=cvyernGDF+uCnBDxKB6CwjYOT9is6xwx7gkAoxJsSSUzJR31ev8+mtLVUJvwVcYbkoogISTYS+D
	8Ly0wBYkV1BC3l4d92d5p1LPga7sHqpNuYJhhBFZ7a1mhufPjRfmDM62bQVJBTxs+GKJ3FkwUO3Ez
	4ZY6OEZ6q4H1vmW2bZ+PecZkH8h3IqUPrC8BYDB0xyRORiBt0QGX51K5CNVdBc9TQNkb8ao3xYRTx
	ZNQC5g46riSWwcwHEIrlNWC2vgF/Na/tJlGw29N70wZZgzluU0/EURg88wS0hRn3vW2LGpSATmWAP
	nXEF8dps4kyQL1F9CfpFlNPEVxMXYWrEyajA==;
Received: from [58.29.145.179] (helo=[192.168.8.237])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xa4xD-00000002dPU-0dNT;
	Sun, 06 Dec 2026 06:38:31 +0100
Message-ID: <5eed9c65-ef2e-43d8-9c21-088e20a8c56d@igalia.com>
Date: Sun, 6 Dec 2026 14:38:26 +0900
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
Subject: Re: [PATCH v2 5/8] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261203045618.982539-1-changwoo@igalia.com>
 <20261203045618.982539-6-changwoo@igalia.com>
 <03643694988c245d0cf8da3f7ee61680@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <03643694988c245d0cf8da3f7ee61680@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/5/26 2:09 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> On Thu, Dec 03, 2026 at 01:56:15PM +0900, Changwoo Min wrote:
>> + * From @p's own ops, ops.enable() included, @p can't leave the scheduler
>> + * concurrently. Elsewhere, e.g. from a timer or a tracing program, the write
>> + * can race @p leaving and outlive the clear, as with
>> + * scx_bpf_task_set_dsq_vtime(). Synchronizing such writes is the BPF
>> + * scheduler's responsibility.
> 
> This seems problematic with sub-scheds. AFAICS, a write which races @p
> moving to another scheduler can land after the clear and leave the value on
> a task that the other scheduler now owns. The other scheduler would then
> take it for its own value, so e.g. a sub-sched can make its parent fail.
> 
> We have kfuncs which can be called with or without the rq lock held and
> grab it as needed, e.g. scx_bpf_cpuperf_set(). Can scx_bpf_task_set_priv()
> follow the same style?
Yes, v3 does that. From an op called for @p, it relies on the rq lock or
pi_lock the op holds. With no lock held, it takes @p's locks. It fails
from any other op, and tracing programs can't call it. The ownership is
checked under those locks, so a write can't land after the clear.

For lockless readers, the store is ordered after the stores that set up
what the value points to, with smp_wmb() and WRITE_ONCE().

Thanks!
Changwoo
