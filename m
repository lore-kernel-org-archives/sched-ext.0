Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341466;
	b=TvzyIGmo85EKj/rsvHbQoMk75wZ2mvfeQ0AnxDVrfv1/g0mk2zEbNX3w0i1WgmZn5yHx
	 Ge0cZDDtA7mn5VcF6MnldY2sN+9EcnryQpgC2fGsplNZvPCs6voNKLkPW5R7a8Ueo2FVa
	 ZgvT8C+zHuec1enxCpIN2cl4fUSuheNmTSJ3twvlSQAl0L4SyhqijuXxXElQRyHVOJnpc
	 +nIS8tX0O6H/b3kwwk0UajViZYtl3IwHZVOcU1GrJxEtlKM1+Xt5YwgQKAgAkCtA3kijj
	 DYRtHlQ3DsU1APN37AIdNOSXX/66hravU337e9lROp3JE863clCk8uonHjfcG8OI45g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=07GiIK4rmR5VD0ZpzxmEx05XKGMYrmFAasRdkyUBWjQ=;
	b=Xxu6JBEKfVsa4cTpY/Ahg8iKKseKx7kog2A7Gv+wQJ7pBfmY83nk+DNTG2iXl7L7GEOo
	 rbjxpz6Ar2Cn7g7aQoN19qqD+JqKHgGNo5iBZHZfw4/HxG8EnQA3iUjl4ssziKheDMgId
	 PE+1rZ/dmEu+Me3F+ElWIfNlA1z7Jnr5bdqXyH6iIcQ1nM6zi+zZKXBqiCt7RnnYoYcBw
	 wGR7q/8w0znlpc02DtMQRTMmi45rQ6OQnkPN1+7Oiwa8WWB0ZV8BSkHyhubEUxYMqnhrD
	 u4qAxOmv+yRJRiY+L2BG0bYLKwSAxo3ZnYLpXmrGIz1LFvTT2VOiXp8SyGPdbpXDaiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rJea4b7W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54631606A31F
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 13:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54631606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rJea4b7W
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso781012a12.2
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 05:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341465; cv=none;
        d=google.com; s=arc-20260327;
        b=lH9IFpnSoO03KGXAgm4SdTy0YJuecyX1hoTL2CL/wGzXp9o5FgnJYzQI0sqjgc7K59
         6P+YQvpLf87x3I/IEylOcfSXiPtixk0jIpMoEI2mIj4AdolYIJf2ZzWZFwi1NAbsoCz5
         9O4VYhxe18C9WFv/3iHmrl1uycHeregxm6OJ58WGliDPKx85zfPdiSbFFYRFNiWI4qJ6
         fzUHKwbNXMz1gWZaJOKtVtJJXCNoolbfgtfqsOPrB3y49ViHPXnDzftl+lxryR1YTTl5
         jiODc/wi0aNi1Lo9nB31F3I1YGImR1GOl9SZwR85ajd6hZ2oFi0nnNE0LrFSNnWUr5Bd
         64RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=07GiIK4rmR5VD0ZpzxmEx05XKGMYrmFAasRdkyUBWjQ=;
        fh=0avCaE51Kqjq57o+Pqlw7txGnct2N5Pjxcai0D7Pniw=;
        b=UUbRAe2FMAPgCcxDQ92LFqol2R8Kg0+NO7lRYEhJq0mo35udxDQiA7RRaS9xhAUpVP
         jF0k2dL6z9Z7cxLJRj25MVGsp6wsosLWlReLq2kraN8u0a8OJTsug3punl5zNal9GjIH
         UzuHGokLXhS6hAX66msJ7XWLVZj5sbtLURAgrUO/nISUoVU+rywp5znnGf0stmLrFabM
         532MZO2YSXsZ4vm/vfvqpFI/qrUXP/m9jzkwUXs2UD8nuGwvVr2+QVChxglG9Wx3at00
         UKpLwtiNI8dLHkxRsoRHDKJpahKnQw1FhErX5JWRPj6Ong8cAI+V3lnyjj9zy1uKvFPs
         R4xA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797341465; x=1797946265; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07GiIK4rmR5VD0ZpzxmEx05XKGMYrmFAasRdkyUBWjQ=;
        b=rJea4b7WaOMSxv3M0N248vj/luAHWF8EMXvRbX2DNkWqwL3eR31cK1baZmjE+OagaZ
         IqT6vTSp7dqBR5e1ZQAsmpev7/n/ByH+NDEUo/L4WgMTjOh5ZkkiKZwbWlhH2wVU7qB5
         gDeCZFSwAlT3io0FjeAMbYDmMRZ79Zo+naozSBDryz3X1BSpZTSwixxJBn/La0vRSCIw
         ubq98LTaKfdsZr0TW5tErDK/gYFXRvrI2kzCEzsts7SbYRYbzxAYLMgPngFnJONahMra
         lha7SdX7O5ePPNKcabdnOxIr0m2WmVWz5CZplM+YATSY4igS1lQ575qkm6PsuifttUEQ
         p6tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341465; x=1797946265;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=07GiIK4rmR5VD0ZpzxmEx05XKGMYrmFAasRdkyUBWjQ=;
        b=xFpZMRBMGfUb/S0z2d6V8nNZXMnJ3EDDrMOIVmQ2gCi+CmBFzoRCXMheJsVj/Bi6/w
         HVZwmlwpA9UM4JYwLepG5am3uZXTuptTg800GafKO5vrF4YGnbMar5CDxjUtRkZg9vVO
         wyl71X9n87RA2TPZENWYV7U0cRsD4ojqk8yUdU2HAUDUA5iUDYLt2KAM93bbul/MTvYm
         w5Hsfv4vAWyW5R8sz1wU+dmzwAv8pZ/L0md0MgP8kwvZKMmoqGD8UOGqgNGgIzhRGuW5
         yZU0onYZhHBcwER8c1fXgal6y9aMldIL90oAW/N0SnuFCL4iTz1g/s+WROqnl5TK6bI7
         w+DA==
