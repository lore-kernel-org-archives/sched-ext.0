Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831233;
	b=AMsl8YPfIlQziHz3GfGklCgFOKJWQ1DmICriAAS/7HrqX/RUgiBQUjJj9iMky8MtdkZX
	 QpQbbWk5Ye2m6OQe4y5glhgXEOZUU6y2T+KcP70hGvgox2IoyonvOn3xfUUGALwN1gs3G
	 kvyo38soCkx0CDFtL0XDqaprctPrGMkMi7Zq0mT4ixC6cJQXp35mnyMtVnM/Qyd4Rbnuj
	 gDQFwDhOf0pH3qWKh5InkiUBmsg5NhrdkshkHV1H6Hrea88iGTSNfEy4Oqd4y/DdY4PBx
	 +pc6TWxoVEEIwS85ix4QuJD8kLN57PHUFJbpGbbO2k2SmFYvajDYRveu/GhllF69XHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831233;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=edWYLbzMG4/zr1vFRTLRAB2MRWiVx5AjWnDOHf4ATlo=;
	b=XDCkp3FyoZwo0k6L/6Nv7+4HZdGRGBGCnBA+sj1HXpvYcn+AgpSwNlEDvWHfuAgeNSOG
	 Y+ZYPzca+Wlgv+daT6ShNKjq3lSysjSItgb4NjHjV33TxmezrBxARrARHsz+DdUeYF6GY
	 7gbwKYgYdNN7mNZT1A/doqP6AetFE6RZFfUIqPv1jNeMAXuTKb+sNk/DWrchFlBLIdshG
	 wuKIGun+pIkIllxPfcB9siVbH0Da6Vn8TbCYcNNpA/VybhVx4fuLvS+Hryuos+bSN0sO/
	 uwNsVVFGlnNrAhjG8Y4xA083/1PZG18kXDRoogaiYy7o/KEtRqN73q4onf9W3N7lozQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=jhI1L5P2;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37417606A335
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 15:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37417606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=jhI1L5P2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=edWYLbzMG4/zr1vFRTLRAB2MRWiVx5AjWnDOHf4ATlo=; t=1796831233; x=2112191233; 
	b=jhI1L5P2V9gvaMi4qGd38fzw8rGH18wRXyatgYuNV7EeYJedyEa7OM6OqWGMViVaoHyqbX9/n/S
	QeaYzBjyehOzAcpmW2FmN70Va23ap6qLs2cc6PRQDBTGMWHIUPWo0R9YbZAaopIIDckf3Vyz89xBE
	oL5xO5GdkaY6WkPOGvxdj4PIoBiIDBzv/Z5fQyyBXiHs+EMC3FaEYoZ754ndR8xwYdrcJOUU6qcZl
	Z3/7LbfGaqw6KfFVub64SlIOFN9I3lG+jGEaH9l6hyeAZL8ITEWbgC9hUp5w7yu7e0PUTaokT9Cnr
	99QAXx31HcUy1flbXFIkBtxamGz4l95J0rtA==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJss-00000003zT9-0PZo;
	Wed, 09 Dec 2026 16:47:10 +0100
Message-ID: <bd8bced0-c90b-4cff-94e4-8f369e4d3a3a@igalia.com>
Date: Thu, 10 Dec 2026 00:47:04 +0900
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
Subject: Re: [PATCH v3 3/6] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
To: Andrea Righi <arighi@nvidia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <20261206053728.2026272-4-changwoo@igalia.com> <axUZhLr1U3X_tB5H@gpd4>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <axUZhLr1U3X_tB5H@gpd4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/6/26 5:15 PM, Andrea Righi wrote:
>> +	/*
>> +	 * Opaque value owned by the task's scheduler, typically an arena
>> +	 * pointer to its per-task context. The kernel never dereferences it.
>> +	 * Set with scx_bpf_task_set_priv() while @p is on the scheduler,
>> +	 * from after ops.init_task() until ops.exit_task(), and cleared
>> +	 * after ops.exit_task(). Any BPF program can read it, so a tracing
>> +	 * program can reach the context of the current task with a single
>> +	 * load.
>> +	 */
>> +	u64			bpf_priv;
> As reported by sashiko, on 32-bit architectures a u64 store/load isn't
> single-copy atomic, so a lockless reader could see a torn value. Arena
> pointers don't exist on 32-bit anyway (arena is 64BIT && MMU only), so
> maybe we can simply restrict bpf_priv to get/set 32-bit values there and
> add a check like this in scx_bpf_task_set_priv():
> 
> 	if (!IS_ENABLED(CONFIG_64BIT) && unlikely(upper_32_bits(priv))) {
> 		scx_error(sch, "bpf_priv 0x%llx exceeds 32 bits", priv);
> 		return false;
> 	}
> 
> Thoughts?
Thanks. I went with Tejun's suggestion to make the feature depend on
CONFIG_64BIT, as BPF schedulers and BPF arena need a 64-bit kernel
anyway. v4 builds and registers scx_bpf_task_set_priv() only on 64-bit
kernels, like sched_ext's other arena-dependent code. On 32-bit, the
compat wrapper finds the kfunc missing and returns false, and readers
see 0 and fall back to task storage.

Thanks,
Changwoo
