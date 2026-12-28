Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432412;
	b=CCCFeLkXrYX0qfWY+/lpuT+w+nNgZdGhyltNWa2gH61RfjSB56Ib9NuZ5DeEs0K0vHeb
	 MYPA5JFqK0/5Va9DZZPnzVSjC1uxsETSoIxSX4fau2cxbUoSaAMNdhnuBqcMO2dEcAmxW
	 KwdnfU92L0uhOdKAaNWg/o+VCyLxqjcSuLRc3Ifz2+viqJJoXFiBeLGsI+CyVukuvG8Pv
	 rcgiVeqV3i7RSzQWY27T6KPWW+rV1iqYJgvFjQqNGuEsYgeu/d1pwbXvAziZAhNTWCJnW
	 Mto6Fq57wdfsTVe+9x29DqHqbsTdKJVFdEMqhnMk3MCjW5AsSn3/xAlTTJVDhM7SrAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SRYl8x54wNpl4yA41FzU9XH8f46fjibXS1G8x+Ian6Q=;
	b=3kv8WFpvz8a/y5A4ityZeF6XwXgrZYAOAmIea1BBc3HkXRE6edD65tJs13oWTx10c3l5
	 yFPYaCkQ/K+K7K6h/RDwxuH1vWWXSQ63sfd3LNLpzGp5qUFtRVonpjvJ7DavMP/5Kf6Ix
	 buO0W+KoSYiKSCKRrVx2Bmq4uTnAFAOjRASVpmfGCPWFVrpaaTpQRWkZr1eAyG2kA9ocG
	 Mnb7uVNt+qOJ+mM7scdhhNN0VguAytn3XyRSPITPNkSpYgLI47Pxd4/xH6396GYey/qyD
	 9k99UwtXZ43jledXr73muzZT98IbkDGM3Tf+9peaXQw9/EXw8kxMeRfRGC7xDxSM9eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rEmx6f4t;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1624606A31F
	for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 04:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1624606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rEmx6f4t
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40Kbf4078422;
	Mon, 28 Dec 2026 04:33:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=SRYl8x
	54wNpl4yA41FzU9XH8f46fjibXS1G8x+Ian6Q=; b=rEmx6f4tDns5tjphFvUpYp
	9/EtjQCTDOItYPYbX2Drq/HIX5yQVHKozJX5UYBBSoAORRS1yD7egBQmee4STXzF
	YDbFOGYdnOhDVJYeTZmWIKiniagEhVEPkbXzTL4ANXQc/lMj5Nqp3C2n7EsOA5lU
	KJW5eeFC26aQAvXLsaU/qjIJ5CqNUrbq7kvrsm2xth4aVfuI4KP/DGSsM0IV9IW6
	IbFv+v4qJv0bzHuubPqjEeTc2fotl2wt1hrUHyFgf1aDtMcl0WNLQPdg54sXQ6CR
	4QKK6RAZ4c++eP4rAzrEPOZMrjyzcCCCFd8D40e2nxYpycb1tPooSir6TvIsiHYg
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt57un83y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:33:14 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nOne736703;
	Mon, 28 Dec 2026 04:33:13 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jtqwpud88-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:33:13 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS4XBrB51380630
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 04:33:11 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3663E20043;
	Mon, 28 Dec 2026 04:33:11 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DF31220040;
	Mon, 28 Dec 2026 04:32:53 +0000 (GMT)
Received: from [9.39.24.145] (unknown [9.39.24.145])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 04:32:53 +0000 (GMT)
Message-ID: <a542fe61-37c0-4662-8171-b25ce343dc5b@linux.ibm.com>
Date: Mon, 28 Dec 2026 10:02:52 +0530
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
Subject: Re: [PATCH 12/20 v4] sched/fair: Optimize push task mechanism for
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
 <20261211141119.1442608-13-vincent.guittot@linaro.org>
Content-Language: en-US
In-Reply-To: <20261211141119.1442608-13-vincent.guittot@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: OlQMDcOWiD7FOhah4RReBKfMM0tudX2m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAxNiBTYWx0ZWRfXya0vd2yji63s
 fe9U8+EBDRLkcuwkeDmBODQbrF4yHe5IURAIynFthrhjwqOb+pzEriuUyS50uUK6EjhMZtArbP7
 n7ofH2NggsTDjyrr13UF5MyHJm70KtY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAxNiBTYWx0ZWRfXzuVWPmI9137A
 QMBWNFSl1oFHA5dfMqZNERiE+jHmPETUzigBkUEJ/R1kxuHtapXCqdHpwmlJmLuTCnPjcl/UHs6
 l6q8Aim0dZ+rQeOpE2YEJC3whfsrAPYDnFlrrTOIrLGW5TUrbgLEQ4XTn8XzIcFJ09m1QuZi2mQ
 ee2dB07eHP6sXoqkepaztE3LJIhcRS2mjYR0G2VR4fx/dljjSmQA7iSRtsxSxcaKoJLfSQrUgTo
 SptFiBW8Sdp2BDK7/3T/ew4P+h1dajhvBOB5V4X0kKFu879B342Uj0g9YiJRbc7CJZh29bxKVM7
 jX6tp+WrtAPV/NmrCmMFFN+F2FuwIbNthsdgktl1EfxRxz4HuEiz0B2jhV21D0dwjxEeZ2zbf3N
 ZJuESOKz5OoytvMnFFApgI2QOPeinBKjGa5fOS8TMuo1NUM7uwTEwTlqd60RHMl9P53AvRqReTj
 DxKVknzl3VmQtt61+kg==
