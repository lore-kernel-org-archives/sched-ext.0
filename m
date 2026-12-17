Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503261;
	b=UQlzinhdcXDV4K+/ArdhChy36JnEW6vbap5ls02jzcRQp17s6jivSIqb1ER/cJI5RZ0+
	 Jcz0MYXS+U8KXu2z05eP/8K2pZ+7rBcajEfkyH5LFmtg/dwQpmXH+PEGrajf24oAq2yGm
	 Z9FSTKwU8gdR6No3UbGtAsgeRcr2zO4pj6VRUh2NIwiI4x8VM1aRnivXZ7SgUPzEVVbuu
	 h4uy7CLOlQkKPnjuvF7lO7Sigdtcc25F3Ac+8N1jK1Yt3LyhxNzuE/yl8ynmXtjicxi7N
	 1V2qTC3T02Om5YeVN0woI0NFXDuMBfkh+v6KOrVBjJHPGJBxiYV+Huqlcz6FMNuzuyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503261;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yC7KnyMTyp/DlexfPcmgAhhAE4zmt4KM2WAeuHDq0pg=;
	b=kdguiUxGRhv19fLC57/3qXIeW10SXbONfPy7G8UTZCOvCK2zk1TfOFAfHNXpWc/vfdU3
	 Rq5I4rT4m4OtSFBds1xMef00jW9IZY7NTf4hroKa3oYpFBgzGKIt3n89Vzn3eRMUZVMuc
	 1jrmKrURl3C+AUHXfdCNujq+R2Yzp3NJgyZSdEj0+LxPGacgtUXq5w4seLBrpxmUoWK0B
	 sGeM8F1FEGXP7emrqoDv0XlmHvPovxa4ch+3VoO9cBJSRDWLR49OdpEfOiUs7oTUxT5YK
	 oE0zTEXp/dx0WEFdUJUTsJRnlWpD8jWnJ7EywduVvOWORA2mkB+jDMJdmEIyhBV/IOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.220
Received: from out28-220.mail.aliyun.com (out28-220.mail.aliyun.com [115.124.28.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D42606A31D
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 10:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07474092|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.465984-0.00100634-0.533009;FP=11803882243016481886|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=27;RT=27;SR=0;TI=SMTPD_---.kQ9FIcn_1797503248;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kQ9FIcn_1797503248 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 18:27:29 +0800
Message-ID: <7bba667d-6323-4488-ab18-966b35a0f2a9@open-hieco.net>
Date: Thu, 17 Dec 2026 18:27:28 +0800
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
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting
 CPU
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org,
 linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com,
 arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev,
 qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com,
 sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com,
 elif.topuz@arm.com, qiliang.yuan@linux.dev
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-8-vincent.guittot@linaro.org>
 <f35ec225-0db4-4380-b873-64d6b47ed46d@open-hieco.net>
 <CAKfTPtCwCzeqzBiH+Z_i2LMV=Nh9UA7i1TM6eNp01gSwXEONNQ@mail.gmail.com>
Content-Language: en-US
From: Li kunyu <likunyu@open-hieco.net>
In-Reply-To: <CAKfTPtCwCzeqzBiH+Z_i2LMV=Nh9UA7i1TM6eNp01gSwXEONNQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/2026 5:56 PM, Vincent Guittot wrote:
> On Thu, 17 Dec 2026 at 09:22, Li kunyu <likunyu@open-hieco.net> wrote:
>>
>> Hi Vincent,
>>
>> On 12/11/2026 10:11 PM, Vincent Guittot wrote:
>>> @@ -9096,14 +9119,14 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
>>>
>>>       for_each_cpu_wrap(cpu, cpus, target + 1) {
>>>               if (has_idle_core) {
>>> -                     i = select_idle_core(p, cpu, cpus, &idle_cpu);
>>> +                     i = select_idle_core(p, cpu, cpus, &idle_cpu, &slice_cpu);
>>>                       if ((unsigned int)i < nr_cpumask_bits)
>>>                               return i;
>>>
>>>               } else {
>>>                       if (--nr <= 0)
>>> -                             return -1;
>>> -                     idle_cpu = __select_idle_cpu(cpu, p);
>>> +                             goto abort_idle_cpu;
>>> +                     idle_cpu = __select_idle_cpu(cpu, p, &slice_cpu);
>>>                       if ((unsigned int)idle_cpu < nr_cpumask_bits)
>>>                               break;
>>>               }
>>> @@ -9112,6 +9135,10 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
>>>       if (has_idle_core)
>>>               set_idle_cores(target, false);
>>>
>>> +abort_idle_cpu:
>>
>> I'd like to share my view. When we cannot select an idle CPU, we could try using
>> idle CPUs in the nohz mask of the LLC scheduling domain. The code is as follows:
> 
> Accessing nohz.idle_cpus_mask is cureently costly (in particular on
> large/numa system) that's why we don't update it at each and every
> exit idle and why we don't use it here. Some proposals have tried to
> split it per Numa node/LLC to reduce the overhead of accessing it. If
> it were cheap, we would use it instead of looping through all CPUs in
> the domain.

Thank you for your reply. Next, I will check whether any patches have been
proposed to split nohz.idle_cpus_mask by LLC scheduling domain. If feasible, I
will implement this part in a follow-up patch.

> Your proposal below add one more for_each loop which we don't want
> 
>>
>> +#ifdef CONFIG_NO_HZ_COMMON
>> +       if (idle_cpu == -1) {
>> +               int nohz_idle_cpu = 0;
>> +               struct sched_domain *sd = highest_flag_domain(target, SD_SHARE_LLC);
>> +               struct cpumask *nohz_cpumask;
>> +               if (sd)
>> +                       nohz_cpumask = sched_domain_span(sd);
>> +               else
>> +                       nohz_cpumask = nohz.idle_cpus_mask;
>> +
>> +               /* Look for idle CPUs within the LLC sched domain. */
>> +               for_each_cpu_and(nohz_idle_cpu, nohz.idle_cpus_mask, nohz_cpumask) {
>> +                       if (!available_idle_cpu(nohz_idle_cpu))
>> +                               continue;
>> +
>> +                       if (!cpumask_test_cpu(nohz_idle_cpu, p->cpus_ptr))
>> +                               continue;
>> +
>> +                       idle_cpu = nohz_idle_cpu;
>> +                       break;
>> +               }
>> +       }
>> +#endif /* CONFIG_NO_HZ_COMMON */
>>
>> As mentioned above, if the code performs one final idle CPU lookup in
>> select_idle_cpu when NOHZ is supported, do you think this final attempt is
>> necessary?
>>
>>> +     if (idle_cpu == -1 && !choose_sched_slice_rq(cpu_rq(target), p) && slice_cpu != -1)
>>> +             *best = slice_cpu;
>>> +
>>>       return idle_cpu;
>>>  }
>>>
>>
>> --
>> thanks,
>> kunyu
>>

-- 
thanks,
kunyu

