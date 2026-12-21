Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797873717;
	b=LP6joyB5jqeHyhxw5n5E2SmH0+tM9a5FbwcpGjAdu28VzSuXuz7IRbEPvx4aG/Zgk1T3
	 QfQRV508M+Rd5fU0j8JOfbRDDBEpSVGj7hkDuygEo81gLaK9/GheCJVISOBQH6dOhL7KK
	 lg/HSb+na3fqYaiP6mOv4gJepF2J97Wd5Yb/3icQx4QA2yws4W82rJeMHDJx6ICfX1DyS
	 GlwuNLtexJ3gU+PYMIrIW5qtVMMmPSTRA6aHRXMoRAnGNkI7KR/B+3EWCCzZ1+lanT8Am
	 jwV6M6Smr/os0TIWElPFgfZVXrpKerofiST1KNRSuIwBIDJ5tHeGmcOATFu0ZDqIi/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UsgYrbV66deWAY2LYr9s9I/du2+LspoBtJA7uRiuW1Y=;
	b=1q/Hz+YgqztvXAqNKWNIoP6c6A57EHhK4QctLQekqMMa1FcvMlwDf+JWtdamQTYiBUly
	 e/r2gytn3P11pfViNu7xz2CIFbdd4HHyUqSTr3zTzPP8RzrvIm+BSFSgsflQJlQPwu8jZ
	 z/i3Q97uR8TBrEJEnNwmeoXIZK8bGRrPSrZC/lSuaFtdngVKMASsRZHiRSBvAXX5bofC0
	 cKjuSZL8LjSro5dFwxPpThGVVYa3HSgScEffZhieALJtuwraaUtRyr7xXSQl9ow60S8BL
	 Z1EQmQjMSCf3xkGYcobHjtWUtdFyFnITlAS+cFftqD99rGTTlt/DDTWf0ZOCUTXxOqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lCLG2+sJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166DA60AB5FC
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 17:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166DA60AB5FC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lCLG2+sJ
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so4894549a12.2
        for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 09:21:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797873715; cv=none;
        d=google.com; s=arc-20260327;
        b=Hz8dlyDtllQYrvknCIqi+tN89EWvz57KGYMAhiJwduYD5PClQ08fp3GTdPnmeF9b23
         bnSSarOuoBydQh6Ly7yGVnCQ94pmSIfUZZ0sM6A9qLzoNPnkLAzfYeIpRKIf4P2pfaBN
         jkjPtgSp5k2BJu50voMm9W3RY8fqlKQdaacF7Rc8xl5Ft+tfpp3l/bxpdmomcXiZFXMm
         +KyntLifRAQfgtf5WtrqGZJIU/MjHVXWNJlMnDmMR6OxHwohvFOZBqwv2kHd267ZqRUm
         8pPKxtNIWE4bAyT3757YeLF9th5NRJ1p9jRhtV5FHZ49GzgpS/9yJf7PkjSz74vYrJvg
         4zOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UsgYrbV66deWAY2LYr9s9I/du2+LspoBtJA7uRiuW1Y=;
        fh=wafHMQT4I7SH8fkqnourUqF4U2EGg+T6VUn+9vxHOB8=;
        b=i3rUcfSyDRRDBvetCzTDQHSnPKDvBVtNvjor8m4BGAQTN3LXhwHVT8hVVeHP8UtIeg
         cy5PUvjNbcQyd+t5YKQWejHd4mktu3oLl5xQn1fPZQ6F6IruQccRsQIR8SD0Kp4RJZln
         cYuSYItEZXqlph0Aip3G8FqKU5F1esOY08TThg1vU1q0vnvv0F8Bn/S3GAr49YIsg1FF
         56VO+J+XFn3a1bWWx5UCYaLkhlPg26MShu9xrR7LzctMRkUegVOTbF2yuHyH/yBPhYsi
         s0G27SRH/IgBYgK/6X0e14A4+xSAofBaNPf5s1PuZpgYCoXxDiBxIQmyCTCBPOMgA31u
         dG6w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797873715; x=1798478515; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UsgYrbV66deWAY2LYr9s9I/du2+LspoBtJA7uRiuW1Y=;
        b=lCLG2+sJct76VYLAHfHXiTMszcdZKnHJskYWCY1P84fTUg5PA8ga6wvw6sREbn6TTS
         FEiz3ultV4ALCplQtyuMwVW/FPA/yIV3q7tK+h6yvA02uFODhq1Ds2a0hx7vWSKlRi7F
         28T40cyciKIIsNP1IoMZWWR6LCVbBKdkdzfc34IO88bvIsoErVrEJPw0MF87+HsVuhzL
         lLdgE0MjG+fMe0Q8YBYAEe/LBgPXnypDysA58qV+KSEM6GdXO8HC7IpLUMcv6iV+HKjm
         OrR9VxrSZLmu446oiOZdzp7VfGZ7eGzMoatdQPbjNL7SyZe20RQkWIQFKpuXSfee/ORY
         IVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873715; x=1798478515;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UsgYrbV66deWAY2LYr9s9I/du2+LspoBtJA7uRiuW1Y=;
        b=mYseDVf6g1UbFBHQVokNB+VjiIr2ygSIOPe/PwIYfAQiwkofAlS+XykSRlpShMWvuE
         hOO6cjMHoRzsi6XqTBmPCz6dyjwStKbZ6IyXUSGSmEQkvBsajitagnjxrQQyqM5M/qQ/
         xw8oOfIoEy5RHl0X3OOItTDPF3ejvUp+xSNAN4UYBvobJ4nBhqLBo2zNLxAllUNSPfog
         QR/h7kkxs6wpmywululiQ1d2g0pngO7NFmaeko8uB8nvF+xkFYxg1JgeEXmk0gsWgV+A
         bYiPteJtYEQ3//IgADgzSITB/Mc075XcNBEPWQcksYQgQf4ngf4KVACSrc2G2mLaNzmR
         6mOw==
