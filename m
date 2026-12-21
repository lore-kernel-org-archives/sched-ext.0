Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875856;
	b=Pvr3wwXJq8ZMaZnRUlVWKoLY7xaa6YB+y2GVaCO587N+labIu6Xg4lpQbATsJt96oxp7
	 GkFwR4J0qXoFsw0zNA5p2ugCLn2Jt8hvWztbnAWE7reNtPDvuvdrZ28ZUsN8aDPLEegAp
	 maEDW27I0oK8EZg3FunG67oL4w6dvvkB/D09WfX4mYzSML97d59YSZOj0Lq0SubF0gB0f
	 qcGQsc+OJScbvFEUW47cFrER/Xd3wPyGiDejhwzsMasOc26HCwAoClUMwy62aetmGdig1
	 KlAI9+hOZTCuqv0NGcv2tgIgia8NplBNufBhetChnQqRTugbbry1R97VufwTlUtwhSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875856;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ELMxyBApLQZfgopM0XKG010lsr33nFbuPRieXkCNpqg=;
	b=Q9Ef++5sT62b2ypRfLh9VOG4JoIqRxZcmmyXF8kbgNJ/Fzd5LD1sNK3eoaYmoAjKRfd+
	 OCTcaWjPWctvVnEIbZdsZR7Joy8XKsyvLJpBZD9BnTJRGAn7x11HIZzVP74k21nbV392a
	 tPI3oN0O7szQKN8BAmqj1ZJCHp0bVV8iLuD0bqGUhSbEH98FRvUd+aYJatKIH9dszhPOA
	 avs1cZtXUt0avvhxjS99CVZtsHaJkqri3LNI1CvV1IPaujNOR6sEJE6PMCbgPb5zcMB5X
	 iB2CkoRozm+zXaVMS+q6u+/yL/6WVnYYF9I1RONo9kqYEewDdJgkdGj1wiVP7/5pOzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BhhRIZqi;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA0EF606A6B3
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 17:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0EF606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BhhRIZqi
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1494D150C;
	Mon, 21 Dec 2026 09:57:32 -0800 (PST)
Received: from [10.57.0.232] (unknown [10.57.0.232])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 681CA3F86F;
	Mon, 21 Dec 2026 09:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797875854; bh=LILtE9/Aja+tXFy77mxptW6fMh0TOIYNYwn3x0k3GHY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=BhhRIZqiD6g6SLruXz8bdUFY4KG9aZUUiuMWltgYV181HUiL11S4PwHRg7oprYS1k
	 qPgP40i2nDFopEPoxYLYD8TOZ3yWk0Kyklq6t1xgZlWSK1toliDAjc9lYIRKPFQkhT
	 aFZ4LQB8ax3r5M5J5QHnRG/BbRwCf/7pXNLecOfU=
Message-ID: <790450a4-5f3e-4fe3-8b42-0eaba0cdcf47@arm.com>
Date: Mon, 21 Dec 2026 17:57:28 +0000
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
Subject: Re: [PATCH 00/20 v4] Improving latency of short slice tasks
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: qyousef@layalina.io, christian.loehle@arm.com, sched-ext@lists.linux.dev,
 changwoo@igalia.com, arighi@nvidia.com, tj@kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 kprateek.nayak@amd.com, vschneid@redhat.com, mgorman@suse.de,
 bsegall@google.com, rostedt@goodmis.org, dietmar.eggemann@arm.com,
 juri.lelli@redhat.com, peterz@infradead.org, pierre.gondois@arm.com,
 sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com,
 elif.topuz@arm.com, qiliang.yuan@linux.dev, mingo@redhat.com,
 rafael@kernel.org, void@manifault.com
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <23499135-871f-40bf-a23e-ba79c2bddfce@arm.com>
 <CAKfTPtCWRDC2wFAcSqn9Wdf=k3EZ+mFry66nGKfqJPQhqih+-Q@mail.gmail.com>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <CAKfTPtCWRDC2wFAcSqn9Wdf=k3EZ+mFry66nGKfqJPQhqih+-Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/21/26 17:21, Vincent Guittot wrote:
> Hi Lukasz,
> 
> On Fri, 18 Dec 2026 at 19:14, Lukasz Luba <lukasz.luba@arm.com> wrote:
>>
>> Hi Vincent,
>>


[snip]

>>
>>     * Mainline EEVDF already gave a large reduction in wakeup latency.
>>       For the 4 threads, p95 fell from 2585 us at the default to
>>       748 us at 500 us (-71%) and 380 us at 100 us (-85%).
> 
> Yeah, setting the slice already helps improving latency
> 
>>
>>     * With the series, p95 for those threads fell a further 31% at
>>       500 us (517 us) and 23% at 100 us (292 us) compared with
>>       mainline at the same slice.
> 
> Good to see further improvements with this patchset which should cover
> more use cases

