Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797960697;
	b=f/nZMS3wlxSeMfwJI7rLHu0/lhxfRxabcF+EiWfKnJnHCcMT2TUvcOMANhMjnD0tlamj
	 fTt6ujK5g6IsWU7U96hbFdMo+NDHIhIph6iTAW9UtpClbB1D9D6mBuxq/x+64x3dkfKUd
	 4WTdt6gxpnM7NCcBhFxhCLfQH/mwBA6fHRH1MNgGZI5gjYtEBzBPxDuP7THJbcw3/y5Ki
	 0cMMeX+7GB0Ob6l8bXQ8sVP6/xaf5x1VbF2zGKBziMmqztiBwTr7zaRcgd5mmISjtwofD
	 CxCizJl5JSdcFNu9FUOH55THhAwNYb+4JRhXNcXeajqVtCOmW1wlrZ5JGSe6khbpcag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QbhPG9EILSkqisB8cnBKBbaFs/QKqw0n2oRMiHZLvl8=;
	b=VbHunQcRDPn6T68oaqxor0agaHYowkHZuDlxDdHZcHo9+kKKIDg5bQdaIqCHXcG05QKv
	 naSIdqGzaMcVcc02ynQUhVuLbw7vQFwQJcTOStozGh7Fq/J29yS/O3iN0xv2FdGrY4dDQ
	 zZyDnFQc3/+AKvjiETvIyDt95F5M5bPjl1hu6X80YSO+2TokKT3BMRbgiwkarfcb4H9u0
	 0GOqXBP/yghSXsLeR6o91wtEA5uQBu6TWQAYsTqurLCUcyl7qRsM+9nY88+lHQ1PRS3iq
	 hjdT+DfO7Z2o8XLhL4J0ysrpjevm22C/P7sAcaipbapdlwqwckAcuxU2uGGdMs8PREw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E6o4ZgPC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6135B606A31A
	for <sched-ext@lists.linux.dev>; Tue, 22 Dec 2026 17:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6135B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E6o4ZgPC
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1175189a12.1
        for <sched-ext@lists.linux.dev>; Tue, 22 Dec 2026 09:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797960696; cv=none;
        d=google.com; s=arc-20260327;
        b=f7YzhdLTgLqj8AzpPSzjFIq/KtL3Q9kuqrRi6o1SeXfKKCZbApsf3dgpJhWNse6qFS
         4u8wPzpcycjg79ETCaCiu8h23jK8NrBk8+UNrAGFHlWtT4IIC06dIIgIZjfhxgMW+3zM
         MPOX7zsecG4x4PTzvxPGLW6OB3T+5L/eAY8p6AZPe54+rfu4rDF3LgEe5x4kfznESBX2
         n6NZGElPYH+Xo0TxxE7QNcFgSsmlezs1C0wkXxmp7kFzudXpjAVkY5YCSSBuYTMmMIVA
         cUkzFrD3zmYhdw8unS4ZY2oD1trcsTfSyGLa2KiLdX7Tk2K/jH8GFalekzgSs4aian+X
         O3TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QbhPG9EILSkqisB8cnBKBbaFs/QKqw0n2oRMiHZLvl8=;
        fh=tYXE1SXkov+j+DDq+tL5Su1DbvcBmbRey85pRKR/Nfg=;
        b=NDIAEK06cd7ql/ABnMhcdCxkKozb9pr1L7fLrNFETbQok6iL2dpp1NuMsILpESdwXH
         8tRlKpTT4GNQokozUwtOB8fCJrzTA/4bcMjKHd8TMJaGS11PsgDjs9ZdqPUqKrpMLu+y
         /rUGHuz0lVFZjlROnyKN/KLx+KToxEPplSBANa+qdMIK3I3cvXhPt18WpXqgsZ8s8sLd
         uoNyTKogzSdFCyHSXD23f0pYrj+eY4/4geRbxmCCDNpqmiRGQQ1lJcg7vIj7K7o3MLc1
         fzcuxlZXRpbkJN0+DXMfewK9jJ5zZ9oXVZxw4nMIw1Mw9hCUr7rX8H3zn36t+ZK5/YpK
         X4rA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797960696; x=1798565496; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QbhPG9EILSkqisB8cnBKBbaFs/QKqw0n2oRMiHZLvl8=;
        b=E6o4ZgPCSoDSnT6zbCzBeQcC/TvQXrxGuPw6VMB30imHnOUmWhYN25dhj04J5o2y9F
         CaDUpt1HTPWuTWNUxoUesV34yXdl+EDReysZLjTeOPHTAHmwNEfypERDn3hE4al1dlLX
         oIhEKvAuNHIOP9MAGV07rMF1/T1NzdVPL4G4R60za4AWmEgk9Kdp1WhhBtqraYu9PsCJ
         WJ6vuVrXB0ZuYDBHkiOL4OXZqfncBM8oev4dL0Zv4Mo7HRPhvl4day6S7GwGQ7ussduK
         8uKEmWrGez+pHtrl7GhakZUSSElK2gvOokQU3QqusxYgFNoJHsk3pSbGCjN/VkkRgqEC
         0s/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960696; x=1798565496;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QbhPG9EILSkqisB8cnBKBbaFs/QKqw0n2oRMiHZLvl8=;
        b=aI6e37O922HExWZUizj+1+WOGxAW1vdU/dgwx36/AjAMTQ14NLYK2NwBRWNMMK9dXE
         XuK1gn4ZPNcKyNa4tUWTrdThzuAYrezjYfrgQ2d+c63uguSZ8w8hbhfT1vgN69IPrX0q
         HbCLA8cDslCZz04+mWw3awBcpGJOBJAhSIZxvxW5wX0RAjK6N99PsxapM83SW4gC6PJu
         At5FjcZjcSs2AMWk+bxazRjMZ8m7KgQm6kilRTmEHSUAEiUoB0dVQqMLVK1l59CKNh+v
         xY0/E7g8IeLjyaw/p5BAZYQkOTe17iNf/6CYnJrUSpxIkhFjwKdODHedtPVdI7BlVeEV
         jAhw==
