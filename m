Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797513866;
	b=q7bttVlJuNTwn9T/KB1HmwRMfcUXnZBIFyBn/P/vETsQ6PwRQb8APt6RwaaVbi//76B5
	 yj9O9KSHW8/KiSlYU9KM/cyb0hNbwWUlrU9XlCAT1qq+cEf43kV+tSQS/Hp1QMgMuxPSC
	 RWZbutcdgBNCBYZ/X3cntfzRj1E+UFBI1Bc1uPXtRx+hOkq2+9xQimi642lbwxifo/EaZ
	 KbAuCzyGN6cAnOiTLFcg8L3Ex6yWM/k0RLYQZHeQ8OmD8BoFRGh9NullP8eQA/i7ioFLC
	 MSyW/rJ7khH6kh6eZjO2Z/1MkvOO8/JAC+4CVEk9M8pBFCsa1jrryElTXgpOvT+brZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=w9ihZ6dBFuFclR9ILQ7Jpf6ynlIGqfD55+vrDlepv7o=;
	b=3LjaW9Al9KFNhVrD7wYTXWmNUEulqJTnEcUH1QanpyVfudrqt1R3qVbryoCxh1rcWz/Q
	 3SkbAN13BpQaXcVhHBhSch5VcutThQSho2/kBvc3mbg2KFLyCRmJCFPeYh8mOz1fFZR+r
	 blaHuOjZVMDk7S1YWAYecuaD0puGcPgC43KD0XvLFXE63TVYIYkXHRfexSOW1/aJFcVdi
	 xw4y1Gai2+6hK8dgXVF7+nYhjlsW0pXyykYCC8PtTg9hcTlgXbKaMJVbWrpSSk6BC5w2O
	 cLyV1GiT1i//LJLdKmnOIwaiqSDU2AjC5l3uuxaYpA9uWv9nq5EkjNbwmbQ7xvaDlyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YfWdU9pU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD8A606A329
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 13:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD8A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YfWdU9pU
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so747863a12.0
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 05:24:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513864; cv=none;
        d=google.com; s=arc-20260327;
        b=PMc7OSufR1Ors+Ibam0bZHf3hVSIoj1rEmH0XNKiWuQOH4mkV2Ab7ikE/eY4YOAruP
         RGopkTMC5zEbLqS6MXyPaDyejCKuAj5e0wKe04OcPB+XaW0TG+XNfTYuORjSazZjA4mk
         vW/Lca3FHnU0rvC917rmr1Pw41QgblAIRpw3APBHorNvOP/tZfSEpOsgRKSLJJ2LBcoj
         IsT/nsc/i92rSy0JdhF7IWf7uTqiPEjuTi9Fgl5BbJx4XlKOXIzdZRVUG/fPjRte0iWi
         aD0Qn4X9wIpHdoSJNOW/ILMI9UjLpCXWiDf/Oj1yF9Q1CJAT/Yh+ZweteBtqrgtDjwko
         0LFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w9ihZ6dBFuFclR9ILQ7Jpf6ynlIGqfD55+vrDlepv7o=;
        fh=zU5YsQfep94BnYJI5lLNCxON8Q3PRLJb0VjcRT7lwqI=;
        b=QvjTCLgX2JJ37EdaazYJ5N2C1h1R3NfA8dlq0OD15RmsHm9o9Yclq/18jo6GN0jhEj
         A8gVqHxEavhURJ14zuBzJhN/+CJtHEVnk4aox+d50WpcsmJhbDwGFwT5BGyHqX295a2G
         1IVZVGvzX2e61Ng1v84F8aF3vG9JDCaW5BwlVFewHNdIyweJRPlC1GuUYhHU9Gj/4WkJ
         iqqrwy1wlYbyjUqF/mtXOYcCFw5vJN3uZeNlNfwIkkgg5/NkcnCSVD6hQ9SoZMt9bDUa
         TY1Kx7X0n4r4kU0GkFA+ilbbUcJWFbnYJAlhLmKq7JSdpaTc7IzdzhSirLsg8FCKo682
         UcTw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797513864; x=1798118664; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9ihZ6dBFuFclR9ILQ7Jpf6ynlIGqfD55+vrDlepv7o=;
        b=YfWdU9pUxlAqYMjOcMIx/Uc5vsT4tmjwyoFgpYJ7Hp5VKizyg8oa+7Isuojqp8VERV
         +RiH1aU/dcJl+0DqolQkyCdRdyPB9dcSEFjVhJvsSMlvnlzITFB9gPG6zvDZxxg8UBoy
         /RDfUmxwLDUPvVA1uPaAMJRwoH1OyAAfZCK6lLl+SAnEL9CIOlrkZpjefdIn+LCOeBFB
         ISchoouvl//5yvvOxtMThoVJGRycHCYlUe+QbDxfsO0aMCValvS5HZaDWEG0CppmBu6q
         gctnDgvUG0T6tyYBqTrIQMShK8wIdM9QMiLvHMe5IyPV2BXiGxzv9yhLlzIa3hd3ljna
         8kdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513864; x=1798118664;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w9ihZ6dBFuFclR9ILQ7Jpf6ynlIGqfD55+vrDlepv7o=;
        b=ix6uOL4KEk/nGv+LLpmrsTldof0a92i5deTdurNegw3TiiOMdaX0dZWpcb7OHFL24N
         ApskBpDoTl8FmRvS2rrC3gIPVB2pMx6WH7Q2yPEIeuuGJqzl0f5E5L68dTZ6+V/WK500
         eDnQ1pM9kqvuQhUIAh2EiPxI7an4DjWE8uANnSOLRbwQeco+dY9GK12WVGe0qfqZJgAN
         FY11oba2jI++uD6neWBDF5t0F5Fa6poeQ5WZUMRhjFkgY2/ww+Lbs0XG3HzlMl1M2o/E
         lzOPtCHIEFUyzRMXWrnR2wbUJbvxsAfpuJohzmoAdleTleIuNwPEdm66wGmHyhmHmNem
         5Fsw==
