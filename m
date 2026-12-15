Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339092;
	b=js85A4AwbJEpwlrFZwI/Re55i7lIIZV+HfLAusQMgHvxLVl1NV79Od3gOdC2AWEcm0u+
	 nGGUzYiteukGGzcNw0tRrjmAbHOIfnH7/XXNfNWVamaTn3fbYVlH9rEnS35fiV28tPzzo
	 vlyD4LFKVZJYftTYsb/ngC+c8pzjo7PvxNbuJcMmIeoWvVbNtLUMkB2zqTEUjrRD/3vOY
	 4Y7ZC8//rbf1uTUJuSlwwvRCr38W3yuYTjJDu4oeDNTAPK24XLws+Tik1/MBzsJscRGFL
	 kwjtkJ3dm7oxFMteV8QOU0SCQTC4PYRpAnhTDtk+ylQiBqjhnDayUdI1mnqZqGzBX9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=zqwHDgwoWUaDAM6wFys9zin+mcicCEfmY1pUvES4kt8=;
	b=NTgcUplV4EGNwcsn0Zk+lYxum9Q6xYLWShRCx56Pq4bffR+efEiKqDM8W9RuZQXPg5Ng
	 u2fi5AZWSSsnVJqrE7yVM4nD51VR4uuvW6jcqDEiDGX02BHMwMQA26Zx+KYuneu5UdBEE
	 D/ndyncsWUNyjQFtosPD9FrJUdW45XAMGOR5iJ/vsqOnNJfeFn1gowZQVBwLEFJVHyy6B
	 rFq6knypNLGZvn28w3adHdS0ImvMhjxsxyzUNgSNOO+itqjElRRrUjoxHbkATMFet3bnO
	 +GyQGbv2+vDB6OhbQRf2Tsmi9Yn6KD+FXwRbtZMzuVV344RH5garTZ6j6+MZDt11MQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOMUkMlh;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80096606A322
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 12:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80096606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOMUkMlh
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso356411a91.1
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 04:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339092; x=1797943892; darn=lists.linux.dev;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zqwHDgwoWUaDAM6wFys9zin+mcicCEfmY1pUvES4kt8=;
        b=bOMUkMlh0wrRjoXKvqw6iYUZHP6oZr054MVItcuaSUq/5qnu2jBENobMidXDK6gp0s
         2fq1xixOEoP62Ml8e9EoHXwqA+xvvrRAlJ9l67ytILXR2elHycMFtYaM/y6X61WWcnep
         WZsKrr/mLoyd11k7FpHR61yW8IyvDBonaF5O5k+J6HD7NAFGW7U7wUHDGuC3ff7SHVp5
         W0KVJdBCd8MMO+ZI2KI/1bgTdVwAo1DLOoaRa47oqRyWMXy1fOEQBeePmaKl7JL2gBoR
         sS7k6qhXDqrgF9KCdLz/QFkcpQRZU1sArWVZdXM1Sqv0iLGT7iPjpXs6kUX4xO+g5ljt
         oGWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339092; x=1797943892;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqwHDgwoWUaDAM6wFys9zin+mcicCEfmY1pUvES4kt8=;
        b=F8IBbPwSgc+Ha71oqeYHVdn0ZAFiU6bToIYLWc7TQKWNA4h/Hj+2kGZjkii2v8qUkA
         9SbW6E2zsTbqQ3v+5arrQ9VPA0vDT76yGZB8NByVdeCM3dAJjEB6AJzQc88jVIb9PXs8
         +PHr7bqN6GskKrYCjNJ8J8DzqvbucsKdHX04QVWYQpGQbh6dYhKym5nT4SJ5cZAtpzB4
         ICD03/KL1sxIiefpsoK26E9yAThPubWKkGOn0KPu3e2EqtGqvxLzWgZfY1Td40SkCGqz
         lRveHMoXR0BrZIWoA03XObFV1TRePViD8LkBLoWD2wgxuhxmqWzHELBAcQgyptWrrEP1
         PYRg==
