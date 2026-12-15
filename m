Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340627;
	b=b31YYbmryt5sv1gUBMa4rb7jb5P8EtA8HE7p1EjjOW1DmqKXvmL37SiYy8U6hpK6urCE
	 XUXUENE9LNwrjuIlCcGuBiK4JSMtihJ7p/P9lfpEeRA45MDDsh4p/D1TjnKETZWh4oLya
	 IW8aUeBDWEw3u6A6e2RZc7GZPeYhCziZsase6C9ZTg70c35BM0OHkA3xb+R70bgK4HD5H
	 ngW/W63Wo1lxIFgTnVXBGI0UFj0gw6Ni3ujYXZv8aBHlZc1i9uk3PC1sHU9+/Mejz+HWp
	 r0FPFzNhd6GDaLua/WT2ZygwEvOwzwtk6If2iF58djaTb5TxmRMnsA+LTG96eF0vVVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+/6Xhc2c/Z4TiCloDVMterLRTcoOS1lviuxqAt8fJOA=;
	b=KAV41vFka7vvV7+k8tsVM60c+sTzYkIxrPcHuLFEriR9NQbIPjnCMLJmsLa8OTppqczn
	 3O81cl2XNg7URoAySk+3nMj5jzwrEHluOlQ5QW0ju28/T1TIcc+tQ+6iJnDb+mogz3xP9
	 3s1crf+DjOz9CqRLS+2/xTUW4+vkCb/CeKN5f13pT2W1nAkL6eXVlemD1qFWVqvFDrwEr
	 QHXr9WvCK2ym/0d3urtjrRVvdKLFoCamguhQ3PyZu4gNSEiAJwrL6H/vC6XQnJmGRC/zb
	 6C/rN2PHma6ZUmkB8R/9HUl+bq6+wmTxPo/aKqpCYUKb/UFG4qLrSa/0+Vd5f2Bsn1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DUPeVp1P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F97606A32F
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F97606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DUPeVp1P
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso790606a12.3
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 05:17:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340625; cv=none;
        d=google.com; s=arc-20260327;
        b=e2Z8HcRF0KAXj9xlpaF2WcZ63h46D1+3wr1JoBdq1Y6liXlfRy82lyGFQIHV50b0LW
         BIZ6L4Fp5DDVTedybIvtW7xjZnD8Sn1Ri7WYZGjhqnfc+ruh7Is57mEw6P/60beFwWoe
         XKz5cetMqrkA2L/9/nF+r9SphA4pnFo+z6G7dwcZmFyy46936x0rP4bH3Vv62r0c2Upm
         hC84KKvdj4fm+IPJcQNpmGZNoRCo4j0eKkANOx0BuKgvMoXQy1hOehh/WvljlvuATc3V
         OYmd7RPEFmtGWkyfPaO1w79JH3zMbetXHGgtzP4qJUJgE9JC1EIgopd9VSg/Hqo/bEow
         rHIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+/6Xhc2c/Z4TiCloDVMterLRTcoOS1lviuxqAt8fJOA=;
        fh=SAx6dDptKIvc2aldMOtTX0tZmeP24H/TO2gGzvkgqlM=;
        b=aL9rmabddhbNzsLaUQ36uMjTkUdKR+EwRHWb7hOSSBLUPc61/gt3r3kVzol2Iq5DiH
         TDOYlF62do3RuYcjZykNCpItWo1sM97thjLkENipEhfCloCG5U7t9C0wpPXXxXZP40zV
         EeCcSR+sGtH/+6lqMgkvoagv1IhKVcQiNOVcD31DMUake/SEVZoeDq1sTNiD06QJ7NRj
         nM/mvTOsjNP4f430OI35OldKkSpLNJRrRhygxSTWiBU+ENdLpbg4H7b+mryE7rQVlQbj
         gNddVpA3hyL+8u74rmSfHuTsbsBofGvwZRsaPV+4XpTPxQWukUZNX3rv84abt4/8nSew
         NrMw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340625; x=1797945425; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/6Xhc2c/Z4TiCloDVMterLRTcoOS1lviuxqAt8fJOA=;
        b=DUPeVp1P9/uu+mtCkmG5m27N3kOiY2j6xCemC3xoTDR4DyQiGbmZWqUBbqRaSe8x2V
         g8c0Kn2mJn0HXNl4IASr9sXBAkiaOLDDsLA/OUzdM7kLqciNL2XhbKxEW5F5Q7RJL80A
         8tcGmRn38UtL8KPjLOCOzExuP/sFVF6xPow472RQkZtHpoFU2pMoCAuxkDbP/JYr9ZG2
         7ivbxcJVoy000mR8PaYmbMd9N+bnIIE8F5apa/w+B/onliCMXr+9oExAYuykDTDmWNmC
         D93eyUdIj56i3NyOeDHzHqkPhmSXwsTvbBQInKCKxeeRgf/yKPW9wo0EVLHMXDIlxFHJ
         1puA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340625; x=1797945425;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+/6Xhc2c/Z4TiCloDVMterLRTcoOS1lviuxqAt8fJOA=;
        b=z5WTRu9l66m4DAUJKB5oeXO3g1WLXcW3okNxt8YHHa6k81Qu71FNJNJIEc6XgoVQ7L
         Hw677WCKoOzueJjru4hUHlK/eLqZFyHODA/p5iD9DoT87qmxyy7I0gw4iDnfq+972kNN
         ZwO7ldhp+K4SMsRNTuRCaxBdWqVratYczC+3Pqsywq1IzUdZ8bFahKYohM/IhRa8SVFM
         U7cjhJRVPVsnlZw/rKt089mHc6HFWZf5neAmaJ+6/SxYRcId0G3i+dKOKjV3Uc95B5iJ
         tujdYzZUefbpTOJWR1TRRu2xTZ91z62jHu3sAredEs6IjAu6QeX2IY1AEj+PZPLuc89h
         63rA==
