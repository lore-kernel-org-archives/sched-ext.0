Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341771;
	b=Prwv7U/LuMPVP4+nfW8NecGI08JRZXnWusrqXYxCXdmxi6sxEm8otMh9cWNj+HWBsbME
	 +MnPlgBQ5W9vkvfSLpTMjhdPpFmWYHjuUWGUTnUrhf7OSXCeo+fpsmokon2T94XhbwcHK
	 43jqM8wsP3249e4sLjlGn/BNU7wcw1Cfxu5cmF10Gw9VW+QDL9D+V/k7DahJLXLN9cmVk
	 eEGFBwKX7X0MaWKfHIQm+ihZHxRqGN3TIQqW6dlWU80+bayLOyW5G/bLfWpjHkv8/d0Bt
	 YxSAuLa2kczWeSN4MhLiThL+IBZN92+e9OUYvCF8Ry57+aJNirQWLqK/iscxs9f/mvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KgcwscjvSBm8+ZJzyQukJDoS4Yu5NENWsiawx08mOcA=;
	b=3iIzE2tBqbU4nfVMdfzduAz10cp298QCC/+wrLt61JeerPhZOAox2cAnL5qajk18M63H
	 6Z8oKD/cxJJI2YsKIQ7Xm17LvyOcHku1As7zNO40GPXmaE7/k/sFwu0CeGwBj9d19XBsr
	 s1r5zEhMVYzzIGq/4gJRF/PvvOwMUsnDUfldpXOuC87wYpqmhV62EWgooX0VH2FL2wtMX
	 wTHMRFZMlTatbGJjLxoSeiB/J02l/4E1dW8PxcC4BSsAJnC1LPmwS3lxlBsm7/K8+Cgpq
	 dh7S/kcQNHtzSvys1taKbdVqKWqFsNhy+0luXyxZ/JWptxu74Dp7c/Pax6jk6L0Twbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="bL1Ecg/n";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1BC606A31F
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 13:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E1BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bL1Ecg/n
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso1814747a12.0
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 05:36:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341769; cv=none;
        d=google.com; s=arc-20260327;
        b=VBcClULSilFFIiMKebzf1XBi3QogbrlF/yOXAE9vxpZ1ktKFiJqqyKow2V9PhIL9nY
         pe9gemX0ZOzn4H9LED0e6wBtnhxmu5VoBiSWiJHEP6TpVP2VSRnHa+susVmt+OpBS4lp
         ix4yHij71CIWqBZODaTwWOy3xbaic56jqsTifUUP5u+mNJarPO4pOMbx+LhT0cu4xRVO
         449NSmx6T4MruuBcrl0rScTU9b43LTn8N9Tl3fr0AODdYruGINxcbJquYBhFkSObGvYo
         ZJRB1sKKHoNKY+BYF//SmNm9L4IkRzTi3Dp2gGzgTCaBAnIPOcPiChA54v5bdmwanpAF
         dJDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KgcwscjvSBm8+ZJzyQukJDoS4Yu5NENWsiawx08mOcA=;
        fh=GawCI8XD1ptAF/7S/pFq4BaHQW49awsJaeGtFW40qmQ=;
        b=lqpi19uSmq4M7LbosY2b5SPkYy5/nMbBXGGHLb+27No0epGEyUlrPbDyMUhBDWD5wa
         ojSsYf9GT4qgRkKKXih9BUQFoXlwn1LmZ1g+h1cjX9ZurqqdgVPVqX4X2xlMHqSCYpnf
         ihUI36NjMU+1xc6sUomnIQJpksqUXN8mu1v4X038/GArpMayiKEGBdycivUTfkXWgYjZ
         28So4Wd6Gju/Oc8XSe2KBBB280LBsnmSgKORmyRFeF4Mo3rpWs1vhyoM/IB7Zpy+J/Ko
         dZE6mYjSPyxgQ6g1xORiHpu0l3XdvnN4KgVViDS2vZvJPbUhbyhTCGmPZi3cSfQmHJ8s
         oaJw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797341769; x=1797946569; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KgcwscjvSBm8+ZJzyQukJDoS4Yu5NENWsiawx08mOcA=;
        b=bL1Ecg/nBQJcSb4eEm/WJuK2foO81LzclV0dyE4OwqJJBnRtfaup1rIrkou6EJZksY
         Eh0JgDZ8e3dMJFy8nCSqXYB9C91t888OP90L23ZILQjsk6l+7F94ntDxiJSwhVunxmNk
         Rcu4jdRG7FrmzqWese07/Yi3oDeGQ0dUeF+hKo/UOSdXHxHBOQTfGcECWM3LkelD3Y08
         hCof9ELALrm1wjt/AyC66DNQoLbJk+UEsivFWKtW9XSsBVBJIwV4Era5zniHfFxMzJMQ
         ntwReLDbkAPyqocDroHqny5kTaFXzXAPxLhHIAZ8t8s3L3hh/93pU7QLBVUKDXe3CrLj
         pU7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341769; x=1797946569;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KgcwscjvSBm8+ZJzyQukJDoS4Yu5NENWsiawx08mOcA=;
        b=GNzIvWu8lJuSb3brNQcWh4VqLHTwl+SsXUBgGVjq0fJXY1p3+mN5vrjdEKLyjTpW8j
         R4bvl0gSem4RZxAWEQXj1I3pA6Tn5pe/hs3Td+9JKzMUtSpot6CuyDkOzKRJnQKblFWq
         5R0o74Z0dMTwNCXmOuZm5P5BjdUyFNOW/wQlINN1ankbn8AEEoNpUBwmI1FzzQM15bSr
         tvL6jcl/OLVY2Kn5aVMIQ5VkTULD4R8PK9+A2jpjIWMD+7jGzeoqR+Ctuip6ENZH3yKr
         5laE0yilGTYTEEWbZWx1YbVGEK4jZ5o66Me+4Thpud/AzyndeaZSkwP9Uf6hiqfd5Quf
         Zj8Q==
