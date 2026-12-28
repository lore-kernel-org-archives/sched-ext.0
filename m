Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432479;
	b=WuuuOwkGSbyGZ35xaaWPPuUBpyIuihzmWMOoRhSeSrPmMidCT/f0EVNOu8wu9CR8d9sC
	 juQd9AAwWawKY+zyjRLDWJd/bqOgtXFovd/Gic+AyhCJlWj4Q7J/q7F05JufiRDKTceBK
	 d6Ss1jeBuBRxny8qLhICV10TYhwnOPaKQQtzqOdc4wuH3H7xKKJ5V7hQ9oiL2xE5uv2b3
	 n5oinBbcz1uNWRAZQbYMMYwZJX7gTEuGcX1Z7OUfnlXba0IHfMw4+WTa2HqlNAiDp71tp
	 Z3Q9olOR8UKDRD8RBKwLyDeGKa5eK4W9mtwVWgyOtMmFm3jeJ5uIlIicIIl5y8CrqiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kHyTYEcqIIU4PCqeefO7pa6jvz4iRAOPOOibrvtfA3o=;
	b=GpqwXGLVTmPc3KjksPBFJSwLKm4zWxkDfvRUPsaGcKdlPRp8GOKskRzCLj/HZgURhQjF
	 ZBRJbY/+9X0mIkq+eA08TyRGkX7Oqg2ln95FxH+MLVF70wDoBAfYeb9zjxoWpPqvSrFcw
	 J3/E/EGHleWPqmy4nBE/uBRBgSdTzLv8lPDPsg9/OWZ+s/L1mLvfJ/AFLjdIEpT3n6T/D
	 1n5IhEyradOu/AX76ZYqj+17fmAYL5BZCf4yxA50V3UwIe7N7OPBCH0V1W/nWgOAAtIjS
	 5Mja8vjZdiNtYF2jjya9oF44tvm5qhLHK+UrL7e810JCUZEhj0pmFZQmd5Zan7HCTfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JDXyteGR;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB68606A31F
	for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 04:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JDXyteGR
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40Hh74099297;
	Mon, 28 Dec 2026 04:34:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=kHyTYE
	cqIIU4PCqeefO7pa6jvz4iRAOPOOibrvtfA3o=; b=JDXyteGRactfKikoEpitMx
	MOLLrwt4Q32XxwmheOSZCjEBijJNt5U+RWlTgTuZSH3Hgxtwg20beFNHok3T8GWx
	+SnoxVunIeaWtTI+auHyxOctGvGzSPz9PcKKgmdWb7G6x+H+pilEc6GpfecMI2wh
	JQhfH8WlI/dBMc2s4R2palTwaMY7/4uLDj91bmn05QFqoHx9XUh6mCQegQUst1AK
	ehPqibdVSANnqARomrkwAnA4utURgvXffxPiEPGFLLX+NRf55FxM5EIPxLHhkUZT
	EbVb1XbD7Hfktn6f6+2DHjl+ScLBAtMRWJ4R5dCO+Rgv0ysv4sPitSXnU4JashrQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hngwj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:34:17 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nNnl2381323;
	Mon, 28 Dec 2026 04:34:16 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtrwjk885-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:34:16 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS4YElc48562630
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 04:34:14 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 47BA620043;
	Mon, 28 Dec 2026 04:34:14 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D5EB920040;
	Mon, 28 Dec 2026 04:34:08 +0000 (GMT)
Received: from [9.39.24.145] (unknown [9.39.24.145])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 04:34:08 +0000 (GMT)
Message-ID: <217de249-176a-444e-974b-749c10b8a106@linux.ibm.com>
Date: Mon, 28 Dec 2026 10:04:08 +0530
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
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: Re: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for
 fair
To: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com,
        peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com,
        rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
        vschneid@redhat.com, kprateek.nayak@amd.com,
        linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org,
        linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com,
        arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev
Cc: qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com,
        kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com,
        qiliang.yuan@linux.dev
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-16-vincent.guittot@linaro.org>
Content-Language: en-US
In-Reply-To: <20261211141119.1442608-16-vincent.guittot@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAxNiBTYWx0ZWRfX7VmUod49dRbG
 ecN7Dc0vNx0+LGUYNHM5AU1wQ3CfdbeK/MRQS8X+ScPx9gH0rrFuV+bZ/QhEc1arSDxyDtrXQDz
 3J3iNHKxKGuoH9IwiBTe6w0VK2fVAAY=
