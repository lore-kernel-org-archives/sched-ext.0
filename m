Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231480;
	b=xeTGjQs5VyroNd6DB4+xHRFHsmvJrgfLRVmJOTprxSRDQq740IMf2hO5tR6hiRa0VDBM
	 M7bdrQrhk0SqapXSe3XYZE5ymQSFrQgR1ebX8L3aaDdROgLCTOhCDCgatz4LAPFpWz1gc
	 1YdkgjV7BclaxvP+pRl9C8cp6jZYrVoOeLpIqLjxyd7b6gXd0WDuZBnjHB/oAb59t+36k
	 wPAX5xo1yqMqd5foTpJyMaiy4wYt66Rg9gNXueClvai5GaOmeLafSFS+ncOoQwtw3EHnD
	 O1gVlU9GzM1s50+PRrGbXcwfDUv4m5luC5ZleOFCjsfEIevs88SvQ2p4LwSQgf0sFAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=BRPrCBF96C2lP+Q3dHOYz8HvU3RuvGZJv0Pz+oN+BqI=;
	b=Bf+dtxj8kv55COrS4jVZutJmB/b8ftCOXzWRCI5QIwGk+ZrSvdYBHnUBXy5BX3XmEKuY
	 i10KeT8WWpP/MkvjMfVNYX5XklFhyUCg0JaGZwnKyD84JLH1yQKxJ+skIwW2f82NHHZNi
	 CRDmmzDatDazq0trVhtdy1GWD/p80zFbCxfYkIYw24pRPqlbSbQv/rmP7a5tCcDHRvmzk
	 jDWOWhTVNkzMRg5CeARWL51Iro13Zn5aN9vyE9SuuF8rBwHexOw/ZApEdM48yckwO3kOA
	 Q3oSdcakL8ZW4mBZ/pPR+sHsEtEKXFGWypcvSZmhMH4Xm1dXx2iBdpHxvzaV5X3mE3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbbXYRE0;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1807606A31D
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 06:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1807606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbbXYRE0
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso365862a12.2
        for <sched-ext@lists.linux.dev>; Sun, 13 Dec 2026 22:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231479; x=1797836279; darn=lists.linux.dev;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BRPrCBF96C2lP+Q3dHOYz8HvU3RuvGZJv0Pz+oN+BqI=;
        b=SbbXYRE09q9JnUdJmK8103yhdxh2WjnO5OJWwbW8jtWWWezDa6w1ShDPl3HBOTFUQQ
         RP92lGyqHDhN0yFj7395S6Kt1iKDRfBbXCjjgEHpAa+7m8lDMTlNKDol/45A5q9artuB
         XkxaUkvORJpf8z3TehNWmc+9eQm2Ye09tAdA14Z0WssxrDk7f82G0Cw+FLg1M6UL5VMJ
         KV6bBYSU2m16t2YsYRlc1GV/frIRWcR/nHbzC07EphvepmR5nqBUO0j4tQwzPlxjLQKC
         q2YA8eIJfeEhPWRKjgtdoxP1q47kEHQ1KORYT/2/sMpF7dLsjzBUnnXBtTikSvEpp9Je
         d6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231479; x=1797836279;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BRPrCBF96C2lP+Q3dHOYz8HvU3RuvGZJv0Pz+oN+BqI=;
        b=MBxBomgj/C5YlRQ1Pv8KPCQvDFiIKoLk/9GZFWP18FJZuQsojbYpaqBK4MxtZqA82P
         HNf2X4FU/26sdOxnhJbEDDV1rxz3w1soSuArNSK/sMIYAvKBwTcZNpnSrFfT/k0KvCjP
         R8ZcRFvNP9zYi0IdEXcHFJ6B4BmUlxouWZPTq5M/HW3Y0v8wOATRT3MI5x2d1v8IaDC0
         /e+FR1fsp/7Isu5mC+6tW4Un9RXJu3WudX/rlNRD2FAPabZC2zCtEINRRJpZO8WYpSAS
         F2UUQMdHfn8dBw5dAjT/p6zt8eZBaXFrHdn/oRS02xQq7SG65Q6GOXhxvMQegPFidNod
         ub7Q==