Exactly what I was looking for.

> 
>>
>>     * The series had little effect on mean board power above idle
>>       at matched slices. The difference from mainline was +0.2 mW
>>       at 500 us and +1.7 mW at 100 us. On both kernels, shorter
> 
> Thanks for testing the power
> 
> 

No worries, I will get more of those soon-ish. You know the limitation:
those power numbers are from 57 tasks of rt-app, which is quite
artificial heavy floating point math computation, mainly in processor's
registers w/o big impact on data caches and bigger context.
My goal is also to check the migration cost in a more 'data' heavy
workloads, since this side-effect +78% migrations worries me a bit.

[snip]


>>
>> Looking at all 57 threads, the difference in migration counts between
>> kernels was already visible at the default slice. These are mean
>> sched_migrate_task counts per run and the A55 share of task runtime.
>>
>>                     Migrations/run          A55 runtime (%)
>>     Slice (us)    mainline    series      mainline    series
>>     ----------    --------   -------      --------    ------
>>           2800      6721.1   11642.5          71.5      78.0
>>            500      6817.5   11974.9          71.8      77.8
>>            100      6686.9   11892.5          72.2      78.4
> 
> The increase in migration can be explained (at least partly) by the
> handling of several short tasks waking up on the same idle CPU. With
> the patchset, a short slice task that doesn't run at wakeup because
> another one wakes up on the same CPU will be migrated to a better CPU.
> 

You are right, I went through that path suspecting those idle cpus and
here are some test results.

------------------------------------
Results are at 500 us slice


Each row has all patches up to + including the one printed.
(e.g. comparing 17/20 with 18/20 isolates the FEEC change.)

   4 tasks   SensorService, CameraData, ispout_2 and DisplaySync.
             Only these four requested a shorter slice.
   All 57    All rt-app tasks, including the four above.
   A55       Share of rt-app CPU time spent on the four A55 CPUs.
   Power     avg board input power above idle, in mW.

                     Wakeup p95 (us)
   Through          4 tasks    All 57    Migr/run     A55     Power
   -------          -------    ------    --------    -----    -----
    06/20             800.0    1728.8      6871.8    72.4%    515.9
    07/20             819.6    1723.6      6786.9    73.1%    507.0

    17/20             814.5    1751.9      6666.6    72.9%    510.5
    18/20             526.5    1624.8     11836.4    78.1%    513.6

    19/20             579.8    1624.4     11748.4    77.8%    520.9
    20/20             487.7    1575.1     11835.2    78.1%    512.3



I counted sched_migrate_task events for all 57 tasks. At 500 us,
the number of wakeups was similar (37,025 vs 37,006 per run).

   Migrations per run                17/20      18/20     Change
   ------------------------------  -------    -------    -------
   Between A55 CPUs                  457.5     3498.5    +3041.0
   A55 to A76 or vice versa         6059.2     7344.6    +1285.4
   Within an A76 pair                 33.5      827.0     +793.5
   Between A76 pairs                 116.4      166.3      +49.9
   Total                            6666.6    11836.4    +5169.8


It loosk like we are mainly migrating inside the clusters,
not that much cross cluster migrations.
(we have 3 clusters: 4xA55, 2xA76, 2xA76).

Here are compared 17/20 with 18/20 at each slice. The 2800 us row
uses the default slice for all tasks.

                4 tasks p95 (us)     Migrations/run     Power (mW)
   Slice (us)    17/20    18/20      17/20     18/20   17/20   18/20
   ----------   ------   ------    -------   -------   -----   -----
         2800   2873.2   2731.0     6805.7   11752.2   491.7   512.2
          500    814.5    526.5     6666.6   11836.4   510.5   513.6
          100    371.0    304.4     6856.9   11851.7   511.2   528.2

The migration increase was present even at the default slice. At
500 us the power difference was small (+3.1 mW).
The differences were larger:
- at 100 us (+17.0 mW)
- at the default slice (2800us) (+20.5 mW).


So as you can see the power extra cost is very small, for these
rt-app tasks. Although, in some other scenarios we might see a bit worse
power. This would be an interesting trade-off because having
e.g. ~800us wakeup at p95 vs. w/ v4 ~490us at p95 looks very
attractive (w/ only < 1% power cost).

Let me know if you have any particular experiment in mind.
I will try to arrange it...