X-Forwarded-Encrypted: i=1; AL+hErE68UlidEW33Wj3VJkkISpX4j1ahtiFfzn4vWNPaebiK303EdRrZiNSUw0vYoQg5RwR/Vzm8t4NyBM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEIkq6agVxD+5XFORXx/IBVm6L8vLQm2grOz4Qryw+2B6C+ivPu
	9OzADEFZSuvYbuypcYejqvsb6nycERSBp5m+lSeq9WlEgBKc0HXUTnU9ATRCGFTjQzwVrh94gG6
	LeXlh7COXKUApD4w/ETYP23vgu2IY36+hMiH6XPh4gQ==
X-Gm-Gg: AZFdTZcoIoY9+7GPZpORbzFjgCUq7nlgrCupCTSaoHP/h2rPw+DEJrV+VauOJXG61k8
	YhKlhcs2rjdFyM5TFKJOPIWEW6HgKpCna7WpRtBW3ZVFO+HJTXXCcDkW7JUsbVmGOjXEcIy9nKM
	I/j1dacZzEz9Qg3K8fmblyapIlifSat5wdUj4cgxbH0CCqmj6d206FTISeZ6CzFoldtsC1Ro2Yt
	E78pj6zAHVEBjclfpBePFqhmAZR7kOTjh6IMbhZoh+a8FYt+djnTEPfKJpU+7yybpVVgDIscnO7
	X4whEJ46ZlhX7BLk2FxVqIdVPkEvtN9QNf4p3u0RgSno3NVhQ3ZY9mDNPxEDyniBxD3E9lzGg0v
	EOLywYKP6ExTmf+qawLz9mXNh7BJLOznvxzfxVsg7bXGHkAlfgGZJxGrIu3Xfn/HSAns2/N4y2n
	SOO4Fdyfq8hsNmqTw=
X-Received: by 2002:a05:6402:5111:b0:6c4:998c:5281 with SMTP id
 4fb4d7f45d1cf-6d2fed38241mr1785321a12.7.1797960695645; Tue, 22 Dec 2026
 09:31:35 -0800 (PST)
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
 <23499135-871f-40bf-a23e-ba79c2bddfce@arm.com> <CAKfTPtCWRDC2wFAcSqn9Wdf=k3EZ+mFry66nGKfqJPQhqih+-Q@mail.gmail.com>
 <790450a4-5f3e-4fe3-8b42-0eaba0cdcf47@arm.com>
In-Reply-To: <790450a4-5f3e-4fe3-8b42-0eaba0cdcf47@arm.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 22 Dec 2026 18:31:23 +0100
X-Gm-Features: Aa3M54rwBgB00Ln44gsOqhJFQXiV3lK1UumJS86FQyaWwuv0kXKnJJMfja9oOmI
Message-ID: <CAKfTPtCkHa38A4dhMpHFnD-LUAzN3hFB2KmOxFGJNsGFmoW28Q@mail.gmail.com>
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

