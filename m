Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432374;
	b=4dmW3Uqi+DJYhj2xeN1VK+mSUgETZr+YyQVZoi6Qg/NIpJcvjnCNl1CNFPJ6cfjUognG
	 oDuNxmXEHeVLLB1zaN0p3jnPgBb8g15CTPuPADrSN8Dhg2rcJUUGZRwtLcIXTAD8AqhX9
	 /3NtgWVfgg6hLhshDD7YXpSjmTRKlwS5b1cMn8M5PhzNCWo9z/mkF+y+eey3dzWS4F6jq
	 BM/5nPjeBl3lPInFCa/H92PHvTP5iy+04mc+FHFdSkuiUmKM19RXnB+YSlyvc1Mzsv7Af
	 TU6w+JTC5V35VuVYgBDkMQ2r9YHqmFP1bm8KzFXOmk5kOEUKqrrToNUu0V4KVqGMhpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oSn/WnWFunMjTuMGZZ/IP8Q+s9iKdUvQLWv7c2Y4Ph0=;
	b=e6BPaKg3R3TICTFmvZaxInWMddf5Cxboicl9MyWK+g7HEC6FBEiIXAJbpEGxx0DPg+VR
	 DCBSL6xOhDmj8JHnd7RSL3yefbcIKtCTugRepqHNkRC/ApO/f8cDmg/AWggsLBs0ilode
	 ySut5p7ttIyFTznmDD6uKm9aAeGfsnS+tOjnlLMI60ryrzhM8s1PdEwFhI1WPWOv88snj
	 9COL2tUQRmmuL3QQivx8P43s8+Qlf8buE63ocsFVtvmmmmGqKRbQ1uFL65NdfglVOBvsa
	 vqFxtExoLx6Ltl8QH0yFzJkCqwL2it/GK0+Yh5ozOl1Jk3EwAgrzpn61Cay+46JvDXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dlhKkhyr;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2CA606A31F
	for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 04:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C2CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dlhKkhyr
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40HWa4099280;
	Mon, 28 Dec 2026 04:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=oSn/Wn
	WFunMjTuMGZZ/IP8Q+s9iKdUvQLWv7c2Y4Ph0=; b=dlhKkhyr8FZH/JT1gLLA7r
	6OV3oF4PKZxiF/4cxLGh9eCcyDYembU5zSTALHupe9/E9NoArgSXQu+K/bfU0MYX
	Kwgsu2LAjKj63F80trvLcAfRvu8DadxgkxqJ5/6wHz22OicRRLq/jdSLNBEVnOZ7
	AVBgeEh1PNf8fUMfyHjwfMIhrja09IpeWc7OhPTWauyn3CB8Gb1EXH32mF+tuSdm
	n78lhHiw6h2D+NrzszHPeMfXOtTEN5Vp4oaW3bH11pQN8TG/24G2Dby6ClIC5zSJ
	ovouRwSCjfg+jYurfjKT8Z4rCXMAVGVYXwwEBlJ8kd4g4AOvDaebVv+LBFNohNdw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hngs9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:32:24 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nKvp2381260;
	Mon, 28 Dec 2026 04:32:24 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtrwjk83u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:32:24 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS4WM5q48562612
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 04:32:22 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0432F20043;
	Mon, 28 Dec 2026 04:32:22 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DD00F20040;
	Mon, 28 Dec 2026 04:32:04 +0000 (GMT)
Received: from [9.39.24.145] (unknown [9.39.24.145])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 04:32:04 +0000 (GMT)
Message-ID: <2055b2e0-f6d6-4782-bfff-edba55f82697@linux.ibm.com>
Date: Mon, 28 Dec 2026 10:02:03 +0530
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
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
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
 <20261211141119.1442608-12-vincent.guittot@linaro.org>
Content-Language: en-US
In-Reply-To: <20261211141119.1442608-12-vincent.guittot@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAxNiBTYWx0ZWRfX0t/+tVSy2nRc
 cjmyGR7FaGdn1N15DPaz76vrsXPsXQbOX9XkdhIDN8k/QirSxDk1km5gJH3Xexmc/WQeCEbccYi
 MDKix40/5fVxsQ5LfvZYZUty6Tm/kWQ=
