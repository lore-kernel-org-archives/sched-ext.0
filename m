Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600422;
	b=LFEir/R1bM5IoPTIwC/QqetAfEIb3tomnBjUfvh9Mx598Jze0y6BVzhK0GDF8nGx0exc
	 xmpq67CHmcYh4AcHiJ7RRX8ds5KIoM/jtJLknI3sFvJwAdHHPpkoFNh5sJ7FconyG5V07
	 Wo9/rw9tpt6FUQhLw9lBQ7Z7uYJGzLHTohT9JPQZX9DKf8VvrM7ftV76s1SYKFMXbBI0w
	 eMpQ3CVHs9kK1/QHrNM3dpD1JwTuLJHPHWMGKIjlJ9KjfrgFoYSPbZsLakrY2B99/9glV
	 TbRchqPNdVfH6M7X6T4s8tOuVukT0HrMAuNXtSvw97iZ/5HvSBT6dRXmR8JxflZ6DqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600422;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=d3qRA7RrZzhdjXmAoV5j00I/esLHkMLiNI6N6NTWpH0=;
	b=ojEE7f/3YyEEzHU9h5dn4X21FqHMx4lYK2Jy8n4RA/GCdU45u7eTeCzvwCvYGGFuRDj2
	 o/DFxyrnv3Q/tu+CFAEm7xWakEWADEeA3NK/3MuSmJztbEJ03vtceOSY854hssI8KHENf
	 ihVKf/kpcy1XdVgkPl7E+pfnI/9csjoPkhYoCwa02vEvjXzgQSwco5hYxyvsEKYW0znVd
	 SyWgiafBMAu0Jc060zHBA3X6qvjUzLhAXXXxjaJjVuYjgQ5eaghjAFT6qqjQ6sX6JhwqD
	 uR+P33rnb8mZ2YggK9nmKb+ZWMiXUzMPHHrOABjE6vs/yw194XUE21JaD5WR+XaKJTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=e+cIgX4F;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C33606A331
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 13:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C33606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=e+cIgX4F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=d3qRA7RrZzhdjXmAoV5j00I/esLHkMLiNI6N6NTWpH0=; t=1797600420; x=2112960420; 
	b=e+cIgX4Fc0hG2z33zrVjeHV06cPey8nK58LoBkg7ucFMd+w56FRRzydWh5UvYSA9ULwJWE8ZheS
	97oU4v2FXyp0uhskQl+SmGfI/Ee9+gvWtgCA4LVNooTJtFJyWT6AUC17TdqsBi7wPwUxgxmHQ9LsG
	bR89rYJrcWsXkRa+IdEUJA4Y55cLAbWKZKmkLyNyox+A2JSjBN65UlMtY2I21BJiqe6yt1LbAEyCp
	gRmvZpHqCVM8Q3mSciPBXSBzGRf+wf6dslEk25cgTn32zE9HcL5GEu+Af6wCrDo3MSqsDy2hAXgbx
	zFGEKO5WOrAEcFQSrwbhlHXYxm7m6YbdSA7g==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xeXz6-00000007mUm-1lVd;
	Fri, 18 Dec 2026 14:26:56 +0100
Message-ID: <a713e152-b8bc-4d95-b900-c907e71d46ce@igalia.com>
Date: Fri, 18 Dec 2026 22:26:50 +0900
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
Subject: Re: [PATCH v5 4/7] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261212014406.2730744-1-changwoo@igalia.com>
 <20261212014406.2730744-5-changwoo@igalia.com>
 <69558be1a148aa3c82bea8bd25fa3dc3@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <69558be1a148aa3c82bea8bd25fa3dc3@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello, Tejun

On 12/16/26 4:32 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> Sorry about the runaround. Staging the value through the kfunc was my
> suggestion, and now that it's implemented, I don't think it works.
> 
> On Sat, Dec 12, 2026 at 10:44:03AM +0900, Changwoo Min wrote:
>> @@ -4846,6 +4847,9 @@ void scx_sub_init_cancel_task(struct scx_sched *sch, struct task_struct *p)
>>   	lockdep_assert_held(&p->pi_lock);
>>   	lockdep_assert_rq_held(task_rq(p));
>>
>> +	/* @p won't switch to @sch, drop what its ops.init_task() staged */
>> +	p->scx.bpf_priv_oob = 0;
>> +
>>   	/* @p was never associated with @sch, dispatch on the explicit @sch */
>>   	if (SCX_HAS_OP(sch, exit_task))
>>   		__SCX_CALL_OP_TASK(sch, ops, exit_task, task_rq(p), p, &args);
> 
> AFAICS, when a task is initialized for a scheduler but never switches to
> it, the scheduler loses the value it staged. Its ops.exit_task() can't get
> it back, and what's in p->scx.bpf_priv there belongs to the scheduler the
> task is still on, so it can end up freeing a wrong pointer.

Ah, you are right. I missed this scenario. If a task initialized for
scheduler Y fails to switch to it from scheduler X, Y's staged value is
discarded, and Y's ops.exit_task() sees X's bpf_priv. That's wrong.

> 
> The underlying problem is that a task is on two schedulers for a while
> across a sub-sched transition, initialized for the new one and still owned
> by the old one, and there's only one value.
> 
> p->scx could keep two copies and present the right one to each scheduler,
> but that'd be too complicated. One idea is making the value an out param of
> ops.init_task() and an in param of ops.exit_task():
> 
> - ops.init_task() writes the value to a new field in struct
>    scx_init_task_args. BPF can't write to the args struct right now, so
>    bpf_scx_btf_struct_access_common() would need to allow the field, like it
>    does p->scx.disallow.
> 
> - The kernel keeps the value and installs it when the task switches to the
>    scheduler.
> 
> - ops.exit_task() gets the scheduler's own value in a new field in struct
>    scx_exit_task_args, whether the task made it onto the scheduler or not.

I like this approach, though it narrows the scope I originally intended.
The semantics and lifetime of bpf_priv are clearer with it. From the BPF
scheduler's point of view, its value is set in ops.init_task() and
handed back in ops.exit_task(), and p->scx.bpf_priv shows it while the
task is on the scheduler. More specifically:

- ops.init_task() writes args->bpf_priv, and the kernel keeps it in
   p->scx.bpf_priv_oob until the task switches to the sched.

- The kernel passes the sched's own value to ops.exit_task() in
   args->bpf_priv. On a normal exit and on a handoff between schedulers,
   the old sched's ops.exit_task() runs before p->scx.sched switches, so
   the kernel passes it p->scx.bpf_priv, which is still its own. On a
   canceled init, the kernel passes p->scx.bpf_priv_oob and drops it.
   p->scx.bpf_priv stays with the sched the task is on.

So each sched gets back exactly what it gave, and p->scx.bpf_priv
always means the owner's value. As no BPF code can set the value
anymore, the kernel can also clear p->scx.bpf_priv before
ops.exit_task().


> 
> If it goes that way, I'm not sure where scx_bpf_task_set_priv() fits in or
> whether we need it.

I don't think we need it. This design fits the task context caching use
case better.

> 
> That's just one idea and there may be better ones. What do you think?
>
I'll rework v6 that way.

Thanks.
Changwoo Min