X-Forwarded-Encrypted: i=1; AL+hErH2tDURYCpEacv4RI36Sp3hTIYfD4GwGO6EiYM1l7WbpAzykNZuyl0hHgC7jiacUB4AohKjmi3kcPQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFwLv7dE/+AFVazkCTkGAhCLnxqpEZb40u/tHJUxQyaBrWzAx6x
	GdcqV2lPbBtvs39JyDvrhBezcrrIdgMbAz7BdDsEBRMTO4/V1xyqQJn8
X-Gm-Gg: AZFdTZc9CI0QdyIEVnAISvwTxjoM0JNg5t8gsq0LQUL0XCpcas7RaOV1+kkTGzqJE1R
	lPe4y1JGLn4zDTdTXZ2ZmN1q0/fVNAldH9oTqbZgvakJlsoOCZ/f4WcNh3bYtUAVP4Zn234tANL
	nJiRqoVirN/q/MVrPa2iKwiQpCMxnhFaCcCq8P+KqXJ8FxgIK3+vXLKEyJgeno4UoOReYkFIajM
	pjvNr4/5W9GHf5NDtfmGSIaUad8q+kW9SpE0TYu0BGp0iL+yzLYDB8Tqw5MInErTOkNFumV8Hju
	UwKlBcrcn6xDW0YGEnQ8dR8LmK8nQfYWsVuDo8ytpjP5cmy/RxkSo0FCdlMQJKDQLJCitaMHims
	Y2YEpydROkZ8aJSXL30KSfA7bjkxqwD0pmwj5dm0yMcUzRaKyPTg0UlLYxjKet52Vwi2shjl3YI
	XJVtsrAbDLCjNVkDQ1ngSik5jySFHbtcgpAmzGy6Q2hdVLVzedjWZ0k7AMmoCh9J5aGDafSToyC
	X1EE+AKCXLgpxOMdygjUd6fxj9M+w648Xm+tq4puqL7ZEj1g/MFqOOqCgarZD1Su62P9aC/yv65
	DBXs9W56mzWk/aqXeLHSoILlNiZcWnavHF6Qi2Fld2JAm4Bu51YdCM+nZy5PQoLFtnfat7eLfA=
	=
X-Received: by 2002:a17:90b:224c:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b93137bfa3mr2236089a91.25.1797339091734;
        Tue, 15 Dec 2026 04:51:31 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703a0esm2142220b3a.17.2026.12.15.04.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:51:31 -0800 (PST)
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
To: Peter Zijlstra <peterz@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Tue, 15 Dec 2026 20:51:21 +0800
Message-Id: <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <20261215103723.GA1925483@noisy.programming.kicks-ass.net>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-4-vincent.guittot@linaro.org> <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com> <20261215103723.GA1925483@noisy.programming.kicks-ass.net>

> Strictly speaking, a single fair task will, per definition, not have
> lag. So resetting lag on a change to the only remaining task is no-op.

True for the task being re-niced, but what about other tasks sleeping on
the same CPU? They hold the previous idle_seq in vlag_seq:

  - the only runnable fair task calls setpriority() (DEQUEUE_SAVE)
  - __dequeue_task() sees rq->nr_running == 0 and bumps idle_seq
  - a task that slept before that wakes with vlag_seq != idle_seq and
    clear_entity_local_lag() clears its positive lag

I reproduced this on the v4 series in a 1-vCPU QEMU guest. Three
setpriority() calls by the only runnable task bumped idle_seq each time,
and the sleeping pr/ttyS0 task lost its lag:

  DBG idle_seq_bump cpu=0 pid=67 comm=test seq=0 flags=a
  DBG clear_local pid=28 comm=pr/ttyS0 reason=seq vlag=19612 seq=0 idle_seq=1 flags=9

I also ran the control with the idle_seq increment skipped for
DEQUEUE_SAVE; the same guest run kept the sleeping task's lag across
its wakeups:

  DBG keep_local pid=28 comm=pr/ttyS0 vlag=19612 seq=0 idle_seq=0 flags=9

This transient dequeue doesn't look like the CPU going idle that patch 3
describes, and v3 explicitly skipped DEQUEUE_SAVE here. Shouldn't
__dequeue_task() skip the idle_seq increment for DEQUEUE_SAVE, or is
dropping sleeping tasks' lag intended? I might be missing a reason this
transient empty rq should count as idle.