X-Forwarded-Encrypted: i=1; AL+hErFYupt32MmLnBFtzLYyQ9IbE3balwK6SYWXx9P9qMDV/uKsa2MpzAiWNBgm0+ZN59WGE9SbQjHONBM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHDXdzpIG90iYyJlqpmEmej7+4QpJkCJ9JEuYGHujpwZldVlkVM
	o3gM6IGBxGwYARa7ttYbV8Qh9FY0Wqhaadg1HX+MA2KyCt4QIRobawAYlHrhj2GsqPVGTlVZfxs
	L8tQ2Fbf4zLq6ghLgIHGY0zKtqsZereiF1ZnfSq6zaQ==
X-Gm-Gg: AZFdTZc55Lya72agNEh/7ijdjCFolXAdEW+6GrLA2MP24aR6nBEqEEaKfs4Jbo1O3tP
	8LxJfpOGd1deN6IHD2cxRhB1eQa7jbO7jfYkgWMfouV5Y4U52TSGqp6ncJg1YB7n2bwoA2xLvyI
	dyPmkArUZbkTZm/+qv3whazPWKw36pojof7Nfwh3IvAuAR/nEHAEG7UIIE00A/3DQzlGDtRHfW6
	oJw8GagIzkBakJ0Nmz378L1MfFv7w8uPPexZqzWZD1cmc5wH9YYI7GAiLs+CqYz5inoFGu2w57t
	YtS1DgKw91s4xpwloyXM5dwW2BwukboDQXIiknWimrbZSV3c8KzDk3AuqMA8+5IyECdT2XvbQIm
	KwIHUbquuK6VVXpxMRmm9EN6Tkoec3JDJO2foMJR8zF6Go+2VJwgJYxjRhAxAyf7tp0ykfDUBfp
	fMhDy+xQFtHOu6sQ==
X-Received: by 2002:a05:6402:11ce:b0:6d2:398c:34e7 with SMTP id
 4fb4d7f45d1cf-6d2398c5dd0mr776867a12.15.1797873715347; Mon, 21 Dec 2026
 09:21:55 -0800 (PST)
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <23499135-871f-40bf-a23e-ba79c2bddfce@arm.com>
In-Reply-To: <23499135-871f-40bf-a23e-ba79c2bddfce@arm.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 21 Dec 2026 18:21:42 +0100
X-Gm-Features: Aa3M54oX2emUNJZJXN-Q4SmGI8cD2U4Egf394gkhtuSOezgMQsN-SxFFgClwvEQ
Message-ID: <CAKfTPtCWRDC2wFAcSqn9Wdf=k3EZ+mFry66nGKfqJPQhqih+-Q@mail.gmail.com>
Subject: Re: [PATCH 00/20 v4] Improving latency of short slice tasks
To: Lukasz Luba <lukasz.luba@arm.com>
Cc: qyousef@layalina.io, christian.loehle@arm.com, sched-ext@lists.linux.dev, 
	changwoo@igalia.com, arighi@nvidia.com, tj@kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kprateek.nayak@amd.com, vschneid@redhat.com, mgorman@suse.de, 
	bsegall@google.com, rostedt@goodmis.org, dietmar.eggemann@arm.com, 
	juri.lelli@redhat.com, peterz@infradead.org, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev, mingo@redhat.com, 
	rafael@kernel.org, void@manifault.com