X-Forwarded-Encrypted: i=1; AL+hErE97DM7n377YBZyJxUC9TJkE8cSav3phtgQ0h34CMiEaltKZwlLCEpUkN9l0lCtZWS4zuS38XSQJwc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGDI3uuscz28kJ1UiZ4pTmZU0Tuz8tmF6kRhWyLipn2YQJrKvYF
	y/DGXODVyGiP2weDquMnvndghCF5ExSDimHelI5gwl2rWjFv9+SVGiS/f8ial7QAjJUtRSEDz06
	Xf0TUOgNH15rhaaucR81vcJhFMO25gM3ctbZ49cwXwA==
X-Gm-Gg: AZFdTZefzKYOi+AW8o1rIW/ocCJLF09hc7QxwICrdHhtR5f7aHKWas6gCWQvj/sREWc
	kDZ8n8cnjRGSybwJLfTmxkZ2WcCXPMa6mROyCkaZ6it6XNX6xfOkobEKCrw4NdHJ0n7pldFI+qt
	zL3k1yg0sewjmpQku6Y/q7OACXD+t418zhWBJ2zXx2zFWwJbIPmSk/nNEivGnoj7QptdYxVn3G3
	hhTlNP6jx6ru1DiigJTmUMsrU4t5I0xzpUuXevwZetdCqQZ8eYXUuBNwCGtUM62UOm9ngB1rGNM
	jSPZxrJuKkAGZihr/gf+j730lD30/hFNk93wKrObvcIReAaSg494E1Vj6bziCmqYA0NwrBccdTZ
	ZZMbBbB3Ym1zoBY2aRwnp5r1NNaS21EWdWRvnbmecluTD4ikiukgYewiWlH+IMNC29wtFizNEmq
	EK6303BpQ88VfM33M=
X-Received: by 2002:a05:6402:42ca:b0:6bc:ab23:6fb0 with SMTP id
 4fb4d7f45d1cf-6c7f9ec1d1dmr1464505a12.11.1797341464285; Tue, 15 Dec 2026
 05:31:04 -0800 (PST)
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
 <20261211141119.1442608-17-vincent.guittot@linaro.org> <20261215124419.GA2160990@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215124419.GA2160990@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:30:49 +0100
X-Gm-Features: Aa3M54qhuChX2yTUu49v6XWjctvpi5vpmgj5aMQ-aSsxqsC0Zv-cf78rCev-lO4
Message-ID: <CAKfTPtB9xinMP+0EZEcKVDbt9m7u6Ge+q79Fvpi1pzcjs5OK7w@mail.gmail.com>
Subject: Re: [PATCH 16/20 v4] sched/eevdf: Try to push misfit task on a better CPU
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

On Tue, 15 Dec 2026 at 13:44, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:14PM +0100, Vincent Guittot wrote:
> > When a task is put back in the runnable list, we check if we should try to
> > push it on a better CPU, i.e. when fair is preempted by a higher class or
> > the task is preempted by another fair task.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  kernel/sched/fair.c | 17 +++++++++++++++++
> >  1 file changed, 17 insertions(+)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 9599645b8cb5..1272226c7c3e 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -10180,11 +10180,28 @@ static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *
> >       return false;
> >  }
> >
> > +static inline bool check_pushable_misfit_task(struct rq *rq, struct task_struct *p)
> > +{
> > +     int cpu = cpu_of(rq);
> > +
> > +     if (!sched_asym_cpucap_active())
> > +             return false;
> > +
> > +     if (arch_scale_cpu_capacity(cpu) != p->max_allowed_capacity &&
> > +         !task_fits_cpu(p, cpu))
> > +             return true;
> > +
> > +     return false;
> > +}
>
> Ah, this is misfit stuff. But doesn't this wholly duplicate the the
> existing misfit thing?

It's faster than the current misfit because it doesn't need to wait
for a periodic load balance and it prevents cpu from being set to
overutilized. We might even consider that the one in periodic load
balance would be not needed anymore but we are not yet there
