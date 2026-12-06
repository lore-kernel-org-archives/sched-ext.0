Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535503;
	b=3eOpigjAHoIKYQbbkHY4tupIN3mWmwJbJgkvooOv6MaFujjpVvGVCaujc21h8T7ZUxIU
	 Ni1auIeKCMtrMEYKTddPHlrqVrzOaTu5KkFSelN8OX1sWdXkC4Wb4IU0wWN9qrdMCWP05
	 zyWH5zqYSc5NHQasOZwxFg3gwgnWSRa/T+PKAxw68dWwrgpeBV1Q/U6Qt+Hc+52I3XakL
	 +IUbIZ8szaUZcfbxDg+skmb8mD3RArgrCi0yX1Ss/SMzppaXbCv1+73WtyJ4mspaVYCB7
	 yfF2f+7z33TdQuo4ZJYBjc3Fhob5faT5Fb6Wt+0x2L1defbKQjfHJnsGa+y1mvznt8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535503;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XVuLYlzGS1ZbrbgLgXlVmMEWnV01sdmuQZsSiDvim7U=;
	b=Dlv6oOzcvt9OV2X+nvCZO2RhKg9a/o+V2G4ucoF1jOyqNVS+2fxSJYE2MzX8Qv7Xbqpr
	 SKMWOC2fwsaGiaWSaDbo5DVs/epX9ficI/UWrWG9WaCmxKJvwOeQx7u9k4ckGfiI4sCyK
	 zY6FzjE66Kv5KJsXQIl7cAjjpVNXFqcCfstrzSsAhikAH4aHGHOojnfVeN04y8gtu6sfj
	 egco2qubCFNmVICKhBgYkGPrWJEUCWpexwg6pmdBlSvv7EtIgtIwFkhihVm3JvOFVf8ci
	 +SxTGMJLXj/hCUvUki9QKbVT9nQw3L30tx3zFt+dJngJZFRV7qBF6NBEdw6GAWwWmjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=bDPqFxsU;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53827606A31F
	for <sched-ext@lists.linux.dev>; Sun,  6 Dec 2026 05:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53827606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=bDPqFxsU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=XVuLYlzGS1ZbrbgLgXlVmMEWnV01sdmuQZsSiDvim7U=; t=1796535503; x=2111895503; 
	b=bDPqFxsUmcjrNUYmqcX7Ff2xYzmkfjWVHYKNLLH6wkec4glFCoyw26UZrHsgRmeeSgMDAD2IF3H
	rVfPYsYsABFbm3fxSremAVNZs6Ph/noHDhi2HrJiULG/K4OgXkm1TSYhaKjLUkNKvRy45ohdoiP5X
	nIs7o/jA3nopC8kjUpQhjBBh1aGAuBpKNwsXmxNRAn5At7gg3mG8ARdfU8hT7qjZw42FOxCrbfXhR
	IBcYkcGWk2GUc1c8vhMxlkoBGq5r9LyzcROfpNmolnm4xK/+c8h1XT5igaDdpD7QH87CCL1bo921+
	5supkVcnXz/5JOZYgMtNNgHSrI8+MF5czUTQ==;
Received: from [58.29.145.179] (helo=[192.168.8.237])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xa4x2-00000002dP6-2Lmf;
	Sun, 06 Dec 2026 06:38:20 +0100
Message-ID: <bbe94fcf-df94-433b-a1ab-fcabef627d19@igalia.com>
Date: Sun, 6 Dec 2026 14:38:15 +0900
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
To: Andrea Righi <arighi@nvidia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261203045618.982539-1-changwoo@igalia.com>
 <20261203045618.982539-4-changwoo@igalia.com> <axJhXl4MIX8EGL8W@gpd4>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <axJhXl4MIX8EGL8W@gpd4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Andrea,

Thanks for the review.