X-Forwarded-Encrypted: i=1; AL+hErFu7NU1T+btfiIkq+o8mLcdFYRMrdIXbxfqjr9B0OA8HV9JihtT0T93hq+Ar9m87qxgt2cp3t3HGZw=@lists.linux.dev
X-Gm-Message-State: AB4q+uG2ee/To0XCfgpkFBCyZ54/ws9AG0GeCSHMqUxtesFSeMZ816xU
	fXtQkjTzsUywPV7nwWo7BIQwhZJ6jQVvLPI4Uab6EY5rBBdeuejGDRADCJSZ6NVqhgFC4nhZLcZ
	w60EawSA5o8cO6u3N6Gw/IwOYgYkxuq6AbXJqBhbGig==
X-Gm-Gg: AZFdTZcHfi5gfo7eNoDdf3GkN08cDmQiHz805I9cgCen9Szqzogu4hYN2Yr6lGPYYbY
	PlqRvAVfbz8lFKzGvebjznIV1loEN8Jwd7StqirFjnck9siMUcRqedQ9TczcvvRXpAy2LCs/VvN
	clRLNwj9M771freQKBi82jJgJaXcO0UuXlEwhvBT0o5tfWrs+zm3m4tNQYRd3A5+8cs0XC+4cvU
	rWBHr6wLt/8Th3yaeGRsPMmNu1Rh56ZpWIPR9UNXx9kq8qtBiE8JPVpex5Zw3718s63N18fD5bJ
	CsKouVK1oCDMBrQZ/wgfKUTFOLiSceVVG1LHrYrtUw+qCHTfU1Qen0EtGSI/h3hy6i8i84PyEna
	YheX8PWgho8sNmMgUgNevoJx70nvybQilo31UZBONQY27HT99QsMWJnILEiDq1qJi+brqJ/Fpij
	g/sUiCoA3+3XzFCg==
X-Received: by 2002:a05:6402:13c7:b0:6c7:6604:5673 with SMTP id
 4fb4d7f45d1cf-6cb34d8fd1amr1157206a12.7.1797513863573; Thu, 17 Dec 2026
 05:24:23 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-8-vincent.guittot@linaro.org> <f35ec225-0db4-4380-b873-64d6b47ed46d@open-hieco.net>
 <CAKfTPtCwCzeqzBiH+Z_i2LMV=Nh9UA7i1TM6eNp01gSwXEONNQ@mail.gmail.com> <7bba667d-6323-4488-ab18-966b35a0f2a9@open-hieco.net>
