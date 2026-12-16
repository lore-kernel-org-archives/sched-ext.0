Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461867;
	b=MaR4vyMGrzxn9IUEVPq0b78zxXSLGQsUqwo+wzeFLSO4/bYgHAajdQGtqoXHFckP6zOG
	 uYEDAJa3Sbl3NIZtzwnUZRlgdkfvwu/+unXAXorSMP5lbgbguys+9/Jo7CvhWdUE2ormn
	 5hMUOv+YLsP1mkA5QM2a8ylUfkGhW3BGuAAxjT0HE0WSO11+VLHXFJOCFjCGWDnIYzHLu
	 JAvLSF1Vf4IpyqkRw2QnXwbh72YIH71w96zk8UpGNZsAMGSfhQ7pIU63XWSHdLLWVeApv
	 bF3ti6FmSvPX/If3buBNDn1QAXcTsqXPR76g2Zlkkje0DrJfkHW+dK6xuhrJDx42ruw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=CaK6/oM6qyxIORWKxIaVL6sVdVP5Tx850SuLWZuC2jQ=;
	b=g94m8kq+NsA8cwZ5tcaBhHZWNfZmDF1pGuyvuHr7Hq0I5zpdq90pynQhTPYxXnIcLANO
	 3oWhM1nrzGOvQJGhVFa96NFmzhL+AxBD3EUXMQRgInWr4EJ9J+3NMWrJlF4saZwbP3pvT
	 qHjzf0KL3m/xjkYaPB+BUHyZtNsagG1k9Rzz9hfsr2tg5GizAh975A0lAmQwWC97k3SS0
	 /uhBN+Qa/4WoTl4FFypoeLpokHOSsprQlJ9RiseUwFWx28QdVm4KPr3SCQLme1T/EjkEA
	 cw3UembtCGfQLAyU5mVuJDxFoR7Sc4Qxe9ATVdOm/B8PZg6teYpaPsq42yRX1kfqWow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2Vr3BzJ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA67606A321
	for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 22:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA67606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2Vr3BzJ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so191275e9.3
        for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 14:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797461866; x=1798066666; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CaK6/oM6qyxIORWKxIaVL6sVdVP5Tx850SuLWZuC2jQ=;
        b=d2Vr3BzJBrvBbmlQFM4Cv8S4cbhrlosR/Wjjr12YYuKncqAQUPVwkfYMaiY3YE9/Ai
         ooROgIzcR5qEpzdfkW2pfI8/7CxpNiPYMlfbdCtf1yM/EcbydhvHN+JwH4bKlhr1/hAb
         UXIzOlu4slD79yOLjgwWjpWKqTnVs2hOowiLfdfyZOjLRFnlJKsaNsUOhoMgmqEaA/Gl
         O9Dom4AWWFTwO3UMnJjX/HJlRNpN8y+o0h33BdQEtqiRl5mqEVliG1pO6T9E9ORk6FAX
         WYQEuWnOJxnkbDlXw1QuW0GBrdoHb635Za+jtAmsXmTKzG45tYJ7WOfAHOmvV5DoR0XL
         We3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461866; x=1798066666;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CaK6/oM6qyxIORWKxIaVL6sVdVP5Tx850SuLWZuC2jQ=;
        b=LwNLhy87hq0s9dfLqIGdC9xoZc11qDdlagRjHDlJ/44tjmosb3bAPHONaOJd7L86Ty
         LE9fkmMmECE2GJ9pxgAmUnYBXeCIcEZcu/6t//+/e3oEV2xFVHXfHfMsTj/kOUyoIwRr
         bCN9iMA2lTeHuUOYKhVYOkJbAQ+S4/jkHhX1KiUYWSDzlIQD3d9AwPrDyeuZ4B1BtvH5
         Wxw3u9rdPoGVAoQh+iaXPuh91kX7652iSaBW484MOulA59pBUsjDmu3fMM+meTdm134w
         ni5KfyRTeZPJNL7GcFcJ26vBd2h1LT6wDowERmNGeHzArw9Od5n8630R9LRHz5xdUVrB
         3vFg==
X-Forwarded-Encrypted: i=1; AL+hErFF0MxjHkhyTT7REZgF39G9OvG+7AAcJ4p+ycbFB2IDDE362haWauMD3qbO9bSiaQUNmB6XEySs2xk=@lists.linux.dev
X-Gm-Message-State: AB4q+uH7cZnczPs8QccDBOqqYz3rO4iAXCeaTs8hQYH2QTm+uK5c8J8J
	U8repnf2jO7Mdio6R+HORqZCrgZHr3AH+ssry+Rm5AnemAvCI7aeBee/
X-Gm-Gg: AZFdTZdNqu4WYbSrTa1rBN+DJF5+rfmgVDbJe2fufe7gBmsUmCod2ge6n4NjfXCDPoM
	n4Aa1JtP0U3LR4usGS2Jb8HxvCFLJ1x8RTPq7Js8b/vIPL/17DaxZDsCXRC7uNBKcB/p5iBmsKC
	XObYBLD0Da0Tzj3HI+HYFvFowZTf5MAu7m8hI3DwKabRpHIdq5ZtbniI1GPMBVs/xiqgPHavX+e
	80ntUGzQeYO1s/8c601t2S2hJKB/uE54SOMFzq8P/Yo2tqvO68roJhYDv+ZtNXQu8n1f7wudUUO
	QWhMW6K3RZ1UKKnvrIPoFbcEjmb3bOg/rMLgK5CMQ7nqhKoXWtv2IMhXtAS4orwa3CMpv72bxL6
	x0RZZdi1fBC+Qg7MRzAcwNwgd97+2G/27FyzpWdFCcA5MQCDdIW1/KMf7xP2DHR1I7m/FNmYpm5
	MekdzqkDCRDP9o5mVS6AhUHzwFM8pBsOxtaSQUFjEpofpVcg19Vp92lYEUGNeHFWhMJdnpO1m15
	flZE3vnKvm8Rjv17YbOUuVHp+89kH53YKe8pEtGPMPjAGHcDVGrEpG+NiimZDEsoqmOsMdE54HA
	glEJjT1YqOCfWxrEqq35UFMOR9ywbRcJYSiQ4r5ri4lgTc1ZM1hT9W+B/hdZt6ejDRhHNQ85g/A
	AOg==
