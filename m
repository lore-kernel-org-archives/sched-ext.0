Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259473;
	b=Ry0LKC/jMV4j94zscpKsLrQb8duzdDepEwCYEcRQWQMdNJUQT1MS7x/sIbTLo3+mnB1d
	 +PL5xj40/eHwSN0jVZF4FXD0DM2zOPiQd1qGbJxyY89+UPiyqHk+wsGuMmppcsO3ORs8D
	 ASLIFBioyOkMgzlTGmDwcoK3Ve97EXvjcSfekVpp32693bkPJmgTvRiK7kYrjzbm6pQmL
	 0hCc7tx9MFQ2ug+Y7+YoeHXH8dhCV2B1xwe4c78mT6eq+m50sRB8d3Saux37ONMl51N5w
	 8Hk1CzPen4j8V1KjOy0FfeCi3MvGb+2RX2LyyKS6nPnMePnR7Ga04IIpNUf+gzgSyUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FQwJFCHykX5i1mt+zkYfj14+GlD6ZsD3M/36/G46Veo=;
	b=mHcHrcazD0OH5QNttmRCyXpMNR6RM5GkLcd30WoD9MAyeAvOAkuSgBk44KhDslnOiRyb
	 5YgzhMGMniRmHrZTQ9RlDNBsVr6NEOueSTUXEqZ68pb9HSkXGG33ZY0gBvXxUlG5pncpL
	 hpGWzgo92H4u7Pgb2jpdM6H1clx5B0+G6GLpp7XBhm57CucbVaUr3EEIbytFfTRV7eJj/
	 xVsXfg24yIZ2+Fc8DGd1HOXQE4uIR/kcQIb8YxlYQ3WLVVSZ0rLJCedouWm8YnDQN6gd/
	 +OreYpf3UenpozZ4Y953GRthyf6ZUieX4Tr5AZUekce3u/H11EHBmTOSzd/u9+puppg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P9fCTfMn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D80606A681
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 14:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D80606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P9fCTfMn
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso3912212a12.3
        for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 06:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259471; cv=none;
        d=google.com; s=arc-20260327;
        b=V+AVpJ7bC6XIy0xP1FCf1LAtg2222gy+gAZ9o1Y+DQBRDHwKQiJkIMHyI0MMM56SLG
         TFdh6LOHRBSrpbL7AhK9p/TI8SbYmiYlUnOo3/T/1S5j+xu5ggEQEJRx7CRAYKdoFPfk
         Lo/mflrMBRzq5QUQHk9k1Js5R+8gC2BJ2qy7IzBp/IHz50ptINfz7kW8c8q/MlMRy636
         VbHu6JeAH+Q6HXkVwhSWcg01yJAiEdIEbWtvJns1Ep5qgO6L8XDHthsfs3dAWN9VDy3K
         v5xegpsy8Tzmmzsqu5t5L/CQA+Xib+PntqGAuWVOBeIc7TfzSliiHbtOESgcLBnNhYVK
         X5TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FQwJFCHykX5i1mt+zkYfj14+GlD6ZsD3M/36/G46Veo=;
        fh=xOrLNOKuSo60L4NunD1R/7804hqkgAIS+9/pQyJhbt8=;
        b=YaLXxjECxEnzpl4Hu9pV2WojzGoyoqBUqEKAZwEAsC5fi0seS+ROP5qyDDmIfnFCTZ
         dlYdnpFhqMcRoQQCFRniPsisT6l296AZLR0kV0WgK+dDIfKSffoIQmruPmPEcxY5+WAO
         4jlHJjVosTUG3XK5zboIfYlL+9aSyTzgSeuR8klfkQgKdTg++HDToowq3gUxJ7kBSVzH
         Dx0vPYLQpDK1fLojQVA7nynIUn6Kn82G6LhG8vsBljcMqMx+wOn4sOlBzqCIzyl5f+Zr
         6Cy5Ec0uUVinl7RWgN33UE8k7dHMY/3ZRIhqW+e5uDcNp/+h7P6wYQxlqVSqyqANjzQq
         XbZw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797259471; x=1797864271; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQwJFCHykX5i1mt+zkYfj14+GlD6ZsD3M/36/G46Veo=;
        b=P9fCTfMnXSOvfkI3/ACOoRmYkUzaBAdcOBYg5ZmNpaf06b1q/xplTfrc2wIGaUSwcy
         136dQrihcw0dU1+Y3Qg6eakBOXBtnL6rXTOUBEXIJDH1lAeTJwR1goWXYP09G1b5DzZL
         q+T7S6ZVKpQsJeERcdNPXoNitYb1xBfArzNBhGHAr7gokl9q9nkyLeYO3xaWUoZyzLD3
         7TWyw61VIqwn0GHlDSdqZzN2pm+aYzwnIvhrmzUnKAHNPAcBWrbMncIaq5592WNSE8pz
         haHOudt7aA3vrHkoCxU9gE6B1ouWrOhpvkN1efm/3+c2l+70+Rjo1C2WIHBx6NY/G5+h
         0lOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259471; x=1797864271;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FQwJFCHykX5i1mt+zkYfj14+GlD6ZsD3M/36/G46Veo=;
        b=RTqlq/L/75J1yLsvzfO7AQJ5zlTKGX1roiov4YxmL77aiiSL7QMicwpDs3K8mlO2k3
         dn/55RG+6FmwRoMwUV3d+ny7EMNhYZBqGwdWzWU+yxZHtWvpHiJGtM+ePrxlkawm7Ep0
         xilMJa4kuP8XCxJ2S1GURbhSNY1KY8OCKwn6qw9hlMw25pTl4ffU3rIFuAadTwGE+6XN
         6Jm0gVV4+428VQXR2UgbLPtXy1fh2oaCCDnr0flS6xgc9GRE8gqdPJjlf1yHAcqe6wW+
         TIIGjgVl525vwfi7b1hyj/v/SBKVhHrA3Sp2rByZ3ZZMkhd2AP4xFRibkV1HCPiuaYPN
         f4vA==
