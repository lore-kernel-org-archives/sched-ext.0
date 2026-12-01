Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123070;
	b=hTvLa5v95VrTOgsEgNpAeQDTW2MB4ec9mKm6sjBTC5j4wsDWrePHWQGunCoec6HT8b8l
	 3+F6n1fHTWl+LvHvIJNv6l8du+seTUCuaQf8VYytklvM8FlzAHxQNOZIO2TdcKZE48OPr
	 QiJJKZ3ZJjLRKDL+X63gLV/XbnIAdaFs9e85tQxZjgdgPko1+qvOdR4Muuw4UNVt/9MpN
	 kp1E8XaS3S+4lqvtfAiE+yIFtVuPbsZ9V76nVSmIzVu4G6Qi9U/EjA8Idf7dZHquSN5rQ
	 QHaMse9XT9cn31fIi2Ws51yeDcH/Rd67TiJYR6+ExH3HVMZuqGi33uf+EmMI/mMPjfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123070;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zsnYbGW2ft3PzHdXSBvckMwNuW8MaQJoVwv4OIpcLW4=;
	b=oJqgKDm2XIAmgLJWB9toJds5UrvwLF5csMycLvNvozloe4+vKudqv7IjKh0EmcyAHSCZ
	 qJoYYiROfSXzfrYJHx2EMJCsa4WC179s9K9Agbc1h+cV6gdY3U37Bc7s4E2rrN8VhuPG+
	 PtNMgCJOqHhVfkFUB7/h8yLbMaBYVQBywn6p44wA585iFK0JoTEW/2VjhsUnVdlv7Mlvw
	 zHC8H+vStonwTPJ6Ha9YI13T+Pc5LiWClK99glzrjiFeWi+rj7Oc9ne8bCl3DP1Gdqse+
	 rxnmJPT+zqLXnT4sJU1iZUcYKi/RbL5e8Ny5c3Ofy58uYXc76S96qWeB2LfC1KKXSxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ef+WXX4L;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19273606A31A
	for <sched-ext@lists.linux.dev>; Tue,  1 Dec 2026 11:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19273606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ef+WXX4L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=zsnYbGW2ft3PzHdXSBvckMwNuW8MaQJoVwv4OIpcLW4=; t=1796123069; x=2111483069; 
	b=ef+WXX4LsO0kgEQC8YorHggTTU7IdTGj1G/dtJggqerQCJdGFsNLq2prlFLOhu4tfo5wkFNeM+j
	OPDy6MVlSILgZT5ix23/Jvjxf7FhzR9CUh8u/gzTg1Kk/95TuAel3fzE1Ew0V91wr9yfv5ZemGlr/
	ujMT+GvDOYGmJU6NHi7+6XyfW6ITvURIfI1z3b+JHJEJzzvukU8HWco/jSGkt5oFEtOsEct+MsBPR
	Nfub3nx+T+Ya+Q0QjLrmB0wP6Zub2rPtqBjDXk5A653d8EuwA5bY+gLIxO5cPpSU1i/aZ56lihgyI
	OxSS/jWwNipyaTXWgecCnx8dQ9D52mkktphw==;
Received: from [175.211.71.73] (helo=[172.30.1.98])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1xYLes-00000000bwD-1X8w;
	Tue, 01 Dec 2026 12:04:26 +0100
Message-ID: <915123d2-d173-4a1a-974e-7474ef523203@igalia.com>
Date: Tue, 1 Dec 2026 20:04:21 +0900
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
Subject: Re: [PATCH 3/5] sched_ext: Add p->scx.bpf_data for O(1) task context
 lookup
To: Andrea Righi <arighi@nvidia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261201054850.780664-1-changwoo@igalia.com>
 <20261201054850.780664-4-changwoo@igalia.com> <aw57uMvkiKrLBBBI@gpd4>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <aw57uMvkiKrLBBBI@gpd4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thanks Andrea for the review!

