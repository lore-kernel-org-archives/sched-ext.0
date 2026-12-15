Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347880;
	b=L1UO6NJHeOc1fHaVAGGbv+QtsevUCxykeAeJqe1K8BdxA85G6wiEbAAnW4QjiwVzQXVg
	 4kYOjh1N+mn0OfI0/DRGEUrd0EsTa7i0mj6UjsWR8LL+LiCdmMq9R0c8IxzVrBMofGFJP
	 NFjwlz6aSDoP8T7sx0j9elhRVrcoaxdz6/p5xZjw5iqf3BzBVXoq8lKfuGyaeDeY05cDg
	 JQDhaBR0Vvi9vLAQYqAZyMc5sdGUvS0xEgXIOpgR+SRKMuLCggcS/EQRG2JewF8kJH0zR
	 2F8Iq5AGWggZ/kU6SV20OU05sF2DHE50O3m39O5QSd2cqrbLWNoY0jvWa3C70ZOTvog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347880;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aV5aufsfUrqcQoWDVJq/f6fBlv2ERQc6y09FWCDU/l4=;
	b=N3POS740iVdTmAVXxbQwiUSURw6x76i9/KzpETzPJ3KuXvCz/nyudULTXD8++VtT6iai
	 28HU8Gjl+dcnEcSV8rpI+Qo7j/nW1tWlMj/SG/ADgfJQ/0U2U6FatjFauzUQJ33FSEtFp
	 Ax8j4caBluB1OEjyEv0GX2l8RLuSKV2Cli3SDexzHJfQ3KZa457ydVS5KSLhGEB4d/Eo2
	 3kYXkrXCZaPpYyDb7C+x5yZ5r4XXGFKJS2Ui1SWhlvpYpH4eVr9hIX1WW+lv4xO40neks
	 PSADw2f25hBZytmWTewhY7v4L7s7//jwjq4gGFL3z22rAaGsz8EUfshuSXotdAzJ8Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ip84mFk9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B5EC606A31F
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 15:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ip84mFk9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BBE89143D;
	Tue, 15 Dec 2026 07:17:55 -0800 (PST)
Received: from [10.57.22.48] (unknown [10.57.22.48])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3363D3F632;
	Tue, 15 Dec 2026 07:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797347878; bh=g4Oya6yBGtGDheI3CFUWDDjWzojuf+PV086+PbPd4cs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Ip84mFk99jkeRIKSSZp4TP3A2vgfkVZumPWwjEqSDXYJxndEPkEsGBdH0Qfla7/AB
	 qOipCM8/Abem+S/5QmwxyZYF+NWoxWutm/0WSAWZ9U0D4Q7z8mJrKuYtAlkSW6lyQE
	 PHnZRxClNEThY2FG67rbGWYtrI2HUf5liwbMjtYA=
Message-ID: <1e1f863e-2173-4098-9057-b3fe995d6b53@arm.com>
Date: Tue, 15 Dec 2026 15:17:51 +0000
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
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: qyousef@layalina.io, christian.loehle@arm.com, sched-ext@lists.linux.dev,
 changwoo@igalia.com, void@manifault.com, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, kprateek.nayak@amd.com, vschneid@redhat.com,
 mgorman@suse.de, bsegall@google.com, rostedt@goodmis.org, arighi@nvidia.com,
 juri.lelli@redhat.com, peterz@infradead.org, rafael@kernel.org,
 mingo@redhat.com, pierre.gondois@arm.com, sshegde@linux.ibm.com,
 kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com,
 qiliang.yuan@linux.dev, dietmar.eggemann@arm.com, tj@kernel.org
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-19-vincent.guittot@linaro.org>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <20261211141119.1442608-19-vincent.guittot@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Vincent,

On 12/11/26 14:11, Vincent Guittot wrote:
> feec() looks for the CPU with the highest spare capacity in a PD assuming
> it will be the best CPU from an energy efficiency PoV because it will
> require the smallest increase of OPP. Although this is true generally
> speaking, this policy also filters some CPUs which would be as efficients
> as they would use the same OPP.
> 
> In fact, we really care about the cost of the new OPP that will be
> selected to handle the waking task. In many cases, several CPUs will end
> up selecting the same OPP and consequently use the same energy cost. In
> these cases, we can use other metrics to select the best CPU for the same
> energy cost.
> 
> Rework feec() to look 1st for the lowest cost in a PD and then the most
> performant CPU between CPUs. The cost of the OPP remains the first
> criteria between Performance Domains.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> ---
>   kernel/sched/fair.c | 479 ++++++++++++++++++++++++--------------------
>   1 file changed, 261 insertions(+), 218 deletions(-)

I have spent time reviewing these changes in feec() and I found existing
issue with the EM runtime modification and inconsistent data.

In general your proposed changes are good, but suffer for the same
EM inconsistent data. Please check my patch set [1] which will
help you in your patch set. Unfortunately, my path 1/2 is a bug fix,
so it would need a priority in review, so I will be grateful for
a review.

There is a function em_perf_state_from_pd_all() which would allow
you to take the EM ps table once and use it many times for your
find_pd_cost() for the same PD. You will get the consistent EM data
in the PD energy simulation with that approach.

I will continue the review of your v4...
With my small change your v5 would be also a bit smaller (for the EM
part at least).

Regards,
Lukasz

[1] 
https://lore.kernel.org/lkml/20261215150529.304774-1-lukasz.luba@arm.com/