Content-Type: text/plain; charset="UTF-8"

Hi Lukasz,

On Fri, 18 Dec 2026 at 19:14, Lukasz Luba <lukasz.luba@arm.com> wrote:
>
> Hi Vincent,
>
> On 12/11/26 14:10, Vincent Guittot wrote:
> > This is another round of scheduling latency improvements which fix
> > some remaining corner cases and start to fix somes cases when multi
> > short slice tasks are running simultaneously on the system.
> >
>
>
> I'm back with some test results (power, wakeup latency, from
> the 1st platform and I hope 2nd dev will be ready for v5).
>
> The patch set looks promising.
>
> Short summary
> -------------
>
> You remember we've been using the LISA camera workload [1] back ~2016,
> in the early days of EAS. We used rt-app to simulate an Android camera
> application. The threads wake each other up as work moves through the
> simulated camera pipeline.
>
> I revisited that workload on a ROCK 5B+ (RK3588) to see how mainline
> (tip/sched/core) EEVDF handles short slice requests and what the
> placement series adds.
> For all 90 runs I used an adapted version of camera-short.json, the
> six-second profile. I changed the slice for 4 of the 57 threads
> and left the other 53 at the 2800 us default.
>
>    * Mainline EEVDF already gave a large reduction in wakeup latency.
>      For the 4 threads, p95 fell from 2585 us at the default to
>      748 us at 500 us (-71%) and 380 us at 100 us (-85%).

Yeah, setting the slice already helps improving latency

>
>    * With the series, p95 for those threads fell a further 31% at
>      500 us (517 us) and 23% at 100 us (292 us) compared with
>      mainline at the same slice.

Good to see further improvements with this patchset which should cover
more use cases

>
>    * The series had little effect on mean board power above idle
>      at matched slices. The difference from mainline was +0.2 mW
>      at 500 us and +1.7 mW at 100 us. On both kernels, shorter

Thanks for testing the power


