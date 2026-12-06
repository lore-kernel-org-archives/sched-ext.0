Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535521;
	b=shPHT0udQi/3YmbuFKlF0Eva+NFT5ht0vYm9H0IYcM0oV50gPWunHIVPYMMQHyx1G7oZ
	 UGVER/ODpOpG7T45GGDShgDyMlPINTf3KojQ0p0Qg3P8MFSdAPMG2++mADIPukHm+Avtv
	 LY58qErp8uI/A/9I5FBlVyhHpnD6iLe3CFmqzO+vvA6M2Ih3x939WYvAhgGWqiQphB+go
	 Luvpfc2s1wWaVIehJNYlzaiYnX2Wz6nbukitDmqrErFZLnXFmNM9mrXktjwMuB/hnWRcD
	 lbBUMDtuZ4W+Evd05x3Gn5lDHYXCn8xsQpx2V54ddeOK+0GAg1LopvOubAzXMM/APRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535521;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jBoe1JPgfAFKSH89oNeVMMBkIoCXXC14tztjNr7vJDY=;
	b=MtjYAtik8oO8WYVOQPyo3ERGJ5DQbC3npqBpndjJKyJXCFYYpTtVqpl/vWyb317sdgbu
	 2vkV29lFO/Cj3wlsZGPkrye39RMfW94GISJIUSHdqy39vyh0l52h/yEaEyRFGPjln0doI
	 ETT4fqCiHofywoqoui6QaT5cvXF+B0Xleo6Zr8m1kQkFIqi+M9qxmw+d58bXvI4038ztJ
	 yZlTJLXGrL9J1oSYS8lnAIlTT8ya3ASUFvWucVhbQYhnVpqSOqeEZ5/QB6kYWBffplZwu
	 BaqCi2OrsU+wfu6TDrxHG5dxA90bLU/1pLmBSHUBVK8bgOFWMl+Jdae+POPOgAASh6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=CMnoYOo4;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B72606A31F
	for <sched-ext@lists.linux.dev>; Sun,  6 Dec 2026 05:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=CMnoYOo4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=jBoe1JPgfAFKSH89oNeVMMBkIoCXXC14tztjNr7vJDY=; t=1796535521; x=2111895521; 
	b=CMnoYOo48oZOUMi6hD6dyRbBuEzz8Bfa+TihLaIND8ohEfByZ7i67vCNyg1YRIUkx4mqaXJ1R7b
	Kj2YLiKKyBoNNP8SmhrztIA9UjEiMu6PFJwQyRKRxyphn746sC3O9FVOieC4P00Sv+t/piUCFvioT
	EPZUrP1CE+ZfLNkejBYynm2JK7c4xv9DamSzog6tDcYS5FP0wXdHPTbr8hezJ2Qlcv2yQ03Y7G8Wp
	LW52U9P8vmVHAXoFj52TmJ9lTzv7bcI51gC1UjwHWxX8EWBnpF+Ey5oPcGid/JUF7UDxFtTyde6Xl
	/mXTASViZEeBRFGtEm+J1M5wCvLCTrK05RSg==;
Received: from [58.29.145.179] (helo=[192.168.8.237])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xa4xK-00000002dPU-0dz9;
	Sun, 06 Dec 2026 06:38:38 +0100
Message-ID: <0b34d5b7-356c-4877-918a-72edd270ec08@igalia.com>
Date: Sun, 6 Dec 2026 14:38:35 +0900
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
Subject: Re: [PATCH v2 3/8] sched_ext: Add scx_bpf_sched_id() and
 scx_bpf_task_sched_id()
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261203045618.982539-1-changwoo@igalia.com>
 <20261203045618.982539-4-changwoo@igalia.com>
 <19cdfb6abd7a81ad42e57cdff168db38@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <19cdfb6abd7a81ad42e57cdff168db38@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/5/26 2:17 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> On Thu, Dec 03, 2026 at 01:56:13PM +0900, Changwoo Min wrote:
>> + * Return the instance id of the scheduler @p is on, see scx_bpf_sched_id(), 0
>> + * if @p is not on any. Without the rq lock of @p, @p may move to another
>> + * scheduler right after.
>> + */
>> +__bpf_kfunc u64 scx_bpf_task_sched_id(struct task_struct *p)
>> +{
>> +	struct scx_sched *sch;
>> +
>> +	guard(rcu)();
>> +	sch = scx_task_sched_rcu(p);
>> +	return sch ? sch->id : 0;
> 
> AFAICS, without CONFIG_EXT_SUB_SCHED, scx_task_sched_rcu() returns scx_root
> whatever @p is, so this returns the root's id for a task which isn't on any
> scheduler too, e.g. one which is already dead.
> 
Right. v3 replaces the kfunc with scx_task_sched_id(), a CO-RE helper in
compat.bpf.h, following Andrea's suggestion. It returns 0 unless the
task is in INIT, READY or ENABLED, as a scheduler owns a task only after
ops.init_task(). So the !CONFIG_EXT_SUB_SCHED case reports the root's id
only for tasks the root owns.

Regards,
Changwoo