X-Forwarded-Encrypted: i=1; AL+hErEii2MQoGXloPvJD4BNb8PTf81yq7X6l/lP4HW48W9HilSKEeRZlASrIFKfGdJCIMRqo5d/LGbNOuE=@lists.linux.dev
X-Gm-Message-State: AB4q+uE/o1v3Kt2ovwSyccWpceQ/C84p+e5uEz7TXFQq4vuEzkB26nKZ
	ZPQzdaEChS19zDbZhskGRPx+wIdgl5cgOXks8Mo+E9b6DpiCa2gHvy3wfi5xziUh/N280/b88DO
	Zo7dFb2onWHW1r5Vwj10MZXeshKPBZ02ks7d5yqm6xQ==
X-Gm-Gg: AZFdTZfj0LOIKxtNLDj8MElrvT3DcfWveE3SV4LGifgZbQ7p3DODGOmE+MySoa+jQS0
	Y7kVvCGiqsog7+AYNoaR9wWip4XR+CvMYwt5wdbN6aU7eD2CnMC+L5S2H7I0KQmD5Rj1pdZ+/Vc
	Mo1ROqnye6JcWCqS7UTk+ZcsyUQIfRUuB58hmN06rV45yhQPAPutGiEmeg/U0KUxnyJufoe5jVj
	K7RWpeuLIdZiI/VWEPK2a4ONBD0dXHzSqzAM7EvTjjIMaw5Ti0IdcLOyySjmI9vWC5Y1sFPsDbG
	ZA6ny/8JY0GnUG9nkkArOaz0PB0/7ewbLvkIrZMSITnTXGWTbBskqbpWBVFxuwd8nAZ+Q1u55U6
	HrgUhegqQXYEJ94LDrBQlVsfV8g5TswI4/KrDlzQnmN4Z2y2p8Infx5G37r6kkKt/ghQw6+W5lN
	VzZ0dLtBcFTeNXwA==
X-Received: by 2002:a05:6402:249e:b0:6b7:8b02:726e with SMTP id
 4fb4d7f45d1cf-6c7c9ef6ff9mr1711795a12.18.1797341769335; Tue, 15 Dec 2026
 05:36:09 -0800 (PST)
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
 <20261211141119.1442608-6-vincent.guittot@linaro.org> <ayExeq9UAtv8jdDf@scheduler.schedules>
In-Reply-To: <ayExeq9UAtv8jdDf@scheduler.schedules>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:35:57 +0100
X-Gm-Features: Aa3M54pF1-5ATgT41EY8np-CJN3QqscH8kfwDAjAHjtFmZnn6VR163ZcVA33ssU
Message-ID: <CAKfTPtDtcNx2_teK9YWRk8E1j3w2KNjqNvU8iHDfoacYHeNg6A@mail.gmail.com>
Subject: Re: [PATCH 05/20 v4] sched/eevdf: Reset lag when waking up on idle cpu
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 13:48, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:03PM +0100, Vincent Guittot wrote:
> > When several tasks wake up simultaneously on an idle CPU but their prev
> > CPUs were not idle, their final vlag will depend on the enqueue ordering
> > as the first one will lose its lag but not the next ones.
> >
> > Reset the lag during the enqueue if no fair task has already been picked
> > and set as the running task.
> >
> > As a typical example:
> > - CPU0 is idle
> > - TA with vlag 0ms and TB with vlag 5ms wake up on CPU0 simultaneously.
> >
> > Depending which task grabs the lock 1st, the behavior will be different:
> >  - If TA is enqueued 1st, TB will be enqueued with a positive lag and will
> > be picked 1st.
> >  - If TB is enqueued 1st, it will lose its positive vlag and both TA and
> > TB will have 0 vlag when eevdf picks next task.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> > ---
> >  kernel/sched/fair.c | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index b0bfa5d98760..be48bca84081 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -939,12 +939,21 @@ static __always_inline
> >  void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> >  {
> >       struct sched_entity *se = &p->se;
> > +     struct rq *rq;
> >
> >       WARN_ON_ONCE(se->on_rq);
> >
> >       if (unlikely(se->vlag == 0))
> >               return;
> >
> > +     rq = rq_of(cfs_rq);
> > +
> > +     /* You can't claim any lag when waking on idle CPU */
> > +     if (rq->curr == rq->idle) {
> > +             se->vlag = 0;
> > +             return;
> > +     }
>
>
> Shouldn't we do this when there is no fair task in the rq? Instead of
> looking at this? Let's say we have only an RT task TB in CPU0 and TA is
> waking up there.
>
> In that case this is false, so we don't reset TA's lag. I think we
> should, no?

This change is really useful when there are more than one task wakes
up and is queued simultaneously. So for the 2nd fair taks being
enqueued after 1st task wakeup and enqueue but before sched switch
happens, there is a cfs task enqueued

>
> Ugh. I'm going to lose my mind missing too many things in my reviews in a
> row :-(.
>
>
> Thanks,
>
> Kayra
