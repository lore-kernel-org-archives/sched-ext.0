Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343542;
	b=DrMqEupPz82GFy6kF9POSAMbhuCZNUjPcPgGq3wQYhmRgZBUrsGykcWBdciOsFx6f6bt
	 bESslyo6GLmYGAQ68sMhNCsiHL0gGrKvAyCVAKu5QWjHTp7iMlcG0K8SKX2YLA+EeWOFk
	 qMX8hthLVNVRT1q5bbQCJgMgauhRVGCqLenVhANmI40DnQIEkEt6OTYJWcFh52LVzNHvK
	 kcbP+Kiwr/EAnjLGic26V52Ho1dHuwO0pFlWGfjQf0aEnBKoxCgNQbQkX6wwDkmmaTXXL
	 xHroyWdX2FdoHxceYtfnVQ6eCmFklP4hX+UyYRutyj5ADiN31jPx/uxk+77Iv1s3ytQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PW/L3chJm6ix82aRJkMx/YQaSY1Gah5v/L+wN0FaQZQ=;
	b=fUJHSP1tgjTcCb398/8mKL8YS8zMzR4YG4qxanSIh/5clhjshPh198wERmp3Xr1ZHIoM
	 HxDp++I+sPtBbv+1rGwIN5yE4+P+np0vq/FAsM26FoA3diu+KeJrzmqc7Xe+1ibVVvaPy
	 /7y5PFMOdoCcR0tfBLDmx20rGXO1kPRmtcYCkJwnxcAxRTUWmp8KQjwx4CuUtd0qnw6Xg
	 aIF6+9dvEDtfzeSj3iUlV4Jujf9BnuYud3m7ptTWi3YfcFUN8/IgQe090gEHpEYG5/VHt
	 FO8d8CgUr986PGfphrCVgwW2gP3nUt7nz3IRg/Fpn0pUwfbR2b8HO/iBC8yv26wJslA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hu1dAUJz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BF5606A31D
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 14:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0BF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hu1dAUJz
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso866069a12.1
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 06:05:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343540; cv=none;
        d=google.com; s=arc-20260327;
        b=oSTpT3bv1V5/6BqX6woFoBTv040/u1n6ku4v3KwDLegwZgpleRth/+ceEY1cGy0TgI
         7ZUNGgw5yEOzTEcAIp8NbBbNrVurPeb1ZIbU2/1o+qDxByYyiPoFQ9uuAVqT96OUejuD
         kDP3g4/SIh8/7vzum+JK0RAejBUVu47s79WkbaXzCVwDK4IoL1hrkjnl8XZr0JeNH1cZ
         IFPwwdqcxkBlUUg+2E+Os8jeFL4KMVG8cCfulyZVWy3xhe4jd5mFVO4Jpo9eqYClAncb
         La+Y9D7D4P6Y8pYLyDgb9d2Z+zJbD3Yqbf9SEC+qsnm8r+rihXKwAXR1/1NIhUCBQ+g7
         E9WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PW/L3chJm6ix82aRJkMx/YQaSY1Gah5v/L+wN0FaQZQ=;
        fh=tl1nVWMk0afhspMRBqk93gJatVXZksJpabeqB2ILklI=;
        b=nvHzYuu2//jf8MgQaLdrWOsHFebRaiRO4NRy7EtWWNX4D2I26Wf4wlnbQOqYETH7EW
         729zThVfqP7r2a49t/cApG1OnEIyoIUhp1Luuakfpq1Lq9Gs9eFtJ1XEVaNYAV6hISJ1
         nI2WJqtp1e5HDaFyZhL0yghkZr0IzBEanSBmZ+HtSigfScpyj0xxwN/fL052tAry3V2h
         2BlFj/WluKp73CU83L5h3J8ZPJtQeYfPp3vcIf2KwE1l+mKTPQbVGyVp2hP06xLi/SyL
         jjbPaEXREsJgU7jVtlRNWbJoUmQzRcBUHRsVaBCIx6OjcnnSXuiDx1pVUgHREx4uqExp
         uhpA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797343540; x=1797948340; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PW/L3chJm6ix82aRJkMx/YQaSY1Gah5v/L+wN0FaQZQ=;
        b=hu1dAUJzaADtrI+d21+kCvPhOUhhHBBP/lmEBYhZZ+v/JqfPBREqss6H+7EoGcukYW
         y2iRIhTTzazWg4yZvTQKPNs/dB5nJ+QDvtn2DuG+CYUPbsvDvpqSAsCdqn+JoRoZIUYq
         n23ixnbr01RM3/KZKhFPqduihkpSYPSBF6Fpl8eX4u6/wp88QrF/oW2CKmhiMv9H2Pqt
         DguL4C6Aq+GIFdgKx0zJYp/SLgnvpVuaFuwBwW0IRKeD0t8td7LcALwo90dFkBt1h/RU
         CWPPKco/ifP1yCGLRfu3WKvEt0xiqsTEu6XsxyNGLx1BJphHrGIjqctZFkeeg8WEaoON
         y6Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343540; x=1797948340;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PW/L3chJm6ix82aRJkMx/YQaSY1Gah5v/L+wN0FaQZQ=;
        b=ERLLgHUe3ncz8bKFKK/Uvq/eEPb9oCrsGksqkUc2q+IVzJnrA7K+0IctAEOICxqmQO
         ZaJCZM3s2CWiBemm7h/BxohdZL3aJypw3hdRhCisawT6KHtosUDHp7vxZ4lwpKxG0pAY
         WMPAlAkxRE8sdxMN4GTz8D6tLKoerBQODUxLxkTDy0qumK+qWlnBP+1JfFEIlhK7x8UM
         JvkxKjaSq71vnGTUkCL4gbse2oKyUID2q7WP48INU+//v19vHr1BEgCRm7cnfUkLX8Oz
         h3wAmQOHm80amKUwiOuS0Zg+c6Lhgjf2y5h6GZuagceMwC8ifa7nGGUsqeBj4q42dWgD
         VdrA==