X-Forwarded-Encrypted: i=1; AL+hErF9fz9mzVARhlvlu0g9Mlcgi7ZtaAQ8nNUOEFAUmEfrdxHqoiuew/wdA4txP4P5viFYOfPbg6VFlCw=@lists.linux.dev
X-Gm-Message-State: AB4q+uEN8vwQE8SHEtV1QyIMscHoTdjuoBkV15UZKc5Q/FNAWdre/c0M
	TBCc12ybt1bYmEuM4KlfGXPhX8y5L2kyNhpBcPxAY/k3POPx5BMhp7Q/AtgbtSSs5HmX8Es8QKU
	8brWKoD8QFPeRJYSWoy4oQbhOdiD3arMZVAwpyOPiSg==
X-Gm-Gg: AZFdTZeWImoTi0NpVCRgg2r6xDNM28sBUbsUe6Hful+5w2t2/AAa+sZaizb8ejTTjti
	ybSeBqm4t9UHUQ7Y35Q0X5jI/VFWSTl8lPnTWMCt1SYqnPIw39AR0qgD2nOSGRmulzQtaLaHj0y
	vVQZ2yC+UILl+epBDq1gOSsk5aj1HTOUMJXfApUh/qotC6ZvpzpUPdkSUFUNBNHWs9+BAjf+bW+
	XI5u4rubQ+xmlAdg5BSG0B8JuFd1c1242FxeMLY18bFwSTbNCMvn+GYe5/wcoDRwFaw5bPHlD21
	+5AkMN5eBiXCv2P92kFu8VicwF1CQV2vLxSKwuCYkD/63Q5Qq+KXdUYFrL03aaJPTBiHKKENrA5
	w45KtChvitJdxI2jNH63lS745gplhJ63raYohknE9i3OseWkrwPj9WKhdDblqowm5l5kQrcxMdg
	KiBZ1UA1a5++vJDaw=
X-Received: by 2002:a05:6402:a6c4:20b0:6bc:ba10:5130 with SMTP id
 4fb4d7f45d1cf-6c36d401179mr2532642a12.39.1797259471476; Mon, 14 Dec 2026
 06:44:31 -0800 (PST)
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
 <20261211141119.1442608-2-vincent.guittot@linaro.org> <ax1iOMho4R5xnBeW@scheduler.schedules>
 <ax66W5CFWDkNcVSA@scheduler.schedules>