On 12/1/26 4:48 PM, Andrea Righi wrote:
> Hi Changwoo,
> 
> thanks for working at this! Then I can finally remove the ugly
> p->scx.dsq_vtime hack. :)
> 
> Comments below.
> 
> On Tue, Dec 01, 2026 at 02:48:48PM +0900, Changwoo Min wrote:
>> BPF schedulers keep their per-task context in task local storage, or in
>> an arena allocation reached through it. Each lookup costs a
>> bpf_task_storage_get() call.
>>
>> Add an opaque u64, p->scx.bpf_data, that the task's scheduler sets with
>> scx_bpf_task_set_data(), typically to an arena pointer to its context.
>> Any BPF program reads it with a plain load. The kernel never dereferences
>> it.
>>
>> The value is valid while @p is enabled on the scheduler that set it.
>> scx_reset_task_fields() clears it after ops.disable(), which covers @p
>> leaving the ext class, moving to another sub-scheduler and exiting.
>> ops.enable() runs again whenever @p comes back.
>>
>> scx_bpf_task_set_data() follows the rules of scx_bpf_task_set_dsq_vtime().
>> It accepts any caller and refuses a task that is not enabled on the calling
>> scheduler, except in ops.enable(), where @p is still SCX_TASK_READY. A
>> write can race @p leaving and outlive the clear, and synchronizing such
>> writes is left to the scheduler, as for dsq_vtime.
>>
>> The value means something only to the scheduler that set it. With
>> sub-schedulers, a task a scheduler reaches as a waker or from a tracing
>> program may belong to another one. A scheduler can tag the value with
>> its scx_bpf_sched_id() to recognize its own.
>>
>> Signed-off-by: Changwoo Min <changwoo@igalia.com>
>> ---
>>   include/linux/sched/ext.h                | 12 ++++++
>>   kernel/sched/ext/ext.c                   | 54 ++++++++++++++++++++++--
>>   tools/sched_ext/include/scx/compat.bpf.h | 24 +++++++++++
>>   3 files changed, 86 insertions(+), 4 deletions(-)
>>
>> diff --git a/include/linux/sched/ext.h b/include/linux/sched/ext.h
>> index f3564581c317..2c2ce144601d 100644
>> --- a/include/linux/sched/ext.h
>> +++ b/include/linux/sched/ext.h
>> @@ -277,6 +277,18 @@ struct sched_ext_entity {
>>   	 */
>>   	atomic64_t		slice_oob;
>>   
>> +	/*
>> +	 * Opaque value owned by the task's scheduler, typically an arena
>> +	 * pointer to its per-task context. The kernel never dereferences it.
>> +	 * Set with scx_bpf_task_set_data() while @p is enabled on the
>> +	 * scheduler, from ops.enable() on, and cleared when @p leaves the
>> +	 * scheduler's control, after ops.disable(). Any BPF program can read
>> +	 * it, so a tracing program can reach the context of the current task
>> +	 * with a single load. A write from outside @p's own ops can outlive
>> +	 * the clear, see scx_bpf_task_set_data().
>> +	 */
>> +	u64			bpf_data;
> 
> Should we rename this p->scx.bpf_priv, with scx_bpf_task_set_priv() and
> scx_bpf_task_priv(), to make the scheduler-private ownership clearer?

bpf_priv more clearly expresses the intent. I will rename it bpf_priv,
scx_bpf_task_set_priv() and scx_bpf_task_priv() as you suggested.

> 
>> +
>>   	/*
>>   	 * Sub-sched cap rejected reenq context, valid only while
>>   	 * %SCX_TASK_REENQ_CAP is set. @reenq_reason_caps is the SCX_CAP_* bits
>> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
>> index cdceeffbcc65..bca27ced9d8d 100644
>> --- a/kernel/sched/ext/ext.c
>> +++ b/kernel/sched/ext/ext.c
>> @@ -4749,16 +4749,17 @@ void scx_enable_task(struct scx_sched *sch, struct task_struct *p)
>>    * @rq: @p's rq, locked
>>    * @p: task leaving its sched's control
>>    *
>> - * The vtime, the slice and what rides on it, the reenqueue count and the
>> - * watchdog wait belong to the sched while it controls @p. The control ends when
>> - * @p is taken off the sched or leaves the ext class while staying on the sched.
>> - * Reset them so that @p starts clean wherever it goes.
>> + * The vtime, the slice and what rides on it, the reenqueue count, the BPF data
>> + * and the watchdog wait belong to the sched while it controls @p. The control
>> + * ends when @p is taken off the sched or leaves the ext class while staying on
>> + * the sched. Reset them so that @p starts clean wherever it goes.
>>    */
>>   static void scx_reset_task_fields(struct rq *rq, struct task_struct *p)
>>   {
>>   	lockdep_assert_rq_held(rq);
>>   
>>   	p->scx.dsq_vtime = 0;
>> +	p->scx.bpf_data = 0;
>>   	scx_task_slice_ended(rq, p);
>>   	scx_set_task_slice(p, 0);
>>   	p->scx.reenq_cnt = 0;
>> @@ -10886,6 +10887,50 @@ __bpf_kfunc bool scx_bpf_task_set_lazy_resched(struct task_struct *p, bool lazy,
>>   	return true;
>>   }
>>   
>> +/**
>> + * scx_bpf_task_set_data - Set the BPF data of a task
>> + * @p: task of interest
>> + * @data: opaque value to store in @p->scx.bpf_data
>> + * @aux: implicit BPF argument to access bpf_prog_aux hidden from BPF progs
>> + *
>> + * Store @data in @p->scx.bpf_data, where any BPF program can read it with a
>> + * plain load. The value is valid while @p is enabled on the calling scheduler.
>> + * The kernel clears it when @p leaves the scheduler's control, after
>> + * ops.disable(), and ops.enable() runs again when @p comes back.
>> + *
>> + * From @p's own ops, ops.enable() included, @p can't leave the scheduler
>> + * concurrently. Elsewhere, e.g. from a timer or a tracing program, the write
>> + * can race @p leaving and outlive the clear, as with
>> + * scx_bpf_task_set_dsq_vtime(). Synchronizing such writes is the BPF
>> + * scheduler's responsibility.
>> + *
>> + * Return %true if @data was stored, %false if @p is not on the calling
>> + * scheduler or is neither enabled on it nor being enabled by ops.enable().
>> + */
>> +__bpf_kfunc bool scx_bpf_task_set_data(struct task_struct *p, u64 data,
>> +				       const struct bpf_prog_aux *aux)
>> +{
>> +	struct scx_sched *sch;
>> +	u32 state;
>> +
>> +	guard(rcu)();
>> +	sch = scx_prog_sched(aux);
>> +	if (unlikely(!sch || !scx_task_on_sched(sch, p)))
>> +		return false;
>> +
>> +	/*
>> +	 * ops.enable() runs while @p is still %SCX_TASK_READY but already on the
>> +	 * ext class. A %SCX_TASK_READY @p on another class is not enabled.
>> +	 */
>> +	state = scx_get_task_state(p);
>> +	if (state != SCX_TASK_ENABLED &&
>> +	    (state != SCX_TASK_READY || p->sched_class != &ext_sched_class))
>> +		return false;
>> +
>> +	p->scx.bpf_data = data;
>> +	return true;
>> +}
> 
> An ops.exit_task() callback can use this kfunc to repopulate bpf_data
> after the kernel has cleared it. During sub-scheduler handoff, the task
> is still READY/ext and associated with the outgoing scheduler, so this
> check accepts the write. The incoming scheduler's ops.enable() then
> receives the outgoing scheduler's value instead of zero. I reproduced
> this without any concurrent writer.

You are right. I didn't consider this path. I think we should call
scx_reset_task_fields() *after* ops.exit_task() to prevent leaking
bpf_priv (and dsq_vtime and slice) to the other scx scheduler.

> 
> Can we move the ENABLED transition into __scx_enable_task(), immediately
> before the enable callback and fold away the wrapper? ops.enable()
> can't fail, so this would let the check here become simply:
> 
> 	if (scx_get_task_state(p) != SCX_TASK_ENABLED)
> 		return false;
> 
> I reproduced this inside virtme-ng and verified that this change fixes
> it. Thoughts?

I agree. This is cleaner. I will change it as you suggested.

Thanks!
Changwoo Min