X-Proofpoint-GUID: twcowjYXYMaPxFC88ScJHhBWTZaId_SS
X-Proofpoint-ORIG-GUID: Bl9OlX6L4VmKpm-_UD0P4K_EC4KQbUzV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAxNiBTYWx0ZWRfX7HyX+3aaefIs
 PkD7mX5sBcbNgB5R+Aclzbz+2bRnswFpJHPrAkiUtKDIt3gt4r74/UKUhI4En8ug716E9/xpuMT
 CNWyByNcaoF6P9EtqTO8yvGEzyaUgAmbcb/8rGQ4syUl/M5HOQ9STbU4Plv21h0XLvEf4PEPB+e
 RQ+WUqmjwyUH1fZvSCWJYOsUjVYQIsnXU2rTs4EzspJ6UFcLlpqs3qPT6bE1u5o30iGshdbAHI9
 Y0/hqdhOfrV9B2bsoLmwQtFFqPkdFCKQURB4YpctVWBbof8mwi0QZVuVA9J129amFAnuPgcwoRM
 +Zpfhgv0SJBxMTfsX+7VdQLJdxDjRW9cBMUpnnca8QrtXyHtjXuH8rgAJIzP1xcW/vuCdhZlBXH
 fe450xud4OILY9rdnciWSDfqBghFWe9uH7kTnYVDwlgASNDWOkXZz6BLdVbX5U+nMTY07Kn58bL
 tNi6hNBdTsy32aKSuNg==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b31e6c9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=KKAkSRfTAAAA:8
 a=1XKxxAKWpH6yIChcGGQA:9 a=QEXdDO2ut3YA:10 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280016

Hi Vincent.

On 12/11/26 7:41 PM, Vincent Guittot wrote:
> When a task is alone on the CPU, it stays on CPU and can't be pushed to
> a better CPU. In this special case, we use the tick to check and push
> the running task on a better CPU.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> ---
>   kernel/sched/fair.c | 77 +++++++++++++++++++++++++++++++++++++++++++--
>   1 file changed, 75 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 312594284855..9599645b8cb5 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10284,6 +10284,77 @@ static inline void fair_queue_push_tasks(struct rq *rq)
>   	queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push_tasks);
>   }
>   
> +static int active_load_balance_cpu_stop(void *data);
> +
> +/*
> + * See if the alone task running on the CPU should migrate on a better than
> + * the local one.
> + */
> +static inline bool tick_push_task(struct task_struct *p, struct rq *rq, struct rq_flags *rf)
> +	__must_hold(__rq_lockp(rq))
> +{
> +	int new_cpu, cpu = cpu_of(rq);
> +
> +	if (!sched_feat(PUSH_FAIR))
> +		return false;

It may be worth splitting this into two features.

If a understand, the series does two things.
1. At wakeup find a CPU where task with short slice better fits instead of staying on
    current/prev CPU. Which is likely beneficial for all systems.

2. At tick push the task to a higher Capacity CPUs. But that is applicable for
    systems with EAS only. For other systems there is no benefit of doing.

Having one feature to accommodate both is tricky.
So 2 could instead use sched_energy_enabled in addition. No?

> +
> +	if (!rf)
> +		return false;
> +
> +	if (WARN_ON(!p))
> +		return false;
> +
> +	if (WARN_ON(!task_current_donor(rq, p)))
> +		return false;
> +
> +	if (p->nr_cpus_allowed <= 1)
> +		return false;
> +
> +	if (is_migration_disabled(p))
> +		return false;
> +

This does checks similar to __check_pushable_fair_task. maybe worth splitting
these common checks into a helper.

> +	/* If there are several tasks, wait for being put back */
> +	if ((rq->nr_running - cfs_h_nr_delayed(rq)) != 1)
> +		return false;
> +
> +	if (!fair_check_pushable_task(rq, p))
> +		return false;
> +
> +	if (!raw_spin_trylock(&p->pi_lock))
> +		return false;
> +
> +	new_cpu = select_task_rq_fair(p, cpu, 0);
> +
> +	raw_spin_unlock(&p->pi_lock);
> +
> +	if (new_cpu == cpu)
> +		return false;
> +
> +	/*
> +	 * ->active_balance synchronizes accesses to
> +	 * ->active_balance_work.  Once set, it's cleared
> +	 * only after active load balance is finished.
> +	 */
> +	if (!rq->active_balance) {
> +		rq->active_balance = 1;
> +		rq->push_cpu = new_cpu;
> +	} else {
> +		return false;
> +	}
> +
> +	preempt_disable();

We come here interrupts disabled since it is tick handler.
So disabling preemption is not necessary.

> +	rq_unpin_lock(rq, rf);
> +	raw_spin_rq_unlock(rq);
> +	stop_one_cpu_nowait(cpu,
> +			    active_load_balance_cpu_stop, rq,
> +			    &rq->active_balance_work);
> +	preempt_enable();
> +	raw_spin_rq_lock(rq);
> +	rq_repin_lock(rq, rf);
> +
> +	return true;
> +}
> +
>   /*
>    * select_task_rq_fair: Select a target runqueue for the task.
>    * There are 2 ways to select the target runqueue:
> @@ -15764,8 +15835,10 @@ static void task_tick_fair(struct rq *rq, struct task_struct *curr, struct rq_fl
>   	task_tick_numa(rq, curr);
>   	task_tick_cache(rq, curr);
>   
> -	update_misfit_status(curr, rq);
> -	check_update_overutilized_status(task_rq(curr));
> +	if (!tick_push_task(curr, rq, rf)) {
> +		update_misfit_status(curr, rq);
> +		check_update_overutilized_status(task_rq(curr));
> +	}
>   }
>   
>   /*