X-Forwarded-Encrypted: i=1; AL+hErHVRJZBi4/uNPMNWnFADvT9hn8vckyAHbwDdYnCnjNImUy1Ppp2eN9v6EoiQ8zoe1dHwTeZnpXirzw=@lists.linux.dev
X-Gm-Message-State: APuU4Z9PbBaQoF6e0TPeVUKNIoM7WtQ5okc3VlWYhR8ajB3lKFLCkw/U
	AiL6kImRPNxBU9GVkQfSpWEY+8u8Y3NJ1JjqrcyhI6Izkvb1PVw7SSYp
X-Gm-Gg: AZFdTZfGkK2ao9yE4pd41ry9tEYhrbSzu1JocZG0WgfV/r+FTCIJs382S7NLHwMi1fF
	uaVC0sGJjDCB9ao3Dv63ZCtyrjLz50gdzrNbL+9YU7gUBV7Ul5DwJkSDCXZw/0ChUl0Tb5Vd+zt
	ccZ/ChTEgHGqsTnWuHG9mYFVlhJWcrTN6B1aKcgkT9NlByHGrKlrM1eC1GR76OdX/ZfLmeBIxss
	aFikHtN8WKpr3DSeuYGJgkSligikvj/IMCjnttijrfxA5CoDNWXxcoWtG93AbL9fIzHDO3zUnzs
	PZSikO2d+hOGe9HwqJkInvK2yZNa4EKKdwPSSGcNIr9nB+JyUTrEvmA/ZNHLH3282L5lhdDoDu/
	J7zSkO/pmP3TpiX+1aprDOcB39JGOWzfKsmh+5ZpiQ1Qv0OksVe8b1KgMGJDd4KN3zmme68stJD
	EI9N5hmACXlF1EiSbXhNP8QuqLsUyLsgZ2o/OS0LX099mV0HQEhD2qAfUAFhCydO7GAeA6v/hHX
	LTFx+LI6NaE5k+hFFkp18CN3d9WjljUuibv02FPej4b1UHHKkcWNu8ZtCJstZpyG5QO/EcNtQMA
	WEkjb3aD8uFyD+eYrQvtKpaAeAV48LC4ARBlzyY7u+r8ihND1kJ/
X-Received: by 2002:a05:6a21:e08a:b0:3fa:6965:fbd7 with SMTP id adf61e73a8af0-422f403d3bbmr4589023637.43.1797231479236;
        Sun, 13 Dec 2026 22:57:59 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf1b89sm2532853a12.24.2026.12.13.22.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:57:58 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: jpiecuch@google.com
Cc: tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] sched_ext: Don't lose kicks arriving during dispatch_one()
Date: Mon, 14 Dec 2026 14:57:54 +0800
Message-Id: <179723147462.531893.14847924743414551470@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <20261211190756.2674089-4-jpiecuch@google.com>
References: <20261211190756.2674089-1-jpiecuch@google.com> <20261211190756.2674089-4-jpiecuch@google.com>

> +				} else if (rq->scx.flags & SCX_RQ_IN_DISPATCH) {
> +					rq->scx.flags |= SCX_RQ_DISPATCH_PREEMPTED;

and:

> +		if (verdict == SCX_DSP_PREV &&
> +		    (rq->scx.flags & SCX_RQ_DISPATCH_PREEMPTED) &&
> +		    prev->scx.slice)
> +			scx_set_task_slice(prev, 0);

Hmm, the flag is per-rq, the preemption is per-task.

Under SCHED_CORE, dispatch_core_pick() bails out early when IN_DISPATCH is
set, so another CPU can take the same rq through A -> B -> A while the first
dispatch has the lock dropped. A kick on B sets PREEMPTED; when the first
dispatch resumes, prev_stale() only sees A == donor and zeroes A's slice.

It also needs A queued at that point, which I couldn't construct. What am I
missing?
