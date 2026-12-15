Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343263;
	b=D3cMkY5VHT6Oo+1OqpNOPStSnOjd5dSh1qF/V1q+QN3aKlQQfBc2hxmgbGKE6bFO4+A5
	 XuIG1cU2rCd6vkPOD288eRr19es1K3fDXnEj+bI5GJbBCKdPYk9qQkQrD5ikeF05UQ9Gn
	 NnKGWKvCOfl4uPJbf8JPEblU7t3PXdFmIshdVyIz+Fa5Ex6Kl09jn5zMi2bfPL2Mq6YvX
	 SLkCnm6IkFlH8ovtxt95mxCDZEz/Lacmi+Nh7ChCafgB1B8KgopasgV7jp+/UEKbHXti+
	 4t083+PqhpIdjpcLJNlgWvfEP5A7gbiebCOqypxc+2jRfzQ36kg8jDhSus+ovvvoJ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=r+LTbSQF+Eg41KT6teDHhOPgCc2F856VC1YCZsp42uU=;
	b=o9b47bMLnL1l512drIJpEuWt2zJHmWu9msDty7v35mJeZt48ntZu/8jQvqTFrRQpdltN
	 6BQx3sexudBBntDcelB9eEmLnlImQluh4v/xlnB8+eDxlPhCEEQBdLHXpWjhaTXhzt3rO
	 SRziJ6e9m8dhVG4eN0fH1Tzc5X4YAJ5SAgRHp6TDDvsxuUrm1cph8dsqCzkuuULOCSNkb
	 WAhxzM/+DV/UoNO1rfsF7/vMFKaYB/rfG+nwqqojnaUlcqHxsGNHHOlGJPehXY06JcnT2
	 j8tdq8Ot0qsMOZrALuwBpoTtOQO2JK30PD1Hg+PVHuEM4Ejw9jtzogE9uuAgJZIeKaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wzGaDFpr;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B52E606A321
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 14:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B52E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wzGaDFpr
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd87fca09dso967785e9.0
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 06:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343262; x=1797948062; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r+LTbSQF+Eg41KT6teDHhOPgCc2F856VC1YCZsp42uU=;
        b=wzGaDFprrzL9g90kBw71BWSopcUtJh9fpjI2mm6VZYUE5YC+Kuh0LG6OV6iTa53vFn
         TcYUCqBrmqf2S+rePAHEZigl23DCv5xKT58NSqd539h5BstTMRGvZzrqG2jdS6EEah2V
         Fq59m52FYoEVcYkYJPq2WNTJpfCIUqdm4G84yYQH8b4GiDTHkTFlxXE/IlpSWrCa8Upm
         s5sP37jfpbT50WM7nWW8fZOD6U2cHfYpk71M3m9CoeBEnIVDfRSbZ//XTGMzAQ9/Ukvo
         Y9jfFBSc0WrNNci9BNlxp3BTwSLfM8fmlSJ0hupXQivOj/l05VU0wAO/mEKOpPjStRcm
         8Lew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343262; x=1797948062;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+LTbSQF+Eg41KT6teDHhOPgCc2F856VC1YCZsp42uU=;
        b=I06YO0jMNwD+4CmZ4mupdVe2W2GtdWUS9BHUhKCzsFj17CBllwehY7Um8efFiky4BL
         1wo5alQSHgLvEjAOsIC5Wk6wxvV0JqbE2m1s++ycM3ynJJIK898QzukD9jmL4HwbTEJq
         qKL4nbEk7yPdn6/fdNgjdV2UU9pe3ivisAdkzd2LRqoS2D7oA2nA28w9absMHYMcpnC+
         P4K8oCVzNbg9+w/4akU713H1ymzokfnrzgsrQnRQwBrAOvfGgu12MeeMrs1B7QK0oadf
         o0wjFcCEjq3YmVUe08z2drDOAQitX/TlGek3GmwcCjCPrJsWrQdOCLsSwb23oBz/upnY
         7Hmg==
X-Forwarded-Encrypted: i=1; AL+hErHszTVrAtfXyuzHllC+dKK0bWPkVt2CMymSDZ8tgWDMseF5c4ih+HB6uW7ZMP91K2vYMtPXFhHsKNo=@lists.linux.dev
X-Gm-Message-State: AB4q+uE5qb+gyJdFxUrESyEJW6FqINQaTYtPHbWiM3NSodu6En5H56bv
	FiGebGOWRiRxlzq1clA9QaL3SZB8gCeJXog9egBAk2vrkjH2UPc7XsyO
