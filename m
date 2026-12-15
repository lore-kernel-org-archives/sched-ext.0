Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322134;
	b=GaMJA8YcnP/8/XhdFBFwaDyH77wXmqtdKEuVTg+G1zcufq/SataqUYOXOpBjdPz9zcr9
	 ZUgg0PhRzT1a79awTxjf0CFOCHQpcU1Vu4dkCt3VloezpkQOHB74Woc3sD2CFV0i3631l
	 OIioxbPOOo5LhD3MbbF6TElibJwO25KCzmkNCymyEBVMzRX1j90C1pZNdnR8bg3tt02gH
	 LHAk84fKn3vlVo2Y5SvtSFXQiXJnvHaqIGV7u7dBkC6zbol0jhkII6alkEBu9FEXWLSPJ
	 CzIj9v92hP3s8qzlQDYtHzaGByKbkTaCHRUVWpV2RQ8OY/Y8nEt+F/5jWlpKUPZlSng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PCqVdpZlX8HiF6zrUhqVIPt7wP37KvwLkxi5es116vM=;
	b=YQzPWVh47jiOg/6pBG9RzFC8xqz57d7dKfE2Abqtslq3vvL0vim9AjKX/7iOcAqvThQu
	 SPgQ20vE8qsNP5hCZNaeQ8TJqQge3ykqSc0VYGr0jsIUWMkEUTc0QTNLP/QPBPAh7+6Ux
	 S3PE9IXQxtX9VHIWtuuJe/ktPWcJYqnjEiHWtjKwOWEhaG1R7Wd6X9ncjHg+pGzuQGIMP
	 cRWZBpvVttWYAWPfWjqIueM50UYQFrKcdQHwWuxW2GC0Ifdtck3fav+o2aNGbhSHbsJ/h
	 yq2W/EWHG/Cy5F83BdyNa5q2y0kGXWO6MZ2qGXbIJiBujl5hXzjd5BiJv4MyBo1MpRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GzEJ8iUw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBBC606A322
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 08:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BBBC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GzEJ8iUw
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so436676a12.0
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 00:08:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322133; cv=none;
        d=google.com; s=arc-20260327;
        b=FTdgKE/Tv+rLuNgfxKL6brKnW8LbOWUv7ZPgm5RgFCcu/d4uUJ+0/8/ZQ8rySlzeqc
         PDtwQpwuFSkUd8RWDbWeFE2yhSbeaHcMXlC+wEBOLWb5NLgiCMAiAVDkKUAtJ5k9LvuJ
         ekZLgml+vHcUAl3mwgIVI2x0R2gJUL7tHHBZUPxpgoWd3jvht6Xpl9SRTEkTVS3sAC47
         qkWJ1f9xwFLvzdLrHfDbYhZ+AG5oAevY3sSBAZ8HRqpi6YAhEvRxE2OfSAjLVrZ15uYz
         BtWVQDjsxYJ9crudCKbSIUIuxY7x57Hv15G4PbNSWlSD79GKydcqwzlkdCR2bwumI2xL
         HaCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PCqVdpZlX8HiF6zrUhqVIPt7wP37KvwLkxi5es116vM=;
        fh=5DWPVFqOPxFZ/w50E9aYYmLGyHva8MREy1oAeXzIH8s=;
        b=LziyBJTvCX2gajml5PBMQeS0WrCdHLXqL/7GiUZ6KxWR+4D3nbjZZWftT+kdovDgtt
         opwVNJ6ly2cUsa/VLqo0K25eE/FXFkuJ/YWvJEMRQvfoaQJQkHhUrd65oIJAGj8yl0ki
         Es6rVHwbJXYSo53PeRN9394BxbFUmwuqtI9NgDcxaZ+AvKUv8CCDkJg8OEKn602eRIZN
         6rZ9D9UMMuo+lVf8O9Q0RC6/KEgfu3GRufYpE2YFQGTviLVV/nd433S0NBTph2nlvr+8
         LvGu7uiee7+qcUS8WJFsygVrRvGIqrCGmb+1f1vs6f0+ZwrTcfnS2d4Ia/9//+Aa8oQ7
         K5yg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797322133; x=1797926933; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PCqVdpZlX8HiF6zrUhqVIPt7wP37KvwLkxi5es116vM=;
        b=GzEJ8iUwBA3tf3cuqDb6XCu8Oaafu4ewX6bDMV/HvMU15XlDxX0v0NlsaFCsD+6nDa
         Yka/0NXiXKDVN3mDxrWMOTI2vnU/rcOcDhypQljGELxTpTy5IB/SiaFaHdCkGzPBWFzP
         9kTAK127JgKmQuvWkKXEv2ut9lodFS1NcfWRH0EtU3iYZaqv4ME8OMesAWDmSnGGUoDi
         W6+Le2LDrqUtViLoVlatgcewU8On95TqVkIkArURu7apV0SCw2D7ygaePzUmFD3sqCmq
         7nFNrhAkvqUByd+nCAZ1PnqhoBRw5l3GOIT7Jt0hfGDoKX2Asl+zZF1+mPhSvqrgXGMS
         AO7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322133; x=1797926933;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PCqVdpZlX8HiF6zrUhqVIPt7wP37KvwLkxi5es116vM=;
        b=eJfdO1afYqriiJpGw/2PxxNytW6jslT7sDv+FrUf9MvfYBmkLdM1hzKoPGYKQDZxzB
         VEh5nOruO3lWFRyl2MIg4RSk8Bzgi0ZSGlEuGoTCHOara13Kuqru114k0jA6xLUyPfya
         8vW7LTj6bdMO1LbK2dXyzTscz1DP2BCPBx1laP0RWEmEkzY9Nf4hcGRqkAQyxiYOlbfa
         CksWY4GtTYpbwD14D18CsC67fE9CMael1XYRAkg8ROyjZPcr4Qoy6vcNKv3h7vbV2ayG
         f4OjE2gTkQYcfkgbHYye5W4muXXZ7YAR/81OtTQFDTOSn9vvhD4eYzkB0kuKDeTAfgyp
         K0xA==