X-Proofpoint-GUID: jAj9h6BCer3WhZ5fup6poDz5sKsqUn4z
X-Proofpoint-ORIG-GUID: vvMAIuqId7wm4V1Xu4YXyJ6vAA4_eMnV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAxNiBTYWx0ZWRfX6I4rCnuc7tha
 NhXDZOghETHiXkuUqhwHbL/ExiNJr3EfOlMmz6BLz7kB7E27xu6bsVwT1aOLauBSJ7oejkTABh0
 0kyEmt2z1klIeestPr544kVQRS/VQb/RMEwDxpER42ycfZWYYIoiL+W+ZkQdC4DVuDZcBNu5fUI
 cRhvIlQof8xgyZBPOVB5wyOXpzSrH41+xSrQN58OUnaZwiJTyJtvIVRKUwOllURkBfeEiGhLzew
 6G45SN50Wr1SHzQt1FPvKRB6iXG4fDc3eUdm/SgPvhA8A/ylZK93XQ+NCRctgQKHuNhjLu1WB1k
 BLHF/Ixedxw+YaQWXf+AzcqTWa/KeHmBVbzZRk47t+cmShHYcJGp4iGB5oYFcXx0E45Eit8bNQh
 3mVgP2yyypyK0Zl938BrWGvytjyfafxaCGA4TSMqFmzmoo/reEqW7iAwlZ/H+uxGrW6FPBLcEcP
 kTVp3Wx/+ykQTO//YTg==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b31e659 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=KKAkSRfTAAAA:8
 a=FD7bK43MFxhxihsli1IA:9 a=QEXdDO2ut3YA:10 a=cvBusfyB2V15izCimMoJ:22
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
> Add a push task mechanism that enables fair scheduler to push runnable
> tasks on a better CPU instead of waiting for a CPU to periodically check
> the system load balance and pull some tasks. Because the Push mechanism
> applies to the task instead of the CPU, it allows us to account for task
> specificities.
> 
> Also EAS relies on wakeup events to efficiently place tasks on the system,
> but there are cases where a task no longer has wakeup events or at too
> low a pace. In such situations, we can take advantage of the task being
> put back in the enqueued list to check if it should be pushed to another
> CPU.
> 
> EAS will be one user but other features like short slice task migration or
> filling idle CPUs can also take advantage of it.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> ---
>   kernel/sched/core.c     |   4 +-
>   kernel/sched/fair.c     | 129 ++++++++++++++++++++++++++++++++++++++++
>   kernel/sched/features.h |   5 ++
>   kernel/sched/sched.h    |   3 +
>   4 files changed, 139 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 4277091f62e0..17f53d4a377d 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -2617,8 +2617,8 @@ static inline bool is_cpu_allowed(struct task_struct *p, int cpu)
>    *
>    * Returns (locked) new rq. Old rq's lock is released.
>    */
> -static struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
> -				   struct task_struct *p, int new_cpu)
> +struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
> +			    struct task_struct *p, int new_cpu)
>   	__must_hold(__rq_lockp(rq))
>   {
>   	lockdep_assert_rq_held(rq);
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 00cc24580325..3705712312dc 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10137,6 +10137,130 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>   	return target;
>   }
>   
> +static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct *p)
> +{
> +	if (!task_is_runnable(p))
> +		return false;
> +
> +	if (p->nr_cpus_allowed <= 1)

curious, p->nr_cpus_allowed == 0 is possible?

> +		return false;
> +
> +	if (is_migration_disabled(p))
> +		return false;
> +
> +	if (task_is_blocked(p))
> +		return false;
> +
> +	if (task_is_throttled(p))
> +		return false;
> +
> +	if (task_current_donor(rq, p))
> +		return false;
> +
> +	if (task_current(rq, p))
> +		return false;
> +
> +	return true;
> +}
> +
> +static bool fair_check_pushable_task(struct rq *rq, struct task_struct *p)
> +{
> +	return false;
> +}
> +
> +static inline int has_pushable_tasks(struct rq *rq)
> +{
> +	struct cfs_rq *cfs_rq = &rq->cfs;
> +
> +	return (cfs_rq->h_nr_runnable > 1);
> +}
> +
> +static int
> +select_task_rq_fair(struct task_struct *p, int prev_cpu, int wake_flags);
> +
> +/*
> + * See if the non running fair tasks on this rq can be sent on other CPUs
> + * that fits better with their profile.
> + */
> +static void fair_push_task(struct rq *rq, struct task_struct *next_task)
> +	__must_hold(__rq_lockp(rq))
> +{
> +	int prev_cpu, new_cpu;
> +	struct rq_flags rf;
> +	struct rq *cur_rq;
> +
> +	/* We might release rq lock */
> +	get_task_struct(next_task);
> +
> +	prev_cpu = rq->cpu;
> +
> +	/*
> +	 * We need to release rq lock and take both task and rq w/o
> +	 * triggering a deadlock.
> +	 */
> +	raw_spin_rq_unlock(rq);
> +
> +	cur_rq = task_rq_lock(next_task, &rf);
> +
> +	/* Task already migrated */
> +	if (cur_rq->cpu != prev_cpu)
> +		goto skip_push;
> +
> +	new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
> +
> +	/* Task doesn't need to migrate */
> +	if (new_cpu == prev_cpu)
> +		goto skip_push;
> +
> +	update_rq_clock(cur_rq);
> +	cur_rq = move_queued_task(cur_rq, &rf, next_task, new_cpu);
> +
> +skip_push:
> +	task_rq_unlock(cur_rq, next_task, &rf);
> +
> +	/* Restore rq state */
> +	raw_spin_rq_lock(rq);
> +	put_task_struct(next_task);
> +}
> +
> +#define SCHED_NR_PUSH_BREAK 8

