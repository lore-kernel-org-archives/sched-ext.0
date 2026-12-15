Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342799;
	b=c/V58ZiLXrZv0tHEwIvcjIfLC2w1miI9AxQIgK/eeDdcTBtuWzw5I8t8Qm8yvAUfd7A2
	 U4pHAJ8xnpV7oxBN90f9Qnu5xEBrvqyVhPLJ472WD4Xw1NAcf8gaHft/3NIyEcNeGzrxr
	 SlPMp429iClRLKkWseyrTLjXeolQqW2jTepsFUBMMYhE3ybiPNjiB+lX740XE6yhOTObH
	 MzOLbVBoR/PBhxABmRqqo69JPeoz9cutyvPaiv66IHIkYTg8CM0jFUdpADmid6jM8TuXM
	 Ys26uz6LWbCZJiAStuP2sdIUV6dEWsZn1HK3QmS86cOeoUJmR1N91G2VxudD3kd9aRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1kYUAWnshClPpdNfI9myyRnyqqr+707mceoz33VflcE=;
	b=aCkpZZ0GnuGYzRKsg1DgG+b2C0u1S4JFLUSIJ3kC3ch3q/++gETqDjz1WDFJEyaB2kEc
	 1QjK6iQEXL42UZ3RZODf54psyozbAkYMBIcdXz8CbHdfg+Ta410TrF6Mk2Vu70jDXM+Gi
	 YCfBM6RqoYxKsvBZKkJnb7oFxvdjdaAcDVs1gHSy/uzWP3E+Xgj+UG97bpWKWk7KtIjIS
	 tPNbuRDzlsANaXyGFOoas6WBmgDcqBfS/m6ZHDP2E/iSfVAv5Hzqt0I60mlGsupcu9+ID
	 lrDwPwypOzfDK0rFPUq5kZn+8eAT2orkJhvfp/5vHhvJjd57FO/bQRLmPdvdahDg8RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuPAn4vA;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AC0606A334
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 13:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AC0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuPAn4vA
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48df160bb9cso37119f8f.1
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 05:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342797; x=1797947597; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1kYUAWnshClPpdNfI9myyRnyqqr+707mceoz33VflcE=;
        b=SuPAn4vA1mKZbCHTKIcIiWKkuFurre/X5zeUZ2BXl0G/K23e2KPAsiPpwhi69GwDWu
         F+sVU9At4qXyKX+bB8cp0Bpvtve/SM4l85XjolAg4i7mfrpzyaJCL/AnJLRA4QGgnB8x
         nLyzryn8DcjYyFqiG75A0DIzan67UYQ9qJRcw3j85h86nRah5K8uz+F/xLa9W77KjY6l
         CGfuffvEHt+FW+VV4qV0p3YEREgWY3ZLWxPu77a/xTX45IcnU3Oy9YXGpqGJmRZnl0oC
         tGlC1IDmTKNuLnwk3/htUS9Yrr+K4rVOJ+AInMXsEnmkrZWsiJvuKji0wAMxPooA4w49
         UA9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342797; x=1797947597;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1kYUAWnshClPpdNfI9myyRnyqqr+707mceoz33VflcE=;
        b=b2UmpYD/6+c3hsrhnparpUAKxW07BUMLsLX5npWNSH/VUuLB+iesxwN2NOtk0uli3M
         TDvtsQhnQyanQx/NT92Qq4ogs4lXu6ux0AC098oQzItHlbw17fJNdDNrHiJ4DxE9WeSs
         f5vqzppuIO8WPZlqcd9NZAmOFAZ29PVttBsrT/piEhAN8Mzae8vf+5ZK/lbWdWX9LGOd
         URYTiJlKMmZPOHOz7lDeJLDONLQimdxaSIBw2X1dj4I8EPmumWfzrZAzooR5y8Ou1BQD
         N98dQWH12m6j8gTgNYNtMpk2dD7Je3XwxNgayy+WJ0xGjnWcLtV2Ky5Nm7tU3akR9H9w
         O++Q==
X-Forwarded-Encrypted: i=1; AL+hErEwdd4W5Rexx9x/FKSmm1jHNQ4Th5i/6LMBLjjd2cK1BN1qZhQYJxIneonbvH8vsOgShcXIz1hlIJI=@lists.linux.dev
X-Gm-Message-State: AB4q+uG4Eza3XRuYxM8aEg05bj3/QgodgET6Qr4FY/aYAfHL+KurvWC8
	80SgDZKS/iLVAG1p5ow0dr/Wl7QrsyYV1/XPQfZx1Y6z0DVEMMTMx39j