On Mon, 21 Dec 2026 at 18:57, Lukasz Luba <lukasz.luba@arm.com> wrote:
>
>
>
> On 12/21/26 17:21, Vincent Guittot wrote:
> > Hi Lukasz,
> >
> > On Fri, 18 Dec 2026 at 19:14, Lukasz Luba <lukasz.luba@arm.com> wrote:
> >>
> >> Hi Vincent,
> >>
>
>
> [snip]
>
> >>
> >>     * Mainline EEVDF already gave a large reduction in wakeup latency.
> >>       For the 4 threads, p95 fell from 2585 us at the default to
> >>       748 us at 500 us (-71%) and 380 us at 100 us (-85%).
> >
> > Yeah, setting the slice already helps improving latency
> >
> >>
> >>     * With the series, p95 for those threads fell a further 31% at
> >>       500 us (517 us) and 23% at 100 us (292 us) compared with
> >>       mainline at the same slice.
> >
> > Good to see further improvements with this patchset which should cover
> > more use cases
>
> Exactly what I was looking for.
>
> >
> >>
> >>     * The series had little effect on mean board power above idle
> >>       at matched slices. The difference from mainline was +0.2 mW
> >>       at 500 us and +1.7 mW at 100 us. On both kernels, shorter
> >
> > Thanks for testing the power
> >
> >
>
> No worries, I will get more of those soon-ish. You know the limitation:
> those power numbers are from 57 tasks of rt-app, which is quite
> artificial heavy floating point math computation, mainly in processor's
> registers w/o big impact on data caches and bigger context.
> My goal is also to check the migration cost in a more 'data' heavy
> workloads, since this side-effect +78% migrations worries me a bit.
>
> [snip]
>
>
> >>
> >> Looking at all 57 threads, the difference in migration counts between
> >> kernels was already visible at the default slice. These are mean
> >> sched_migrate_task counts per run and the A55 share of task runtime.
> >>
> >>                     Migrations/run          A55 runtime (%)
> >>     Slice (us)    mainline    series      mainline    series
> >>     ----------    --------   -------      --------    ------
> >>           2800      6721.1   11642.5          71.5      78.0
> >>            500      6817.5   11974.9          71.8      77.8
> >>            100      6686.9   11892.5          72.2      78.4
> >
> > The increase in migration can be explained (at least partly) by the
> > handling of several short tasks waking up on the same idle CPU. With
> > the patchset, a short slice task that doesn't run at wakeup because
> > another one wakes up on the same CPU will be migrated to a better CPU.
> >
>
> You are right, I went through that path suspecting those idle cpus and
> here are some test results.
>
> ------------------------------------
> Results are at 500 us slice
>
>
> Each row has all patches up to + including the one printed.
> (e.g. comparing 17/20 with 18/20 isolates the FEEC change.)
>
>    4 tasks   SensorService, CameraData, ispout_2 and DisplaySync.
>              Only these four requested a shorter slice.
>    All 57    All rt-app tasks, including the four above.
>    A55       Share of rt-app CPU time spent on the four A55 CPUs.
>    Power     avg board input power above idle, in mW.
>
>                      Wakeup p95 (us)
>    Through          4 tasks    All 57    Migr/run     A55     Power
>    -------          -------    ------    --------    -----    -----
>     06/20             800.0    1728.8      6871.8    72.4%    515.9
>     07/20             819.6    1723.6      6786.9    73.1%    507.0
>
>     17/20             814.5    1751.9      6666.6    72.9%    510.5
>     18/20             526.5    1624.8     11836.4    78.1%    513.6

The rework helps to improve wakeup p95

>
>     19/20             579.8    1624.4     11748.4    77.8%    520.9
>     20/20             487.7    1575.1     11835.2    78.1%    512.3

and taking into account slice further improve the p95

>
>
>
> I counted sched_migrate_task events for all 57 tasks. At 500 us,
> the number of wakeups was similar (37,025 vs 37,006 per run).
>
>    Migrations per run                17/20      18/20     Change
>    ------------------------------  -------    -------    -------
>    Between A55 CPUs                  457.5     3498.5    +3041.0
>    A55 to A76 or vice versa         6059.2     7344.6    +1285.4
>    Within an A76 pair                 33.5      827.0     +793.5
>    Between A76 pairs                 116.4      166.3      +49.9
>    Total                            6666.6    11836.4    +5169.8
>
>
> It loosk like we are mainly migrating inside the clusters,
> not that much cross cluster migrations.
> (we have 3 clusters: 4xA55, 2xA76, 2xA76).
>
> Here are compared 17/20 with 18/20 at each slice. The 2800 us row
> uses the default slice for all tasks.
>
>                 4 tasks p95 (us)     Migrations/run     Power (mW)
>    Slice (us)    17/20    18/20      17/20     18/20   17/20   18/20
>    ----------   ------   ------    -------   -------   -----   -----
>          2800   2873.2   2731.0     6805.7   11752.2   491.7   512.2
>           500    814.5    526.5     6666.6   11836.4   510.5   513.6
>           100    371.0    304.4     6856.9   11851.7   511.2   528.2
>
> The migration increase was present even at the default slice. At
> 500 us the power difference was small (+3.1 mW).
> The differences were larger:
> - at 100 us (+17.0 mW)
> - at the default slice (2800us) (+20.5 mW).
>
>
> So as you can see the power extra cost is very small, for these
> rt-app tasks. Although, in some other scenarios we might see a bit worse
> power. This would be an interesting trade-off because having
> e.g. ~800us wakeup at p95 vs. w/ v4 ~490us at p95 looks very
> attractive (w/ only < 1% power cost).
>
> Let me know if you have any particular experiment in mind.
> I will try to arrange it...

Thanks a lot for all those tests.
I'm preparing a new version that will fix a few more issues compared to v4
