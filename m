Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319304;
	b=PopYNlKJZFCQs7kY6sTFDfQKy7TZH4MsBEL8ex8B4r51kxECkyjal1DXXQnpfSNxlV5i
	 uWoxQx9UkmlnggmUa0aeR++g5AqmmrJu8MOY6X+aoYydB0zxC6AJooOwo7VAGAP6JQMfQ
	 u7zsPYfRUoHux7hBhceQrai7MRs2WdV802ts8kHrloo2UPCcjdjfJ6xxHwiFwk+0Wd08y
	 CNwVKO0MrMDdrXAAGMoDpvnRihiBIwsKxy0JKIkb9ygAOx7uWNeBcJmAAEpNO5PdSmLor
	 2/oruStGKIrMXgEpxms1og6mla1sMqylNRyiwaXmm1lbVjJ9xX9RxTcsvY1F4GEuAsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=SHxunfjWSBkigXrQzzw7N89sqJIsdYH+d5S+7kfdczU=;
	b=SLXPWfp0/Olb8LkeGzDvbjy09XecLAXmbfNTqL5qCy3qIhkrTr9LYEqfxhGFCh/Q03MZ
	 WcRgUBGh7mrhj+9F6kT1cCnFWTsR7v3v85osZs5uDsAm9dyO0vy69QObPZ03/yKbA698S
	 H809yOA8mWtErbbPsB4G5B3Pg2+OreB8+TGdyuhqPUPqv1+UHMDwR4tSmLVUGPCDBKagd
	 y46ByJJpZoj5WK1m3Eev+8uQGOEdStcbQLh6Lf8nIyzP3nTSwswSaPF8QkkvuaqBLfAqD
	 pcD9HIEt0KQ6Du28dKuNUyygCU9u1iUdSGo4oddrSBwpmYam5uXh3xnAe5xHDsVR/eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEGdLOui;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7FE606A334
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 07:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB7FE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEGdLOui
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dfe501002eso301938b3a.0
        for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 23:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319303; x=1797924103; darn=lists.linux.dev;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SHxunfjWSBkigXrQzzw7N89sqJIsdYH+d5S+7kfdczU=;
        b=hEGdLOui8ZgTbdA8SiBXToORS0yYjccqoTLyv/qvZb87Gwak4TuZh36Kc4F3ZrW/fv
         YkxWZ6FZb6zW+RT0U7SVbeemtPuaI5yu0noW371VPlNpUCvAqKvqZ2lWcAAZSQJLJEfC
         FeXxNSVpIusu9n90Q5ZI8KKGNSs6wjEXVkuC2y7rpYMElCMj+u8TS+FnO3D9uwXyvm/c
         mlirR77hlGmyWKpNp9auuSUACOCDAg9r5OZDP4r56XTt+hgzzITZDrELrs6TJUC4m8Rl
         zGE/eRfz39TedQmMIsUHzZwAizMW+Fy1G87iL0afCm2uX2AfPGYAY0d4Xs/KQD3SwOqC
         CSFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319303; x=1797924103;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SHxunfjWSBkigXrQzzw7N89sqJIsdYH+d5S+7kfdczU=;
        b=l0bNmQBYBBO+hrtGkeFnl3EtUWLNNWLxyjgopO61mzHdaIvSK2BPPmPq5ZuaRlhzaC
         51SY6xN9p3mmVX6dwJwadwLaLj86WXaKkCDnix2OQurHWGbvCVYO35xPjNBH78h00hvD
         7udJYZASC2iWa1veUdh9hGhc58oIHtBeL9rt82NrqBi6kKZfs/2bqtPp1tw/DBLNEhYe
         7iJrtfRl2yvxb+bhoQhs3BBaF1T+Y7OAWjxhk2s3Qy1jQfEGphy3WbF9/QC+Ig0QdIQh
         ak9BqNY2+zJkTAmZvGomunlIO5d+qA5ZnWzPAUgkyR/G5bNTtgcCSLEHGI8OrfFSl7RT
         Z4LQ==
