Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497772;
	b=OVgLYR6HOYeUo/gJTv6YuVpNjjBJTdYWKwTLFsMVDW8VSIxlmpZx1/CUpzJQWzpSv0Ew
	 C+WvcZaL5k7gcGTLINuVgnZ6d/OhTuMBYUB7B8/yYyRFLTvRv8w/hRAjsiVEqbZmx5D1k
	 7SBm3Apzj7tdVK1/oiwAQA6yPVkHfmbcwq48+YufoZWvY1VUHh6M6Zt2qNiaGxdSxuz7Z
	 5Z0uJuHrF2iplalGeUgWOawQ8yNv33g5z3hQVmI6Bw40VMWbBOg61smgVs2HLcvUmM5eT
	 2F0BnNmO3vRxy5/qIQvs4QKt4pPWWxjxwT41Sn9LOVtfgHZk2sHqLZFNVpqDwvAJing==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497772;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4DHtsLULlsLC73K3Q43NTBx0W3whQziMRx0RPT/Jyco=;
	b=W0pV5JGRwTjSOKplRdpRxZrv+d9cJbrPgoCUqgRLaw/9/RNoJFOf3WqNRLABuJIjOx83
	 Z4B1+mqCZcvtq1uTmNIZ4CRhX348M3bgA2X2hWmJf36KyD5MNmgn5mj9swKAZVYrh00D7
	 JNfMouotxiA7S9yjQtx4SkTJznZRsp4XIibToPxHaDYjESkeeXjkvN6cffo7OObdPpB8W
	 CgpigAVjunJYXWIgTlW+mlSEHVui2ASyITdLbWyDPyGaNNVNcObfx2rqUuKW9zwPD/rDu
	 ROEsw+W9AQtVW8kmqV60FdfzSvuTYX106tBWeZ2T0x1pEZkj/uQG9ZrDoCT3aH+rtZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GVnzdOAX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A459606A332
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 08:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A459606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GVnzdOAX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5B66C1476;
	Thu, 17 Dec 2026 00:56:08 -0800 (PST)
Received: from [10.57.21.106] (unknown [10.57.21.106])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E363C3F628;
	Thu, 17 Dec 2026 00:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797497771; bh=vd40LgJjX4plPZ37wfraFgujAma+/Yyl49Ub5bWaq5E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GVnzdOAXnlsxVo6uC5Y+GFNBZRoBhde5soFyqShO1t57/HVylfn0aF1fz8oThCM9S
	 +VKSvfUTXxws7lDROPRRzABCT8m2gettlIPyN7HKXvH7HdOAL0pDCeAp4TxvX7nO2l
	 +k7vzls9BQjjCgjvHNnF9KV94I92DH9WK69uDVxI=
Message-ID: <4bdb555e-6dd4-48e9-abc2-5cf7c226bae4@arm.com>
Date: Thu, 17 Dec 2026 08:56:04 +0000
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
Subject: Re: [PATCH 18/20 v4] sched/fair: Rework feec() to use cost instead of
 spare capacity
To: "zhidao su (Xiaomi)" <soolaugust@gmail.com>,
 Vincent Guittot <vincent.guittot@linaro.org>
Cc: qyousef@layalina.io, christian.loehle@arm.com, sched-ext@lists.linux.dev,
 changwoo@igalia.com, void@manifault.com, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, kprateek.nayak@amd.com, vschneid@redhat.com,
 mgorman@suse.de, bsegall@google.com, rostedt@goodmis.org, arighi@nvidia.com,
 juri.lelli@redhat.com, peterz@infradead.org, rafael@kernel.org,
 mingo@redhat.com, pierre.gondois@arm.com, sshegde@linux.ibm.com,
 kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com,
 qiliang.yuan@linux.dev
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-19-vincent.guittot@linaro.org>
 <1e1f863e-2173-4098-9057-b3fe995d6b53@arm.com>
 <179739783883.2580771.8066019999814166677@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <179739783883.2580771.8066019999814166677@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/26 05:10, zhidao su (Xiaomi) wrote:
>> I have spent time reviewing these changes in feec() and I found existing
>> issue with the EM runtime modification and inconsistent data.
>> There is a function em_perf_state_from_pd_all() which would allow
>> you to take the EM ps table once and use it many times for your
>> find_pd_cost() for the same PD. You will get the consistent EM data
> 
> The direction looks right, but your [PATCH 1/2] diff does not match v4
> patch18/19: it modifies em_cpu_energy()/compute_energy(), while v4
> patch19 removed em_cpu_energy() and patch18 moved the estimate into
> find_pd_cost(). In the v4 tree, find_pd_cost() still does an
> independent rcu_dereference_all(pd->em_table) per call, and
> find_energy_efficient_cpu() calls it for the base energy and again for
> each candidate, so the inconsistent-data window is still there.
> 
> If your patchset is meant as the foundation for v5, could you rebase it
> to pass one table snapshot into find_pd_cost() (e.g. call
> em_perf_state_from_pd_all() once per PD and pass it through), or point
> out where v4 should take the same snapshot? Patch19's removal of
> em_cpu_energy() will otherwise conflict with your patch1 unless v5
> carries the rebased version. I might be missing a base assumption
> here, though.


You probably got it wrong. The patch I've sent is an urgent fix
for existing EAS feec() code with 'Fixes' tag so it can be backported
easier. It have to be applied earlier that this EEVDF work.

Vincent knows and reviewed my fix. He will rebase his v5 and use
that new helper function from there. We will also remove the old
em_cpu_energy() - which is why I moved some of the in-code comments
into the documentation directory.

IMHO this big EEVDF work might take a bit longer. We will test
it from different angles (I hope no longer than a few weeks ;) ).
I'm currently establishing my power measurement equipment w/ workloads
and will stress the new Vincent's EEVDF+EAS.