nit:

This is empirically chosen? maybe worth a debugfs in future?

> +
> +static void fair_push_tasks(struct rq *rq)
> +{
> +	struct list_head *tasks = &rq->cfs_tasks;
> +	struct sched_entity *se;
> +	struct task_struct *p;
> +	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);
> +
> +	while (!list_empty(tasks)) {
> +		if (--max_loop <= 0)
> +			return;
> +
> +		p = list_first_entry(tasks, struct task_struct, se.group_node);
> +
> +		se = &p->se;
> +		list_move_tail(&se->group_node, tasks);
> +
> +		if (!__check_pushable_fair_task(rq, p))
> +			continue;
> +
> +		if (!fair_check_pushable_task(rq, p))
> +			continue;

These APIs could be very confusing and neither carry a comment on
what each should do. can it be merged or renamed as per its functionality.

like below,

check_pushable_fair_task_common
check_pushable_fair_task_wakeup
check_pushable_fair_task_tick


> +
> +		fair_push_task(rq, p);
> +	}
> +}
> +
> +static DEFINE_PER_CPU(struct balance_callback, fair_push_head);
> +
> +static inline void fair_queue_push_tasks(struct rq *rq)
> +{
> +	if (!sched_feat(PUSH_FAIR) || !has_pushable_tasks(rq))
> +		return;
> +
> +	queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push_tasks);
> +}
> +
>   /*
>    * select_task_rq_fair: Select a target runqueue for the task.
>    * There are 2 ways to select the target runqueue:
> @@ -10618,6 +10742,9 @@ static void put_prev_task_fair(struct rq *rq, struct task_struct *prev, struct t
>   	cfs_rq->curr = NULL;
>   	if (se->on_rq)
>   		__enqueue_entity(cfs_rq, se);
> +
> +	if (next && next->sched_class != &fair_sched_class)
> +		fair_queue_push_tasks(rq);
>   }
>   
>   /*
> @@ -15829,6 +15956,8 @@ static void set_next_task_fair(struct rq *rq, struct task_struct *p, enum snt_e
>   	sched_fair_update_stop_tick(rq, p);
>   
>   repick:
> +	fair_queue_push_tasks(rq);
> +
>   	/*
>   	 * A same-task repick skips put_prev_task_fair(), but
>   	 * pick_task_fair() refreshed the entity hrtick_start_fair() reads
> diff --git a/kernel/sched/features.h b/kernel/sched/features.h
> index 8f0dee8fc475..70d64a1d4da2 100644
> --- a/kernel/sched/features.h
> +++ b/kernel/sched/features.h
> @@ -23,6 +23,11 @@ SCHED_FEAT(RUN_TO_PARITY, true)
>    * current.
>    */
>   SCHED_FEAT(PREEMPT_SHORT, true)
> +/*
> + * Allow fair scheduler to push tasks instead of waiting for the periodic pull
> + * algorithm.
> + */
> +SCHED_FEAT(PUSH_FAIR, true)
>   
>   /*
>    * Prefer to schedule the task we woke last (assuming it failed
> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index 9258443864de..a4b03fb2a57c 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -4331,6 +4331,9 @@ void move_queued_task_locked(struct rq *src_rq, struct rq *dst_rq, struct task_s
>   	wakeup_preempt(dst_rq, task, 0);
>   }
>   
> +struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
> +			    struct task_struct *p, int new_cpu);
> +
>   static inline
>   bool task_is_pushable(struct rq *rq, struct task_struct *p, int cpu)
>   {