In-Reply-To: <ax66W5CFWDkNcVSA@scheduler.schedules>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:44:18 +0100
X-Gm-Features: Aa3M54o-slcGhgrNywKgOMbcrv4ZkV4Bcymt8LYDZMe545DeX9PBuG1Vk36e9Pc
Message-ID: <CAKfTPtACNNpmqH0fyJ-rC7Hqk1QqqhDOUWNRdWfX5e3-b=TfSg@mail.gmail.com>
Subject: Re: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when migrated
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

On Sun, 13 Dec 2026 at 17:05, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
>
> On Sat, Dec 12, 2026 at 06:22:22PM +0300, Kayra Cizmeci wrote:
> > Hi Vincent,
> >
> > On Fri, Dec 11, 2026 at 03:10:59PM +0100, Vincent Guittot wrote:
> > > Make sure that se->exec_start is always cleared when task migrates even
> > > when migrating on a throttled cfs.
> > >
> > > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> >
> >
> > Well this needs a Fixes tag, no?
> >
> > I already told this at the old version, here:
> > https://lore.kernel.org/all/awAajVOu5t80Z0QM@scheduler.schedules/
> >
> >
> > > ---
> > >  kernel/sched/fair.c | 8 ++++----
> > >  1 file changed, 4 insertions(+), 4 deletions(-)
> > >
> > > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > > index ea90e0c3d0ce..f36aa3f31ddf 100644
> > > --- a/kernel/sched/fair.c
> > > +++ b/kernel/sched/fair.c
> > > @@ -6589,10 +6589,6 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
> > >
> > >     account_entity_enqueue(cfs_rq, se);
> > >
> > > -   /* Entity has migrated, no longer consider this task hot */
> > > -   if (flags & ENQUEUE_MIGRATED)
> > > -           se->exec_start = 0;
> > > -
> > >     check_schedstat_required();
> > >     update_stats_enqueue_fair(cfs_rq, se, flags);
> > >     se->on_rq = 1;
> > > @@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> > >     unsigned long weight;
> > >     bool curr;
> > >
> > > +   /* Always clear exec_start when task migrated even for throttled one */
> > > +   if (flags & ENQUEUE_MIGRATED)
> > > +           se->exec_start = 0;
> > > +
> > >     if (task_is_throttled(p) && enqueue_throttled_task(p))
> > >             return;
> > >
> > > --
> > > 2.53.0
> > >
> >
> > Yeah. Well something like this happens:
> >
> > We have TA on CPU0 that is restricted to only CPU0 and CPU1. And we have
> > TB in CPU1. They are in the same cgroup.
> >
> > Both TA and TB get throttled and then we pin TA to CPU1. So now TA is
> > throtteld, and it's going to CPU1 which is again, throttled for it's
> > cgroup.
> >
> > So we enter the fast path in enqueue_task_fair() and leave without
> > resetting exec_start.
> >
> > So later when TA gets unthrottled and unpinned we have a window. From
> > the point that it got unthrottled to the point that it gets picked again
> > and works.
> >
> > And if in that window, we try to migrate TA task_hot() could read the
> > old and wrong exec_start for TA, resulting in bad 'n wrong results for
> > it.
> >
> > I was normally going to test this, but I have a fever. So, I'll just
> > trust my reading skills. And test later if I can...
> >
> > Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> >
> >
>
>
> Yeah well, my fever finally went down today. So
> I ran the tests for the above scenario. To make it happen more often,
> I changed TB's class to RT after TA moves to its CPU.
> So that TA doesn't work. And exec_start stays untouched
> *most* of the time.
>
> I added 2 traces. One of them to the end of task_hot() and the other
> one in the early return at enqueue_task_fair().
>
> So. In my base TA's exec_start never got reset or overwritten. To the point
> from enqueue_task_fair() to task_hot()'s end. In any of my runs.
>
> While with the patch, well. It got reset.
>
>
> Tested-by: Kayra Cizmeci <kayracizmeci@gmail.com>

Thanks for the test

>
>
> Thanks,
>
> Kayra