On 12/4/26 3:44 PM, Andrea Righi wrote:
> Hi Changwoo,
> 
> On Thu, Dec 03, 2026 at 01:56:13PM +0900, Changwoo Min wrote:
>> A BPF scheduler can't tell which scheduler instance it is or which one
>> owns a task. With sub-schedulers, a task it reaches as a waker, from a
>> tracing program or by iteration may belong to another scheduler, and a
>> value that scheduler stored in the task means nothing to it.
>>
>> Every scx_sched already has an id that starts at 1, increases
>> monotonically and is never reused. Add scx_bpf_sched_id(), the calling
>> scheduler's id, and scx_bpf_task_sched_id(), the id of the scheduler
>> that owns a task, both 0 for none. Any context may call them.
>>
>> Signed-off-by: Changwoo Min <changwoo@igalia.com>
>> ---
>>   kernel/sched/ext/ext.c                   | 35 ++++++++++++++++++++++++
>>   tools/sched_ext/include/scx/compat.bpf.h | 22 +++++++++++++++
>>   2 files changed, 57 insertions(+)
>>
>> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
>> index 7e5f58f1d844..2ebc67916757 100644
>> --- a/kernel/sched/ext/ext.c
>> +++ b/kernel/sched/ext/ext.c
>> @@ -11940,6 +11940,39 @@ __bpf_kfunc s32 scx_bpf_task_cpu(const struct task_struct *p)
>>   	return task_cpu(p);
>>   }
>>   
>> +/**
>> + * scx_bpf_sched_id - Id of the calling scheduler
>> + * @aux: implicit BPF argument to access bpf_prog_aux hidden from BPF progs
>> + *
>> + * Return the calling scheduler's instance id, 0 if there is none. Ids start at
>> + * 1, increase monotonically and are never reused.
>> + */
>> +__bpf_kfunc u64 scx_bpf_sched_id(const struct bpf_prog_aux *aux)
>> +{
>> +	struct scx_sched *sch;
>> +
>> +	guard(rcu)();
>> +	sch = scx_prog_sched(aux);
>> +	return sch ? sch->id : 0;
>> +}
>> +
>> +/**
>> + * scx_bpf_task_sched_id - Id of the scheduler that owns a task
>> + * @p: task of interest
>> + *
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
>> +}
> 
> Instead of introducing this as a kfunc, can we provide a compat.bpf.h
> helper like this?
> 
> struct scx_sched___id {
> 	u64 id;
> } __attribute__((preserve_access_index));
> 
> struct sched_ext_entity___sched {
> 	struct scx_sched___id *sched;
> } __attribute__((preserve_access_index));
> 
> static __always_inline u64 scx_task_sched_id(struct task_struct *p)
> {
> 	struct sched_ext_entity___sched *scx = (void *)&p->scx;
> 	struct scx_sched___id *sch;
> 
> 	if (!bpf_core_field_exists(scx->sched) ||
> 	    !bpf_core_field_exists(struct scx_sched___id, id))
> 		return 0;
> 
> 	sch = READ_ONCE(scx->sched);
> 	return sch ? READ_ONCE(sch->id) : 0;
> }
> 
> Thanks,
> -Andrea
> 
>> +
>>   /**
>>    * scx_bpf_task_cid - cid a task is currently associated with
>>    * @p: task of interest
>> @@ -12262,6 +12295,8 @@ BTF_ID_FLAGS(func, scx_bpf_get_online_cpumask, KF_ACQUIRE)
>>   BTF_ID_FLAGS(func, scx_bpf_put_cpumask, KF_RELEASE)
>>   BTF_ID_FLAGS(func, scx_bpf_task_running, KF_RCU)
>>   BTF_ID_FLAGS(func, scx_bpf_task_cpu, KF_RCU)
>> +BTF_ID_FLAGS(func, scx_bpf_sched_id, KF_IMPLICIT_ARGS)
>> +BTF_ID_FLAGS(func, scx_bpf_task_sched_id, KF_RCU)
>>   BTF_ID_FLAGS(func, scx_bpf_task_cid, KF_RCU)
>>   BTF_ID_FLAGS(func, scx_bpf_locked_rq, KF_IMPLICIT_ARGS | KF_RET_NULL)
>>   BTF_ID_FLAGS(func, scx_bpf_cpu_curr, KF_IMPLICIT_ARGS | KF_RET_NULL | KF_RCU_PROTECTED)
>> diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/include/scx/compat.bpf.h
>> index 3520a749f8ce..41882c6497ac 100644
>> --- a/tools/sched_ext/include/scx/compat.bpf.h
>> +++ b/tools/sched_ext/include/scx/compat.bpf.h
>> @@ -487,6 +487,28 @@ static inline void scx_bpf_task_set_lazy_resched(struct task_struct *p, bool laz
>>   		scx_bpf_task_set_lazy_resched___new(p, lazy);
>>   }
>>   
>> +/*
>> + * v7.x: Add scx_bpf_sched_id() and scx_bpf_task_sched_id(). Ids start at 1,
>> + * increase monotonically and are never reused. 0 means no scheduler, including
>> + * on kernels without the kfuncs.
>> + */
>> +u64 scx_bpf_sched_id___new(void) __ksym __weak;
>> +u64 scx_bpf_task_sched_id___new(struct task_struct *p) __ksym __weak;
>> +
>> +static inline u64 scx_bpf_sched_id(void)
>> +{
>> +	if (bpf_ksym_exists(scx_bpf_sched_id___new))
>> +		return scx_bpf_sched_id___new();
>> +	return 0;
>> +}
>> +
>> +static inline u64 scx_bpf_task_sched_id(struct task_struct *p)
>> +{
>> +	if (bpf_ksym_exists(scx_bpf_task_sched_id___new))
>> +		return scx_bpf_task_sched_id___new(p);
>> +	return 0;
>> +}
Good idea. v3 replaces scx_bpf_task_sched_id() with scx_task_sched_id(),
a CO-RE helper in compat.bpf.h based on yours, with a few additions:

- It returns 0 unless the task is in INIT, READY or ENABLED, as a
   scheduler owns a task only after ops.init_task() (Tejun).
- Without CONFIG_EXT_SUB_SCHED, the kernel doesn't set p->scx.sched and
   the root is the only scheduler, so it returns scx_bpf_sched_id().
- It takes bpf_rcu_read_lock() around the dereference, for sleepable
   programs.

scx_bpf_sched_id() stays a kfunc, since only the kernel knows which
scheduler the calling program belongs to. I added your Suggested-by.

Thanks!
Changwoo