In-Reply-To: <7bba667d-6323-4488-ab18-966b35a0f2a9@open-hieco.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Thu, 17 Dec 2026 14:24:11 +0100
X-Gm-Features: Aa3M54pYkpDHTlhqnd36pCTAASLa82EwsvmvIKagkuBecaby22qreTVVJFaKvl4
Message-ID: <CAKfTPtCg05XiyHrmRWq5RYJcmrO9Q3hYjBTYfYvmm7rJUH46BQ@mail.gmail.com>
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
To: Li kunyu <likunyu@open-hieco.net>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 11:27, Li kunyu <likunyu@open-hieco.net> wrote:
>
>
>
> On 12/17/2026 5:56 PM, Vincent Guittot wrote:
> > On Thu, 17 Dec 2026 at 09:22, Li kunyu <likunyu@open-hieco.net> wrote:
> >>
> >> Hi Vincent,
> >>
> >> On 12/11/2026 10:11 PM, Vincent Guittot wrote:
> >>> @@ -9096,14 +9119,14 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
> >>>
> >>>       for_each_cpu_wrap(cpu, cpus, target + 1) {
> >>>               if (has_idle_core) {
> >>> -                     i = select_idle_core(p, cpu, cpus, &idle_cpu);
> >>> +                     i = select_idle_core(p, cpu, cpus, &idle_cpu, &slice_cpu);
> >>>                       if ((unsigned int)i < nr_cpumask_bits)
> >>>                               return i;
> >>>
> >>>               } else {
> >>>                       if (--nr <= 0)
> >>> -                             return -1;
> >>> -                     idle_cpu = __select_idle_cpu(cpu, p);
> >>> +                             goto abort_idle_cpu;
> >>> +                     idle_cpu = __select_idle_cpu(cpu, p, &slice_cpu);
> >>>                       if ((unsigned int)idle_cpu < nr_cpumask_bits)
> >>>                               break;
> >>>               }
> >>> @@ -9112,6 +9135,10 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
> >>>       if (has_idle_core)
> >>>               set_idle_cores(target, false);
> >>>
> >>> +abort_idle_cpu:
> >>
> >> I'd like to share my view. When we cannot select an idle CPU, we could try using
> >> idle CPUs in the nohz mask of the LLC scheduling domain. The code is as follows:
> >
> > Accessing nohz.idle_cpus_mask is cureently costly (in particular on
> > large/numa system) that's why we don't update it at each and every
> > exit idle and why we don't use it here. Some proposals have tried to
> > split it per Numa node/LLC to reduce the overhead of accessing it. If
> > it were cheap, we would use it instead of looping through all CPUs in
> > the domain.
>
> Thank you for your reply. Next, I will check whether any patches have been
> proposed to split nohz.idle_cpus_mask by LLC scheduling domain. If feasible, I
> will implement this part in a follow-up patch.

This would be a starting point:
https://lore.kernel.org/all/20261001192849.74788-1-kprateek.nayak@amd.com/

>
> > Your proposal below add one more for_each loop which we don't want
> >
> >>
> >> +#ifdef CONFIG_NO_HZ_COMMON
> >> +       if (idle_cpu == -1) {
> >> +               int nohz_idle_cpu = 0;
> >> +               struct sched_domain *sd = highest_flag_domain(target, SD_SHARE_LLC);
> >> +               struct cpumask *nohz_cpumask;
> >> +               if (sd)
> >> +                       nohz_cpumask = sched_domain_span(sd);
> >> +               else
> >> +                       nohz_cpumask = nohz.idle_cpus_mask;
> >> +
> >> +               /* Look for idle CPUs within the LLC sched domain. */
> >> +               for_each_cpu_and(nohz_idle_cpu, nohz.idle_cpus_mask, nohz_cpumask) {
> >> +                       if (!available_idle_cpu(nohz_idle_cpu))
> >> +                               continue;
> >> +
> >> +                       if (!cpumask_test_cpu(nohz_idle_cpu, p->cpus_ptr))
> >> +                               continue;
> >> +
> >> +                       idle_cpu = nohz_idle_cpu;
> >> +                       break;
> >> +               }
> >> +       }
> >> +#endif /* CONFIG_NO_HZ_COMMON */
> >>
> >> As mentioned above, if the code performs one final idle CPU lookup in
> >> select_idle_cpu when NOHZ is supported, do you think this final attempt is
> >> necessary?
> >>
> >>> +     if (idle_cpu == -1 && !choose_sched_slice_rq(cpu_rq(target), p) && slice_cpu != -1)
> >>> +             *best = slice_cpu;
> >>> +
> >>>       return idle_cpu;
> >>>  }
> >>>
> >>
> >> --
> >> thanks,
> >> kunyu
> >>
>
> --
> thanks,
> kunyu
>
