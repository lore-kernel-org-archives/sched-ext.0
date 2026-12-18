Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617690;
	b=5pAV8j62A7l9tlBfcXUTQJcGciCLnQk2l+l56zbOgD75BvFAqkhMlAXvDc0wxOgtWUXw
	 +ez0XlGjppPtGSm4owSgtpw4r/T4rK5aOKGSHRe2e3EssoLVr0azrfDrRqhqtv/1rGF+X
	 tZyA3zXAn+6G2+oEgGe/Y/B8dLym8tOkoLN+f1HtnB9AbZBhTqJ57mJEpvwLfdTvjiJm6
	 7Tp7azR9K9cQus6iwZomFDlYJMvEbluFupaSSSl7ozlRN0hBzQMhjEly22wQrzSd10dlT
	 9wMQYDYtkrkKiBGApdbR7UhpqocVvPOJVkroNtLIjSRyBBAacX70eB/dVDeATVyGgAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617690;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5mZeaThEnbqpXgeHvlg6AVbrWs04AliLugIDCwVu6Ac=;
	b=0fo0gjCxOgDZd6XQGS9LvsDMfhZJxpRkkY4dGMXrVQBlVUoMUdiXn1cqKa3M1XJohrO0
	 rFdAZRvnWDsonYXhyS0rKuFZebGk4M4wdD4ibNeJ3xWoURnPSkfPIn9zCxfQ/KyUUrbTl
	 mzQoO3F6w0evSDl9rkEbvcsMrX830HTif/5+vfBvwSZNZ3UZf/Z64GMj6wfLVWUFHvpdy
	 6iKBLTeLukj3O2gv3Mfss/B+OZHMi+rF2nBD4Wca5mg2flszBVe1TmNeUnjnjZUN8pZ1q
	 AWD32gtN18hNLK/YrTzpagJIa329UedEdP/UPyC1Eq0xoN3I4b2ZFlZIt1et6G7VJ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bJirgPdx;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33DAE606A333
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 18:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DAE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bJirgPdx
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D257716F3;
	Fri, 18 Dec 2026 10:14:46 -0800 (PST)
Received: from [10.57.1.203] (unknown [10.57.1.203])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 60AD53F628;
	Fri, 18 Dec 2026 10:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797617689; bh=/IiLhk6bcUndTok1SqBgq96UgRWAMGe0GZdLQ92jYIQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=bJirgPdxymOK7+DGQ/v3pCG+zROlH+rcz+3jnqAcyt4aQCx9ND84nIroEe/b1GJEd
	 cJyw+P6yMxMhq33gRzBQu5cxjtw9mRACFTrXwmsuqPW8vREAS/fNUMsz0a5aiDNf0H
	 GGX8lG7FWIzOHTyQbkBQ9YQu3iA7PYgsLzessdVc=
Message-ID: <23499135-871f-40bf-a23e-ba79c2bddfce@arm.com>
Date: Fri, 18 Dec 2026 18:14:43 +0000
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
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Vincent,

On 12/11/26 14:10, Vincent Guittot wrote:
> This is another round of scheduling latency improvements which fix
> some remaining corner cases and start to fix somes cases when multi
> short slice tasks are running simultaneously on the system.
> 


I'm back with some test results (power, wakeup latency, from
the 1st platform and I hope 2nd dev will be ready for v5).

The patch set looks promising.

Short summary
-------------

You remember we've been using the LISA camera workload [1] back ~2016,
in the early days of EAS. We used rt-app to simulate an Android camera
application. The threads wake each other up as work moves through the
simulated camera pipeline.

I revisited that workload on a ROCK 5B+ (RK3588) to see how mainline
(tip/sched/core) EEVDF handles short slice requests and what the
placement series adds.
For all 90 runs I used an adapted version of camera-short.json, the
six-second profile. I changed the slice for 4 of the 57 threads
and left the other 53 at the 2800 us default.

   * Mainline EEVDF already gave a large reduction in wakeup latency.
     For the 4 threads, p95 fell from 2585 us at the default to
     748 us at 500 us (-71%) and 380 us at 100 us (-85%).

   * With the series, p95 for those threads fell a further 31% at
     500 us (517 us) and 23% at 100 us (292 us) compared with
     mainline at the same slice.

   * The series had little effect on mean board power above idle
     at matched slices. The difference from mainline was +0.2 mW
     at 500 us and +1.7 mW at 100 us. On both kernels, shorter
     slices drew slightly more power on average than the default.

   * Across all 57 threads, shorter slices helped on both kernels.
     Mainline still had lower overall p95 at 100 us (1339 us vs
     1528 us). The series also showed more migrations at every
     matched setting, including the default.

Test setup
----------

   mainline   225ee624ae3a (7.4.0-rc6+) (tip/sched/core)
   series     a7ef530b4f0c (20 commits on top of tip/sched/core)
              sched/fair: Take slice into account in EAS

