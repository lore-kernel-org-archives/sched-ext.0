Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831221;
	b=UutNCEl/ONTFyIF2x1BuuiEpr6gZI/HoNrxp0PYa1vsMMI0qRs9ikGrJrFWeCXrtxYOm
	 YNSwS6Z0ITzzoqBl2GkOEZkWHfae+C6mtFeBgzyPQ6qkaEqFyx8LEVJg13UXWd+Zp4gXq
	 rTPrSFEfENK6Pp1Tk3hicZZzzMYIMTJVmAXm1aV8X27Lzpi0D5FBSYy7Y7aAxfoCErdHe
	 V3Smj8Y1daZKHqWKGYobp0OCGNEJjSImWaU+Re8CEwuUaYKdoHTbdEmQXGOH4FTkgi/ho
	 rYjzycMLWulkiNV8SyOgBZKCoXtaMXF3gIhpsEeTAIIggsNXft4JjgZ+tdIHjgRVRhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831221;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rrsVbYWZaM0M0X6/Vik7sCJ5wYO7c6whULDAIVcD1Q4=;
	b=bnuSrhyzMJ30Jak77dYEjdcxxf6sR6pT0CVn8zT0ZyTTI9ZFuVG+DWOSyLvx3/BQIgAW
	 7nr+1SvqsIglVAJ4aFG91bLwuO1Tf4k4I+nn1ovCFaLFAGVSslk4Y+xVHocMbWtyK1n5e
	 mH8Had5nuoKcmRv329WyGQXtpkzodQQyVNT6kMov0sHbF5Gr+3ojjcJjyz1FJTp6PmR+G
	 c/Ph0mgApK+Dr7uA8ug+ZXB+oJPFU22Hk4gySYa4BPAL2FER3JqCGc3etF9mDLewJUaHQ
	 PD4f66YWWlIyLwiBkByCMNon/yH1f5WtF6UNYxDbgXynyUngYqN6JaW1KjFR9P317ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=g7746g21;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75FE606A685
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 15:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75FE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=g7746g21
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=rrsVbYWZaM0M0X6/Vik7sCJ5wYO7c6whULDAIVcD1Q4=; t=1796831220; x=2112191220; 
	b=g7746g21UMs6QnXxDVOXkvf0O8Bszq2T9fpBoLqLJztnIHIIitWjeliGELlY83+OY9E/8r15lxf
	OGlSK89J8NF95mlHufYHJn7OLySPAirNfEut6ec9DSyBC1rt0ttNR2wytZV3x0tWXq7UlmfShZjrY
	VHmdlmGiyAdHiGEJnIi5Dq4OGzcxXYdiFu+LID8kzXNkhHFZSe2zqQngdxK1YhjB8V154pUeuzpnz
	0zayPzMxYNNSTV8SkwB+bAJxZ3JDZyJ8+3G3MdFLxrZKMPAOA+vpWuuevepEKWPgc0mokI6iZqayO
	7Z5hGx/tYtfqhs11nrrbuX6crH0VjVOS6+lA==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJsf-00000003zSl-0qzO;
	Wed, 09 Dec 2026 16:46:57 +0100
Message-ID: <636cc51c-c234-4f44-99d3-9caa17371a00@igalia.com>
Date: Thu, 10 Dec 2026 00:46:51 +0900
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
Subject: Re: [PATCH v3 1/6] sched_ext: Add scx_bpf_sched_id() and
 scx_task_sched_id()
To: Andrea Righi <arighi@nvidia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <20261206053728.2026272-2-changwoo@igalia.com> <axU-yNX826E2RNzX@gpd4>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <axU-yNX826E2RNzX@gpd4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/6/26 7:54 PM, Andrea Righi wrote:
> About the sashiko report on this one, I think it's mostly irrelevant in
> practice. The doc already says the result is only stable with @p's rq
> lock or pi_lock held, and lockless users are supposed to tag their
> values with scx_bpf_sched_id() anyway.
> 
> That said, the !CONFIG_EXT_SUB_SCHED case is easy to close: if we move
> bpf_rcu_read_lock() up to cover the state check as well, the
> synchronize_rcu() in the root disable path guarantees that a reader that
> saw an active state can't see the next root.
> 
> Something like this:
> 
> 	bpf_rcu_read_lock();
> 	state = READ_ONCE(scx->flags) & ...;
> 	if (state == NONE || state == INIT_BEGIN || state == DEAD) {
> 		id = 0;
> 	} else if (!bpf_core_field_exists(struct scx_sched___task_id, cgrp)) {
> 		id = scx_bpf_sched_id();
> 	} else {
> 		sch = scx->sched;
> 		id = sch ? sch->id : 0;
> 	}
> 	bpf_rcu_read_unlock();
> 
> 	return id;

Thanks. v4 goes with Tejun's suggestion instead: the kernel now
maintains p->scx.sched without CONFIG_EXT_SUB_SCHED too, so the helper
is a single load of p->scx.sched under RCU, and there is no separate
state read left to race with a root swap.

> 
> The scx_punt_task() case can't be fixed this way (no grace period
> there), but it's harmless, only the punt target can be misled and it's
> already bypassed and dying.
Right, that one remains: a punted task reports the punt target.

Thanks,
Changwoo