X-Gm-Gg: AZFdTZet3F9ILs5eToRxA083AExF37m1/k5VSXNmIWj92jzJcFx4lIB2lHI5h2+A2+g
	xpT5taGbTAusvW/xoOUkyH0x+Q6rIQS3dAFsxVqVTMDcgzl5gC+ggLv9oqIqCxWNBTrrFLFsMsg
	EVm74Dz3Y2TfLVg2dxhRqQt7AEPcguax1t2jh4Upz7aqW9aIt9smp1WHNK5clz+ACrcedPuKpWx
	lQbUuao0wF138w8gXGwy2gY7QHPkyP42lGd+WCYgJqZegOkICvctsFWVwU3YuMt6vqJgPHYgdac
	KJjDLOPUfLWG13UnMg4SHLGXbWHiRn04hTdRcBX4gmSHAFg5OeTVxCaSch1H3rnfbLy4shHHRjR
	dABGccfT/0JX7FFBsTwZ226078INo+i2YiTORr6p/qwGXbUt+eLR0/u1bzAkp0HcaQuKwRObsxk
	hRnTLElZSh9MF5+978fCWLehHG01MsAdroYzmcUyqdk1Pylyr2LzRFsw/oz37ikfYH0rYuLfm3N
	KLqNd1bqJHMifgUTWZdvdNW920vm+WfnFxFRaRyz8wfLywxfk9B4dPdpSgISuAovJ+66YdCE1+H
	HIimAfyJ6JIcTc41WHsJoUXZ8ACmUP6EAiYXUgCmYOPJE8TxCJvNOEQky0BNfu19JHK8+Fs8WSD
	EoA==
X-Received: by 2002:a05:6000:40c8:b0:48d:f4e6:7b2 with SMTP id ffacd0b85a97d-4e9242b43c1mr3706110f8f.3.1797342797172;
        Tue, 15 Dec 2026 05:53:17 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429a11sm4055628f8f.18.2026.12.15.05.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:53:16 -0800 (PST)
Date: Tue, 15 Dec 2026 16:53:13 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 05/20 v4] sched/eevdf: Reset lag when waking up on idle
 cpu
Message-ID: <ayFCvPLyIojWh8wi@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-6-vincent.guittot@linaro.org>
 <ayExeq9UAtv8jdDf@scheduler.schedules>
 <CAKfTPtDtcNx2_teK9YWRk8E1j3w2KNjqNvU8iHDfoacYHeNg6A@mail.gmail.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAKfTPtDtcNx2_teK9YWRk8E1j3w2KNjqNvU8iHDfoacYHeNg6A@mail.gmail.com>

On Tue, Dec 15, 2026 at 02:35:57PM +0100, Vincent Guittot wrote:
> On Tue, 15 Dec 2026 at 13:48, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
> >
> > On Fri, Dec 11, 2026 at 03:11:03PM +0100, Vincent Guittot wrote:
> > > When several tasks wake up simultaneously on an idle CPU but their prev
> > > CPUs were not idle, their final vlag will depend on the enqueue ordering
> > > as the first one will lose its lag but not the next ones.
> > >
> > > Reset the lag during the enqueue if no fair task has already been picked
> > > and set as the running task.
> > >
> > > As a typical example:
> > > - CPU0 is idle
> > > - TA with vlag 0ms and TB with vlag 5ms wake up on CPU0 simultaneously.
> > >
> > > Depending which task grabs the lock 1st, the behavior will be different:
> > >  - If TA is enqueued 1st, TB will be enqueued with a positive lag and will
> > > be picked 1st.
> > >  - If TB is enqueued 1st, it will lose its positive vlag and both TA and
> > > TB will have 0 vlag when eevdf picks next task.
> > >
> > > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > > Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> > > ---
> > >  kernel/sched/fair.c | 9 +++++++++
> > >  1 file changed, 9 insertions(+)
> > >
> > > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > > index b0bfa5d98760..be48bca84081 100644
> > > --- a/kernel/sched/fair.c
> > > +++ b/kernel/sched/fair.c
> > > @@ -939,12 +939,21 @@ static __always_inline
> > >  void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> > >  {
> > >       struct sched_entity *se = &p->se;
> > > +     struct rq *rq;
> > >
> > >       WARN_ON_ONCE(se->on_rq);
> > >
> > >       if (unlikely(se->vlag == 0))
> > >               return;
> > >
> > > +     rq = rq_of(cfs_rq);
> > > +
> > > +     /* You can't claim any lag when waking on idle CPU */
> > > +     if (rq->curr == rq->idle) {
> > > +             se->vlag = 0;
> > > +             return;
> > > +     }
> >
> >
> > Shouldn't we do this when there is no fair task in the rq? Instead of
> > looking at this? Let's say we have only an RT task TB in CPU0 and TA is
> > waking up there.
> >
> > In that case this is false, so we don't reset TA's lag. I think we
> > should, no?
> 
> This change is really useful when there are more than one task wakes
> up and is queued simultaneously. So for the 2nd fair taks being
> enqueued after 1st task wakeup and enqueue but before sched switch
> happens, there is a cfs task enqueued
> 

I didn't mean to really look if there is no fair task in the rq. If we
really look at that your case comes back. English is annoying.

Although, in any case I still find not resetting the lag in above case
wrong.


Thanks,

Kayra