X-Authority-Analysis: v=2.4 cv=bvTZl0ai c=1 sm=1 tr=0 ts=6b31e68a cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=KKAkSRfTAAAA:8
 a=7f_iz3Ird90G6BAS6K8A:9 a=QEXdDO2ut3YA:10 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: CfcNdkJSQAvxk6H6EYW48LX21yrr6RFO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 impostorscore=0
 spamscore=0 clxscore=1011 malwarescore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280016

Hi Vincent.

On 12/11/26 7:41 PM, Vincent Guittot wrote:
> Instead of always unlocking local rq in order to lock both task and rq
> in a safe order, just try to lock the task. If the task is already locked
> by something else its state is probably changing and the conditions used
> to add it in the pushable list are probably not true anymore so skipping
> the push sequence seems like a good choice.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> ---
>   kernel/sched/core.c  |  4 ++--
>   kernel/sched/fair.c  | 43 +++++++++++++++++++++++--------------------
>   kernel/sched/sched.h |  3 ---
>   3 files changed, 25 insertions(+), 25 deletions(-)
> 
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 17f53d4a377d..4277091f62e0 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -2617,8 +2617,8 @@ static inline bool is_cpu_allowed(struct task_struct *p, int cpu)
>    *
>    * Returns (locked) new rq. Old rq's lock is released.
>    */
> -struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
> -			    struct task_struct *p, int new_cpu)
> +static struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
> +				   struct task_struct *p, int new_cpu)
>   	__must_hold(__rq_lockp(rq))
>   {
>   	lockdep_assert_rq_held(rq);
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 3705712312dc..cd29f0dc9be1 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10187,40 +10187,43 @@ static void fair_push_task(struct rq *rq, struct task_struct *next_task)
>   {
>   	int prev_cpu, new_cpu;
>   	struct rq_flags rf;
> -	struct rq *cur_rq;
> -
> -	/* We might release rq lock */
> -	get_task_struct(next_task);
> +	struct rq *new_rq;
>   
>   	prev_cpu = rq->cpu;
>   
>   	/*
> -	 * We need to release rq lock and take both task and rq w/o
> -	 * triggering a deadlock.
> +	 * The safe lock ordering for task and rq is task 1st then rq but we
> +	 * already get the rq so just try to get task too. If task is already
> +	 * locked, it is waiting for the rq's lock and it is about to change
> +	 * task state so skipping the push sequence in order to speed up the
> +	 * release of the lock is the best choice.
>   	 */
> -	raw_spin_rq_unlock(rq);
> -
> -	cur_rq = task_rq_lock(next_task, &rf);
> -
> -	/* Task already migrated */
> -	if (cur_rq->cpu != prev_cpu)
> -		goto skip_push;
> +	if (!raw_spin_trylock(&next_task->pi_lock))
> +		return;
>   
>   	new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
>   
>   	/* Task doesn't need to migrate */
>   	if (new_cpu == prev_cpu)
> -		goto skip_push;
> +		goto no_push;
> +
> +	new_rq = cpu_rq(new_cpu);
>   
> -	update_rq_clock(cur_rq);
> -	cur_rq = move_queued_task(cur_rq, &rf, next_task, new_cpu);


This does things almost similar to move_queued_task. Any reason
why we can't use that?


> +	deactivate_task(rq, next_task, 0);
> +	set_task_cpu(next_task, new_cpu);
> +	raw_spin_rq_unlock(rq);
>   
> -skip_push:
> -	task_rq_unlock(cur_rq, next_task, &rf);
> +	rq_lock(new_rq, &rf);
> +	WARN_ON_ONCE(task_cpu(next_task) != new_cpu);
> +	activate_task(new_rq, next_task, 0);
> +	wakeup_preempt(new_rq, next_task, 0);
> +	rq_unlock(new_rq, &rf);
>   
> -	/* Restore rq state */
> +	/* Restore rq lock state */
>   	raw_spin_rq_lock(rq);
> -	put_task_struct(next_task);
> +
> +no_push:
> +	raw_spin_unlock(&next_task->pi_lock);
>   }
>   
>   #define SCHED_NR_PUSH_BREAK 8
> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index a4b03fb2a57c..9258443864de 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -4331,9 +4331,6 @@ void move_queued_task_locked(struct rq *src_rq, struct rq *dst_rq, struct task_s
>   	wakeup_preempt(dst_rq, task, 0);
>   }
>   
> -struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
> -			    struct task_struct *p, int new_cpu);
> -
>   static inline
>   bool task_is_pushable(struct rq *rq, struct task_struct *p, int cpu)
>   {