X-Forwarded-Encrypted: i=1; AL+hErFy45iQCS8BOIFUlJyzE/oi4fln7ko5be4T+cLnxHPzPgPbXONy/O1VIbJp5VrdKhi+DaQS2y3tm7g=@lists.linux.dev
X-Gm-Message-State: AB4q+uHfy99lrLZVQAjy2LjKyX6TmWClzSLC1TcRIw3jBzQ2EyKPxORq
	+TwOxnLacdvu6sxLwALV5aBAF6F/mHDt/hqpVH0C800ptWIBGVZ3HpT6D9dBgPSz/7ORC3UtGGw
	XjA5Y4ErOSR4JpghArWe54P88PUmtO5PGWc6OkmLyRQ==
X-Gm-Gg: AZFdTZeYd2Zi/9z0z/dcDdoTqNQyLlV0bTBsc5YRInSL/KMOxoZVD6SSS7C6H+OlpyZ
	r33yRQP4k332dIOlsQB9MELdBWbDzhxmWmgV4DcBI33h2fzYafLfc68hL+kWA6D6/iX2DcnSavE
	An3RVIUTWR1UeuFka8NIjHFq8L6F82Tg6ZWDrGFh3T1BGL2PQovXLM0Sm14d5+QthhMavYFfY6z
	Udpf5pFJ9ydDLRgPutReNAG8LXy5mUICfBRXZZ5RBnFSzSQsHVZpUskxeA0pxI9hDMxKFCZIpRe
	2Z1IHT/rX+jHDwn43aQ+JCft2CswtHQhL7EOIhBLqa8kzG1wZBib6SxkE3K4BL6GLdVA3mbAFoM
	+ECV9MCcd8+YVfHno/ZOc1mzDEoqwidEC3AGaS7/syF0fgNHRth4sDG0BVFJyLGUNBmbp2xkiE6
	iqUE57s80uOFNfoAo=
X-Received: by 2002:a05:6402:c6d3:10b0:6c5:93f7:418 with SMTP id
 4fb4d7f45d1cf-6c7f9ec0c6fmr432464a12.12.1797322132623; Tue, 15 Dec 2026
 00:08:52 -0800 (PST)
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
 <20261211141119.1442608-4-vincent.guittot@linaro.org> <ayAUZrRcVaOU1I3L@scheduler.schedules>
 <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 09:08:40 +0100
X-Gm-Features: Aa3M54pTKPGM7tATFks_jamC2rk_aTVxLQfAES5ibpkkI69WK8fICGHgIUtL8Xo
Message-ID: <CAKfTPtA_uxpTfm_F8rrhBL-yypKOukyyCU_OMWm0U60MtkvRNw@mail.gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: zhidao su <soolaugust@gmail.com>
Cc: Kayra Cizmeci <kayracizmeci@gmail.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 08:21, zhidao su <soolaugust@gmail.com> wrote:
>
> > +             /*
> > +              * Do not clear lag in clear_entity_local_lag() for
> > +              * an unthrottled task. It was throttled so it was
> > +              * waiting for CPU even when the CPU was idle.
> > +              */
> > +             p->se.vlag_seq = rq->cfs.idle_seq;
>
> Setting vlag_seq in tg_unthrottle_up() fixes the cross-CPU counter
> comparison, but it misses the rq->curr == rq->idle path added by patch 5.
> clear_entity_local_lag() tests rq->curr == rq->idle before it looks at
> vlag_seq, so if the throttled cfs_rq is the only fair workload on the CPU
> and the CPU reached idle while throttled, the unthrottled task still
> loses its lag. I tried this in a single-vCPU QEMU guest with cpu.max:
> the unthrottled task is enqueued with rq->curr == rq->idle and its vlag
> is still zeroed despite vlag_seq == idle_seq. If unthrottle should
> preserve lag as Prateek suggested, either the idle shortcut has to
> exempt this enqueue path, or clear_entity_local_lag() should know the
> task was throttled rather than sleeping (e.g. pass a flag / check
> p->throttled before tg_unthrottle_up clears it).
>
> For idle_seq itself, Tim's two cases suggest !rq->nr_running in
> __dequeue_task() is an incomplete proxy: it bumps on transient sole-task
> dequeue (sched_setattr/nice) and misses a fair task sleeping while RT/DL
> runs, where the CPU only goes idle when RT/DL leaves. Advancing the
> sequence when the fair class actually fails to pick a task would cover
> both, though the forced-idle case Sashiko pointed out (rq->curr ==
> rq->idle with fair tasks still queued) needs excluding.
>
> One thing I'm not sure about: was idle_seq tied to dequeue rather than
> the idle/pick transition to avoid a specific race, or is it just where
> the counter was easiest to bump?

It was the easiest and also fix the case when there are scx tasks
waiting to run. In this case, it's "idle" from a CFS PoV even though
we don't run idle task. But that's might be acceptable to inc the
idle_seq when setting idle task as the runnign one
