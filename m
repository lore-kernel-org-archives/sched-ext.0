Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495775;
	b=ePnrNpmPxLyqnZ9EyhKfInrhmmglfdQMQKbLGP1gNSMvIHAJwfd6U3U4ncME5m6fwnnX
	 wz1X8nfVNaklXQ+hbvtA8eacy1mZUraN+ZQoDMVjYeUM6ZPnPCEapGMrF+fNwYcRiLf7L
	 5+3iJA6f8izOuTntrea8aSTL74fMMIbYD9DfMfSEAhcuEZP2ytUq8VBKWM4eHiHjYzdOy
	 1TeYiIl/JSRiQPySZeutEpWHQRoTdUnhuWY6zYUc84Pa4Dh6uEBnccbtRc5NN1MmRZ6QG
	 FV9qXY8YTY/b+oZswzRRs2AfqhHo4ISJ6o5pG8/HHo2kOdsEWRUJ9YGoqsr8V+fxb2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495775;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qAiR/svYRRDEbyk1TaCUBYw9Toiw5WJlJ4xWeleqmZQ=;
	b=s3S0IJ6b4lSTiOwQZS7NcTyRqLYJO3wQDhcqCyL7AC8Z1OTh9oD6FHgQPupRRFIgw+j7
	 N6dpfbULDn8vaW6V7zyI7zWMgMNQ1Ewfhf/JIem0VrJOtKdU4Rg79QKBq99ghKg+26Nc5
	 iTwFcE0MzwixsHEZQb2KfiX6Sl9W7NliJB5FJbfphMduXxqSwA+sDhFJtD+Fwl5m7nWTg
	 o6cEn/VVxQbaY2cAxPA+1iO9c3w/izQKxe8Hnj/jCepp95+N0JmjyVZnTXgZ313D/mPtd
	 D3QujL0raadX7sZefzfajxeEUyE5e87tRXshx8s9JUcAsitTRSK7VBMoyebNkpYjf4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.3
Received: from out28-3.mail.aliyun.com (out28-3.mail.aliyun.com [115.124.28.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8CF606A329
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 08:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8CF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07877432|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.388862-0.000781421-0.610357;FP=9425964596267146334|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=27;RT=27;SR=0;TI=SMTPD_---.kPy-rIe_1797495762;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kPy-rIe_1797495762 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 16:22:43 +0800
Message-ID: <f35ec225-0db4-4380-b873-64d6b47ed46d@open-hieco.net>
Date: Thu, 17 Dec 2026 16:22:42 +0800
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
To: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org,
 lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org,
 tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
 sched-ext@lists.linux.dev
Cc: qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com,
 sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com,
 elif.topuz@arm.com, qiliang.yuan@linux.dev
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-8-vincent.guittot@linaro.org>
Content-Language: en-US
From: Li kunyu <likunyu@open-hieco.net>
In-Reply-To: <20261211141119.1442608-8-vincent.guittot@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Vincent,

On 12/11/2026 10:11 PM, Vincent Guittot wrote:
> @@ -9096,14 +9119,14 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
>  
>  	for_each_cpu_wrap(cpu, cpus, target + 1) {
>  		if (has_idle_core) {
> -			i = select_idle_core(p, cpu, cpus, &idle_cpu);
> +			i = select_idle_core(p, cpu, cpus, &idle_cpu, &slice_cpu);
>  			if ((unsigned int)i < nr_cpumask_bits)
>  				return i;
>  
>  		} else {
>  			if (--nr <= 0)
> -				return -1;
> -			idle_cpu = __select_idle_cpu(cpu, p);
> +				goto abort_idle_cpu;
> +			idle_cpu = __select_idle_cpu(cpu, p, &slice_cpu);
>  			if ((unsigned int)idle_cpu < nr_cpumask_bits)
>  				break;
>  		}
> @@ -9112,6 +9135,10 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
>  	if (has_idle_core)
>  		set_idle_cores(target, false);
>  
> +abort_idle_cpu:

I'd like to share my view. When we cannot select an idle CPU, we could try using
idle CPUs in the nohz mask of the LLC scheduling domain. The code is as follows:

+#ifdef CONFIG_NO_HZ_COMMON
+	if (idle_cpu == -1) {
+		int nohz_idle_cpu = 0;
+		struct sched_domain *sd = highest_flag_domain(target, SD_SHARE_LLC);
+		struct cpumask *nohz_cpumask;
+               if (sd)
+                       nohz_cpumask = sched_domain_span(sd);
+               else
+                       nohz_cpumask = nohz.idle_cpus_mask;
+
+               /* Look for idle CPUs within the LLC sched domain. */
+               for_each_cpu_and(nohz_idle_cpu, nohz.idle_cpus_mask, nohz_cpumask) {
+                       if (!available_idle_cpu(nohz_idle_cpu))
+                               continue;
+
+                       if (!cpumask_test_cpu(nohz_idle_cpu, p->cpus_ptr))
+                               continue;
+
+                       idle_cpu = nohz_idle_cpu;
+			break;
+               }
+	}
+#endif /* CONFIG_NO_HZ_COMMON */

As mentioned above, if the code performs one final idle CPU lookup in
select_idle_cpu when NOHZ is supported, do you think this final attempt is
necessary?

> +	if (idle_cpu == -1 && !choose_sched_slice_rq(cpu_rq(target), p) && slice_cpu != -1)
> +		*best = slice_cpu;
> +
>  	return idle_cpu;
>  }
>  

-- 
thanks,
kunyu