X-Forwarded-Encrypted: i=1; AL+hErGWoSyDpkUBP5nRZdC8r/ZEawiphQyPa8uzVCCvm7wr62aPhBsQwbP2YxXq7LPTU9ebxirXMTTswCg=@lists.linux.dev
X-Gm-Message-State: AB4q+uFtWfeLYdnGn1xyrpCpfS4AJqhXhtuewh5w9Q9EaC++1ulk/MqW
	F3SMzpw0zR+ICZT1Zi21Uoyvgy96NfSATbPCzzC74GIVujWkmkc1sYCGPu2KpRXsnzdQxfi/57u
	AKkgXBxKWP9FNlkfbZFTYBzoZxGzxqJ47iKz+IoMqBQ==
X-Gm-Gg: AZFdTZfmR3+vfEO06Myrz7CKh6rK8Atph4pD2/zL7FkBPHmqd6nURSQuvQhNxUYWPRW
	hGW0ZPmUww559jFMeAKo5srD43mfS2z18W8SPsELh3v/u9j9goLLh3CIZK2tEDdzl8+hDpKSey0
	+9o4DjstopJaD+VWQ3rjs55a+gDjzurXY2glChJJ9kHTpT2zmzMKQnIjF3H3IuL1M6V7YMQH3PN
	UJxKFOaWwX2tgQ1P9D1AJiBao170gd73nJSL7wj7D9MpEoELgAsyTULivhCeHfQc07krwOHOv9k
	qUd8C/Cp3iE/TaB4DpOkONL5JM0yIqxcd4Zw/c0EPmdkSeRip3WpF+P2eNVhxiyAO+FezK2S8eF
	POGGD/7ZOZAq31uA8b92YZXh9LVc4/qeJRonnuASFt0PgSqZnwAVIIlcMviBU20HSA95KBBsIwL
	Ps4OWQZK4mtWxaSw==
X-Received: by 2002:a05:6402:1f88:b0:6c7:2194:ce60 with SMTP id
 4fb4d7f45d1cf-6c721a41141mr3134274a12.45.1797343540057; Tue, 15 Dec 2026
 06:05:40 -0800 (PST)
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
 <CAKfTPtB9xinMP+0EZEcKVDbt9m7u6Ge+q79Fvpi1pzcjs5OK7w@mail.gmail.com> <20261215135657.GC2160990@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215135657.GC2160990@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 15:05:27 +0100
X-Gm-Features: Aa3M54o_I0i5uLHRl3Z0VNXWUHVUSv3ZRwCqjd0_Fe6mdMLNtwg5xDg5t-q4FHc
Message-ID: <CAKfTPtAMO629GOrWFRoSKoBh41-qW6Bmh3nXaVo=B1Z5Q2Kmpw@mail.gmail.com>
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

On Tue, 15 Dec 2026 at 14:57, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Dec 15, 2026 at 02:30:49PM +0100, Vincent Guittot wrote:
> > On Tue, 15 Dec 2026 at 13:44, Peter Zijlstra <peterz@infradead.org> wrote:
> > >
> > > On Fri, Dec 11, 2026 at 03:11:14PM +0100, Vincent Guittot wrote:
> > > > When a task is put back in the runnable list, we check if we should try to
> > > > push it on a better CPU, i.e. when fair is preempted by a higher class or
> > > > the task is preempted by another fair task.
> > > >
> > > > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > > > ---
> > > >  kernel/sched/fair.c | 17 +++++++++++++++++
> > > >  1 file changed, 17 insertions(+)
> > > >
> > > > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > > > index 9599645b8cb5..1272226c7c3e 100644
> > > > --- a/kernel/sched/fair.c
> > > > +++ b/kernel/sched/fair.c
> > > > @@ -10180,11 +10180,28 @@ static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *
> > > >       return false;
> > > >  }
> > > >
> > > > +static inline bool check_pushable_misfit_task(struct rq *rq, struct task_struct *p)
> > > > +{
> > > > +     int cpu = cpu_of(rq);
> > > > +
> > > > +     if (!sched_asym_cpucap_active())
> > > > +             return false;
> > > > +
> > > > +     if (arch_scale_cpu_capacity(cpu) != p->max_allowed_capacity &&
> > > > +         !task_fits_cpu(p, cpu))
> > > > +             return true;
> > > > +
> > > > +     return false;
> > > > +}
> > >
> > > Ah, this is misfit stuff. But doesn't this wholly duplicate the the
> > > existing misfit thing?
> >
> > It's faster than the current misfit because it doesn't need to wait
> > for a periodic load balance and it prevents cpu from being set to
> > overutilized. We might even consider that the one in periodic load
> > balance would be not needed anymore but we are not yet there
>
> The only 'problem' is that we're building a new CONFIG_HZ dependency
> again. Because now people who run HZ=1000 will get more frequent
> balancing over those that run HZ=100 and we're back at that game.
>
> That is, I thought we wanted to remove things from the tick. We spoke
> about moving load-balance softirq trigger into a (hr)timer as well.

Qais raised this while we were discussing moving arm64 to HZ=1000 by default.