X-Forwarded-Encrypted: i=1; AL+hErEb2K8f7fGIOuy/QcU7wbmzClD2HBEjui6WxTvPjS0FZ2RdOKLMRs6kHDJaE1PLJ1/en/3UL38kOes=@lists.linux.dev
X-Gm-Message-State: AB4q+uHOkPiS5g7e3wyd7kmCIsosbRnuiaqb9ODx+pTOAfnp7zANSeha
	VDVT83xG7UvhJ+OenGoHrv+L00lPR4Enqa0/la4Ll/IhgcAKHdZmrhjb
X-Gm-Gg: AZFdTZeCFBehAxYHHiz6SnceZJAzi8vkoERxyYhZbZtFBqxMCUELHwZGI4kgHLaOUPf
	r4+kfLOceHTCKI9evCFG/6HS2YVAToKMH6ygrRiHer3r7+2pMH+M2rMM3GEBG/FZAdTbgimZEdF
	7MoQ3BbLy+4v6IdqVllqo4gCzETsLdkGSG5IsqUOBhuoaxKZCT2Xy+sjhdgqZf1z71b0jbuJKSr
	2XwxloIr2h99NEhaYmZlE4NYXrCDSAK6arXF2njfWKIw04tiqwSbMw602uj65I6CU6s1KJ6GcDy
	CXP8LcV73GcJWzju+pLmP2msls51Ua/1VtMISDX3dB+/KJGTUpi6xv+sUcL0GHae9kwLUwdyDc2
	1BH4d+xuUtSXageY3hGr0xQMggWUQ0OWJgbOKu6eExEqbrV7hZWIjxUjqSn5JVuBIMp0WP2tyyh
	mcrLSJD3JlR2QQg4Az1fhHT7P8qRlf6pzgF62z/0TG3ocVSbMofoBo8McN2PfWNG2hiW2xVmGCT
	TAnxmsHSmnUwEM+G08ra6DAOHjEJLavrQOodUhT6KT0AkJ2TI0rWrHXSu2o+cIR+4kki0AEg8rq
	dHYtjzTcQ5n7Hcq7xKP5U/hrtu8BiyLQjzdAmS7n+TaxOQmkHy6oDR1vlspc6VdrXVvyefl+fA=
	=
X-Received: by 2002:a17:90b:280b:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b9313192c3mr1377143a91.34.1797319302909;
        Mon, 14 Dec 2026 23:21:42 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm1038794b3a.20.2026.12.14.23.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:21:42 -0800 (PST)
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
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak <kprateek.nayak@amd.com>, Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Tue, 15 Dec 2026 15:21:33 +0800
Message-Id: <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <ayAUZrRcVaOU1I3L@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-4-vincent.guittot@linaro.org> <ayAUZrRcVaOU1I3L@scheduler.schedules>

> +		/*
> +		 * Do not clear lag in clear_entity_local_lag() for
> +		 * an unthrottled task. It was throttled so it was
> +		 * waiting for CPU even when the CPU was idle.
> +		 */
> +		p->se.vlag_seq = rq->cfs.idle_seq;

Setting vlag_seq in tg_unthrottle_up() fixes the cross-CPU counter
comparison, but it misses the rq->curr == rq->idle path added by patch 5.
clear_entity_local_lag() tests rq->curr == rq->idle before it looks at
vlag_seq, so if the throttled cfs_rq is the only fair workload on the CPU
and the CPU reached idle while throttled, the unthrottled task still
loses its lag. I tried this in a single-vCPU QEMU guest with cpu.max:
the unthrottled task is enqueued with rq->curr == rq->idle and its vlag
is still zeroed despite vlag_seq == idle_seq. If unthrottle should
preserve lag as Prateek suggested, either the idle shortcut has to
exempt this enqueue path, or clear_entity_local_lag() should know the
task was throttled rather than sleeping (e.g. pass a flag / check
p->throttled before tg_unthrottle_up clears it).

For idle_seq itself, Tim's two cases suggest !rq->nr_running in
__dequeue_task() is an incomplete proxy: it bumps on transient sole-task
dequeue (sched_setattr/nice) and misses a fair task sleeping while RT/DL
runs, where the CPU only goes idle when RT/DL leaves. Advancing the
sequence when the fair class actually fails to pick a task would cover
both, though the forced-idle case Sashiko pointed out (rq->curr ==
rq->idle with fair tasks still queued) needs excluding.

One thing I'm not sure about: was idle_seq tied to dequeue rather than
the idle/pick transition to avoid a specific race, or is it just where
the counter was easiest to bump?