>      slices drew slightly more power on average than the default.
>
>    * Across all 57 threads, shorter slices helped on both kernels.
>      Mainline still had lower overall p95 at 100 us (1339 us vs
>      1528 us). The series also showed more migrations at every
>      matched setting, including the default.
>
> Test setup
> ----------
>
>    mainline   225ee624ae3a (7.4.0-rc6+) (tip/sched/core)
>    series     a7ef530b4f0c (20 commits on top of tip/sched/core)
>               sched/fair: Take slice into account in EAS
>
> Both kernels used EAS and schedutil with the same local DT overlay.
> The four Cortex-A55 CPUs had capacity 298 and the four Cortex-A76
> CPUs had capacity 1024. The dynamic-power-coefficient values were
> 150 and 576 respectively. I left base_slice_ns at 2800000.
>
> I ran rt-app with SCHED_OTHER and no CPU pinning. In my copy of
> camera-short.json I fixed the calibration at 137 ns, gave DisplaySync
> its own timer and renamed the second p3 phase in ev2 to p4 so the
> JSON parser would keep both phases.
> (If someone would like to reproduce this on Rock5b+, I have some
> patches sent to LKML to better calibrate CPUs capacity and EM.)
>
> About 150 ms after starting rt-app, I read each thread's attributes
> with sched_getattr() and changed only sched_runtime, in ns, with
> sched_setattr() for SensorService, CameraData, ispout_2 and
> DisplaySync. I checked the resulting slices and nice values on all
> 57 threads. The default runs made no sched_setattr() calls.
>
> I ran ten experiments per kernel, with one 6-second run per setting in
> each experiment. I randomized the order and reversed it in the next
> block.
> I swept 6 settings with the series first, then retested the default,
> 500 us and 100 us on sched/core. Each kernel had one boot, so the
> cross-kernel comparisons also include any boot or time effects.
>
> Wakeup latency
> --------------
>
> I measured the interval from sched_wakeup to the next sched_switch
> that scheduled the thread in. This includes workload startup. For
> each group I pooled wakeups within a run, took the nearest-rank p95
> and averaged the ten run p95s. The groups are the four tuned threads,
> the remaining 53 and all 57. All times are in us, arithmetic mean
> of 10 independent runs.
>
>    Kernel     Slice     Four   Other 53   All 57   Neg/run   dP (mW)
>    --------   -----   ------   --------   ------   -------   -------
>    sched/core  2800   2584.9     1558.9   1669.1      71.3     506.2
>                 500    747.9     1463.6   1401.4      13.9     518.6
>                 100    380.0     1434.4   1339.1      19.9     514.8
>
>    series      2800   2699.0     1826.7   1924.5      80.9     503.6
>                2000    868.3     1766.6   1691.5      13.2     521.4
>                1000    880.2     1725.7   1648.5      12.7     520.9
>                 500    517.2     1674.4   1574.6      11.7     518.8
>                 250    366.0     1655.5   1545.2      15.3     523.4
>                 100    291.9     1643.6   1527.7      19.2     516.4
>
> Neg/run counts timed rt-app jobs reporting negative slack per run.
> All of these were in SensorService. This is a synthetic workload and
> the count cannot be interpreted as dropped camera frames.
>
> The dP is board input power above idle, measured with an power meter
> at about 100 Hz. With the series, the paired change at 100 us versus
> default was +12.8 mW (95% t interval across ten blocks, -2.3 to +28.0 mW).
>
> On both kernels, 500 us and 100 us reduced p95 for the four threads
> and for the whole workload in all ten blocks relative to default.
> With the series, 100 us gave the lowest group p95, while 500 us gave
> the fewest negative-slack jobs.
>
> The pooled p95 hides a fair amount of variation. Here are the per-task
> p95s with the series, in us, arithmetic mean of 10 independent runs.
>
>    Task              2800 us     500 us     100 us
>    ---------------   -------    -------    -------
>    SensorService      2223.5       19.4       19.2
>    CameraData         4143.2       71.7       51.2
>    ispout_2           3761.9     1771.2     1345.4
>    DisplaySync        1616.1      888.5      533.7
>
> Placement and migrations
> ------------------------
>
> With the series, most waits over 1 ms for the four threads occurred
> when the target was a busy A55. I inferred busy/idle from the last
> sched_switch on the target CPU at wakeup. I counted wakeups followed
> by migration before switch-in separately.
>
>    Target at wakeup       Waits > 1 ms across ten runs
>                           2800 us     500 us     100 us
>    ------------------     -------    -------    -------
>    A55 idle                   199          6          5
>    A55 busy                  3581        855        639
>    A76 idle                    15          2          0
>    A76 busy                   390        102         47
>    Moved before run             1        118         39
>    Total                     4186       1083        730
>    All wakeups              32814      35524      35466
>
> Looking at all 57 threads, the difference in migration counts between
> kernels was already visible at the default slice. These are mean
> sched_migrate_task counts per run and the A55 share of task runtime.
>
>                    Migrations/run          A55 runtime (%)
>    Slice (us)    mainline    series      mainline    series
>    ----------    --------   -------      --------    ------
>          2800      6721.1   11642.5          71.5      78.0
>           500      6817.5   11974.9          71.8      77.8
>           100      6686.9   11892.5          72.2      78.4

The increase in migration can be explained (at least partly) by the
handling of several short tasks waking up on the same idle CPU. With
the patchset, a short slice task that doesn't run at wakeup because
another one wakes up on the same CPU will be migrated to a better CPU.

Thanks
Vincent

>
> My next test would be to repeat these three settings on the same
> kernel with PUSH_FAIR enabled and disabled, and separate migrations
> while runnable from those associated with wakeup placement.
>
> Would you expect the push path to account for much of the difference
> at the default slice? Is there a particular placement decision in
> the series that would be useful to trace alongside sched_migrate_task?
>
> Regards,
> Lukasz
>
> [1]
> https://github.com/ARM-software/lisa/tree/bb5ff50d0ff5f5e3620634dc3342103dcfa1d6d2/external/workload-automation/wa/workloads/rt_app/use_cases