X-Gm-Gg: AZFdTZcwbysvlNZOLqeQonAkoECc+ePpC5OD+KTTRRp25QPW+xlMaESX8S3MgOvIFEJ
	AIPFh9gUmi41MmW9drv2IpLyTL5QTFFPGPY3O12eIrsXWFBn2bDPAvBzyVNcpSDDhl8lVXVSQYf
	xcmb+bqZARKeuoy4VFufDlp4drU+OsDt3YJGgIM4WFKypqtSu5zQSwQinoCCsIdLQ/yFIABvPIt
	bmDvXP4l9GkAvXo/ol14xMTssG6a9pG4oYpeI/oaDksJ1Dkah7Q8yG/LCFukbS3yhXWNUC81vrh
	V7I7nC7vLctq8uXLeVosX3/PvyQmSOrMRiBWJ8635bZr6//N53vZNLcnbeqG5xZW0PAWNh8JJ9M
	2bw9m9CoN7iYuFwCjPEES+pd4DQp9VawiWL+iMiO1U9AasFaWToZZ3IfR9xm23fyRbV8HbEeaFy
	3w3L9BjbIGdCsIMK5jHekQmnczHAmdW1WrY9HJ085LXp/1XpUalrYx8B89/OcfM36M+1YdR5Bxg
	w2NzjWA5N13T/yEvWnJDUcbiprH7gWwkRY58N+p6a/Zf8wUnHh7vzmbRWJaXBPva1LiDT/J+4NJ
	tlDgqXL9x+pVe5Fxhhz3Wy/KvlzuP+VTN1GmRQ5zX6dK/dJzNQ139nZZ51GooMQ=
X-Received: by 2002:a05:600d:e:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bd8c17e646mr32473255e9.1.1797343261695;
        Tue, 15 Dec 2026 06:01:01 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm77041325e9.3.2026.12.15.06.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:01 -0800 (PST)
Date: Tue, 15 Dec 2026 17:00:57 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: zhidao su <soolaugust@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, 
	Tim Chen <tim.c.chen@linux.intel.com>, Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayFGYs8LuRNTorAg@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
 <20261215103723.GA1925483@noisy.programming.kicks-ass.net>
 <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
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
In-Reply-To: <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>

On Tue, Dec 15, 2026 at 08:51:21PM +0800, zhidao su wrote:
> > Strictly speaking, a single fair task will, per definition, not have
> > lag. So resetting lag on a change to the only remaining task is no-op.
> 
> True for the task being re-niced, but what about other tasks sleeping on
> the same CPU? They hold the previous idle_seq in vlag_seq:
> 
>   - the only runnable fair task calls setpriority() (DEQUEUE_SAVE)
>   - __dequeue_task() sees rq->nr_running == 0 and bumps idle_seq
>   - a task that slept before that wakes with vlag_seq != idle_seq and
>     clear_entity_local_lag() clears its positive lag
> 
> I reproduced this on the v4 series in a 1-vCPU QEMU guest. Three
> setpriority() calls by the only runnable task bumped idle_seq each time,
> and the sleeping pr/ttyS0 task lost its lag:
> 
>   DBG idle_seq_bump cpu=0 pid=67 comm=test seq=0 flags=a
>   DBG clear_local pid=28 comm=pr/ttyS0 reason=seq vlag=19612 seq=0 idle_seq=1 flags=9
> 
> I also ran the control with the idle_seq increment skipped for
> DEQUEUE_SAVE; the same guest run kept the sleeping task's lag across
> its wakeups:
> 
>   DBG keep_local pid=28 comm=pr/ttyS0 vlag=19612 seq=0 idle_seq=0 flags=9
> 
> This transient dequeue doesn't look like the CPU going idle that patch 3
> describes, and v3 explicitly skipped DEQUEUE_SAVE here. Shouldn't
> __dequeue_task() skip the idle_seq increment for DEQUEUE_SAVE, or is
> dropping sleeping tasks' lag intended? I might be missing a reason this
> transient empty rq should count as idle.

FWIW, looking at DEQUEUE_SAVE alone is not enough as Prateek said
earlier in one of the versions. Class changes use it too. And in that
case we need to really increase it.


Thanks!

Kayra