Both kernels used EAS and schedutil with the same local DT overlay.
The four Cortex-A55 CPUs had capacity 298 and the four Cortex-A76
CPUs had capacity 1024. The dynamic-power-coefficient values were
150 and 576 respectively. I left base_slice_ns at 2800000.

I ran rt-app with SCHED_OTHER and no CPU pinning. In my copy of
camera-short.json I fixed the calibration at 137 ns, gave DisplaySync
its own timer and renamed the second p3 phase in ev2 to p4 so the
JSON parser would keep both phases.
(If someone would like to reproduce this on Rock5b+, I have some
patches sent to LKML to better calibrate CPUs capacity and EM.)

About 150 ms after starting rt-app, I read each thread's attributes
with sched_getattr() and changed only sched_runtime, in ns, with
sched_setattr() for SensorService, CameraData, ispout_2 and
DisplaySync. I checked the resulting slices and nice values on all
57 threads. The default runs made no sched_setattr() calls.

I ran ten experiments per kernel, with one 6-second run per setting in
each experiment. I randomized the order and reversed it in the next
block.
I swept 6 settings with the series first, then retested the default,
500 us and 100 us on sched/core. Each kernel had one boot, so the
cross-kernel comparisons also include any boot or time effects.

Wakeup latency
--------------

I measured the interval from sched_wakeup to the next sched_switch
that scheduled the thread in. This includes workload startup. For
each group I pooled wakeups within a run, took the nearest-rank p95
and averaged the ten run p95s. The groups are the four tuned threads,
the remaining 53 and all 57. All times are in us, arithmetic mean
of 10 independent runs.

   Kernel     Slice     Four   Other 53   All 57   Neg/run   dP (mW)
   --------   -----   ------   --------   ------   -------   -------
   sched/core  2800   2584.9     1558.9   1669.1      71.3     506.2
                500    747.9     1463.6   1401.4      13.9     518.6
                100    380.0     1434.4   1339.1      19.9     514.8

   series      2800   2699.0     1826.7   1924.5      80.9     503.6
               2000    868.3     1766.6   1691.5      13.2     521.4
               1000    880.2     1725.7   1648.5      12.7     520.9
                500    517.2     1674.4   1574.6      11.7     518.8
                250    366.0     1655.5   1545.2      15.3     523.4
                100    291.9     1643.6   1527.7      19.2     516.4

Neg/run counts timed rt-app jobs reporting negative slack per run.
All of these were in SensorService. This is a synthetic workload and
the count cannot be interpreted as dropped camera frames.

The dP is board input power above idle, measured with an power meter
at about 100 Hz. With the series, the paired change at 100 us versus
default was +12.8 mW (95% t interval across ten blocks, -2.3 to +28.0 mW).

On both kernels, 500 us and 100 us reduced p95 for the four threads
and for the whole workload in all ten blocks relative to default.
With the series, 100 us gave the lowest group p95, while 500 us gave
the fewest negative-slack jobs.

The pooled p95 hides a fair amount of variation. Here are the per-task
p95s with the series, in us, arithmetic mean of 10 independent runs.

   Task              2800 us     500 us     100 us
   ---------------   -------    -------    -------
   SensorService      2223.5       19.4       19.2
   CameraData         4143.2       71.7       51.2
   ispout_2           3761.9     1771.2     1345.4
   DisplaySync        1616.1      888.5      533.7

Placement and migrations
------------------------

With the series, most waits over 1 ms for the four threads occurred
when the target was a busy A55. I inferred busy/idle from the last
sched_switch on the target CPU at wakeup. I counted wakeups followed
by migration before switch-in separately.

   Target at wakeup       Waits > 1 ms across ten runs
                          2800 us     500 us     100 us
   ------------------     -------    -------    -------
   A55 idle                   199          6          5
   A55 busy                  3581        855        639
   A76 idle                    15          2          0
   A76 busy                   390        102         47
   Moved before run             1        118         39
   Total                     4186       1083        730
   All wakeups              32814      35524      35466

Looking at all 57 threads, the difference in migration counts between
kernels was already visible at the default slice. These are mean
sched_migrate_task counts per run and the A55 share of task runtime.

                   Migrations/run          A55 runtime (%)
   Slice (us)    mainline    series      mainline    series
   ----------    --------   -------      --------    ------
         2800      6721.1   11642.5          71.5      78.0
          500      6817.5   11974.9          71.8      77.8
          100      6686.9   11892.5          72.2      78.4

My next test would be to repeat these three settings on the same
kernel with PUSH_FAIR enabled and disabled, and separate migrations
while runnable from those associated with wakeup placement.

Would you expect the push path to account for much of the difference
at the default slice? Is there a particular placement decision in
the series that would be useful to trace alongside sched_migrate_task?

Regards,
Lukasz

[1] 
https://github.com/ARM-software/lisa/tree/bb5ff50d0ff5f5e3620634dc3342103dcfa1d6d2/external/workload-automation/wa/workloads/rt_app/use_cases