X-Forwarded-Encrypted: i=1; AL+hErFEUetVI+r0C9jmpemKz2BvEIaF1JkH+/Q+TNPFwGYSQJSJ694lprMsMRZU2Wt76Ko/p/FjU6MSGYg=@lists.linux.dev
X-Gm-Message-State: AB4q+uGCacekIw/mkDWDZxaEI1G4hTz/SGRmdXumqndFsZQM/i6XjFDz
	kUe7Tkd2sItRA96MY6vjLfPgYRtAbLNRvNxY7LhoWYgFZtn9er+qLB0NByFrBrCz4ICxICGtpVE
	Gh0bpdIbl+AVmztL1ro5j9XCOraqmePdl4iqr96099g==
X-Gm-Gg: AZFdTZeJAXBhibv0kHfDYOX3qw/lBqJ7GyQ8/4d8ap/HhQlqxmLefLDmXIvoy+W7gH1
	bpA3F3A0NWxLMeebHOhCm8FNcTZAbJyz/rNFhRdZ8GZCm3bMjZin21bfsI2FDxs5oACd+IRVdTV
	zMXLFSW+dQYmrdP0ibQcpCWS2MEAKbRtMYoa3YT/+TBXHhHGSO7sqv3QnKNWkD+oJ7ehvULSDiY
	noOEgs/X8Bns48bJqeDmP/t7K16L9C5IWHy1nUyAqCmtgBZEzNv318wYrIZCDFRs7idZ7bLgr4h
	9pbDQiQnirkm/zaYyPzxEJCb89lNA40YKszHem0YH3JybCWQ8jY76bf9m3p6C3J8JnL4B0Ikvsz
	rSLyLRO4e1WrIGbQh9hVZdcrzO7JLx8ud8Gr2hisz76vcqEG83nErRnfKZHG5CZMslXNN72QetH
	3cShUJk3PgkE1RIA==
X-Received: by 2002:a05:6402:84c:b0:6c5:dff7:4f2b with SMTP id
 4fb4d7f45d1cf-6c5dff75361mr4000084a12.11.1797340625266; Tue, 15 Dec 2026
 05:17:05 -0800 (PST)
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
 <20261211141119.1442608-14-vincent.guittot@linaro.org> <20261215112644.GF1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215112644.GF1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:16:53 +0100
X-Gm-Features: Aa3M54qicmsWtY9j3fdeU4zqGf7vsIonkrWfDRKPfGOxgOmFjZcOLo5ChtSQHpY
Message-ID: <CAKfTPtAZSt7LE3H_Es-0pVM6LhnUuKv3+shPBrv8LAm9n=VC3w@mail.gmail.com>
Subject: Re: [PATCH 13/20 v4] sched/eevdf: Try to push short slice task on a
 better CPU
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:26, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:11PM +0100, Vincent Guittot wrote:
> > When a task is put back in the runnable list, we check if we should try to
> > push it on a better CPU, i.e. when fair is preempted by a higher class or
> > the task is preempted by another fair task.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  kernel/sched/fair.c | 20 ++++++++++++++++++++
> >  1 file changed, 20 insertions(+)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index cd29f0dc9be1..94f43faefee6 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -10163,8 +10163,28 @@ static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct
> >       return true;
> >  }
> >
> > +static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *p)
> > +{
> > +     struct sched_entity *pse = &p->se;
> > +     struct cfs_rq *cfs_rq = &rq->cfs;
> > +
> > +     if (cfs_rq->h_nr_runnable <= 1)
> > +             return false;
> > +
> > +     if (!entity_eligible(cfs_rq, pse))
> > +             return false;
> > +
> > +     if (pse->slice < cfs_rq_max_slice(cfs_rq))
> > +             return true;
> > +
> > +     return false;
> > +}
>
> nit:
>
>         return pse->slice < cfs_rq_max_slice(cfs_rq);

Yes

>
>