X-Received: by 2002:a05:600c:c096:b0:4bd:9169:cfd4 with SMTP id 5b1f17b1804b1-4bd92bfdae0mr63997265e9.0.1797461865615;
        Wed, 16 Dec 2026 14:57:45 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm192422875e9.15.2026.12.16.14.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:57:45 -0800 (PST)
Date: Thu, 17 Dec 2026 01:57:41 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: zhidao su <soolaugust@gmail.com>, 
	Peter Zijlstra <peterz@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>, mingo@redhat.com, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayKdfqM1CY_RKCeT@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
 <20261215103723.GA1925483@noisy.programming.kicks-ass.net>
 <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
 <ayFGYs8LuRNTorAg@scheduler.schedules>
 <179734668668.2168950.11576230504418038432@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
 <ayKY7iNsNdyvJZuC@vingu-cube>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayKY7iNsNdyvJZuC@vingu-cube>

On Wed, Dec 16, 2026 at 02:58:06PM +0100, Vincent Guittot wrote:
> Le mardi 15 déc. 2026 à 22:58:06 (+0800), zhidao su a écrit :
> > > FWIW, looking at DEQUEUE_SAVE alone is not enough as Prateek said
> > > earlier in one of the versions. Class changes use it too. And in that
> > > case we need to really increase it.
> > 
> > Agreed, DEQUEUE_SAVE alone is too broad. I re-tested with the condition
> > 
> >   if (!rq->nr_running && (!(flags & DEQUEUE_SAVE) ||
> >                           (flags & DEQUEUE_CLASS)))
> > 
> > on the v4 series:
> > 
> > - setpriority() on the only runnable task (flags=0xa, DEQUEUE_SAVE|
> >   DEQUEUE_NOCLOCK): no idle_seq bump; the sleeping pr/ttyS0 task kept
> >   vlag=19612 (seq=0, idle_seq=0) across its wakeups.
> > - a fair->RT class change via sched_setscheduler() (flags=0x4e,
> >   includes DEQUEUE_CLASS): idle_seq bumped, then sleeping tasks lost
> >   their lag via reason=seq, as expected for a real class leave.
> > 
> > I also checked the other DEQUEUE_SAVE users: a cgroup group move
> > (flags=0xe, DEQUEUE_SAVE|DEQUEUE_MOVE|DEQUEUE_NOCLOCK) did not bump
> > idle_seq; affinity migration and CPU hotplug use the same initial
> > DEQUEUE_SAVE, and the actual move uses DEQUEUE_NOCLOCK, where the
> > migration stopper keeps rq->nr_running > 0, so no bump happened either
> > way (a pre-existing limitation, not caused by this condition).
> > 
> > I might be missing another flag or path that should count as the fair
> > queue going idle (DEQUEUE_MOVE, hotplug?), but "skip DEQUEUE_SAVE
> > unless DEQUEUE_CLASS" seems to separate the two cases. Is that the
> > right direction, or is there a better way to tell a transient same-task
> > dequeue from a class-leave dequeue?
> 
> After some tests and more thought, I came to the below which:
> - use a ENQUEUE_THROTTLE flag to skip clear_entity_loacl_lag including patch 5

Yup. I had something like that in mind. We already have
DEQUEUE_THROTTLE, now it has a brother.

> - move back to cfs_rq->h_nr_queued because as Peter said, lag is about fair
>   tasks competition
> - used with !(flasg & DEQUEUE_SAVE) || flags & DEQUEUE_CLASS to not increase
>   idle_seq during sched_change except when switching to another class
> 
> lag of throttled task are somewhat maintained. I say somewhat because the last
> task to be throttled will have a null lag when it is also the last enqueued
> task and lag of others throttled task are not forzen but computed when 
> dequeued. This mainly means that the 1st task to be dequeued has its *real* lag
> whereas others' lag are computed without the already dequeued tasks

Hm..

Let's say we have TA, TB and TC. That is by order their vruntimes are:
5, 8, 2. And their weights are the same. Now the V equals to 5.
So the lags are again, in order 0, -3, and 3.

Well if we dequeue them by this order TA's lag stays 0, TB's lag stays
-3. But TC's lag is 0. We will take the weight as 1 for all of the
tasks.

So if we look to here and stop this looks like nonsense. But I think
it's not. So we'll not.

So now, because we add the newly added tasks to the front of the list we
have a list like:

  TC<->TB<->TA

Where TC is the first task.

Now tg_unthrottle_up() uses this list (NOTE: Kind of not, but kind of yes too)

Then we start calling enqueue_task_fair() for them.

So TC enters with the lag of 0. So it's vruntime is 0. Then TB comes.
It's first computed lag is -6, but after we put it in place V equals to
3 and lag of TB is -3. Then TA comes, and it's lag just stays 0.

So now the real lags are:

TA = 0, TB = -3 and TC = 3. It is the same as above.

So, am I missing something? Which is a good possibility, I'm writing
this in 1 AM.

BTW, I'll test this all later. I would like to do right now but,
my eyeballs are about to fall off. So I thought I'll just send this part for
now.


Thanks!

Kayra
