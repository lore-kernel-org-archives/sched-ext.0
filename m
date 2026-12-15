Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346697;
	b=UVojMQ2vsE4RFyY18KxG8tG7PE0WmHpZ1hLGPE+T0gx8JMKQ5T9AL6GFVKxxb5X2QnLF
	 +PKm75cuErr8J7b4IEFKEf+ssu0BVMfBYFAxr2GebtOaNuCh8NvgWTpOIYn0SC9TslnK4
	 90pQ6bhJUV9NT0UtS/FWhwn09TpcSQ7g47uDzWykem6Oc8gd4xzo2jn6tCKFt5Ujpu3An
	 P4+aNK+986oLZGk0Oza5VFD5EoPBlZ4zrD+uK2qwfcQeGbmWKW0dk1B/abbAcXGy80JhG
	 ym70wM3yDLPvKxU0AeQPq1edUppqH91WZm1RPUm4JfdxoP+p5tDaAKvIjMm1zL6mRHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=kkX0l254CFC54HXv4GcMbll85+MpxOH0iyB4oIJV9hE=;
	b=viWPFbye54cXcYkZ5HNfNyLJdYUAZTJb/Fcue7T9aP0Zwkhp6zVd8W2Dzt/soGmP/5QZ
	 fxGhZ0+bS3VG/gyQEhI3+B49eiwbagmYUPknDtQZdXGVqoeYaW33C6JgFQEMp2RbODYlo
	 ScamlhIk2AKMIGwPwaIPVzGU2CsTP+iBYpuc1FsJqr82yWWykjxcn8iRKG8bqohKkBLav
	 kcB3MDS8N98pPOpn4r3Nb9KoEDmmdQqFV7NSK/S5S75L+Rq0zOHEVEIiztYkvMRKShCFQ
	 ngvPITQ/aqIW/pLOhoZc0VnEoZQKT3xyrMRp6wUqeArtiBf5ejSknMn6DM3vzaOtuEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTN0IgUy;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B113606A31F
	for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 14:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B113606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTN0IgUy
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f4f5bf835dso6688175ad.1
        for <sched-ext@lists.linux.dev>; Tue, 15 Dec 2026 06:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346696; x=1797951496; darn=lists.linux.dev;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kkX0l254CFC54HXv4GcMbll85+MpxOH0iyB4oIJV9hE=;
        b=aTN0IgUygHslPdWluSfQyurxsOy3Fc5N8d5jtDEOeE916Byfwb/r6j4i842S7q1sd8
         g0xkyCWx8XQHMOBHlTx/YyPv+hjVdHKjBq/JU66pjEJSl74OCjvCcbMjQcj6rEnvp7h0
         H0RoN6i2I1wjK5v4x2qsuiKQRUKjszAwaD0+DOvgJECzE2uxXdRo5AFDd+u08OPtC4xW
         +FK51PSWM6ihSI47aSc9/AYS4TgFgdXGqLDGJVK3P0CusTJh8bgPZTdbZppEa+YwgWtv
         55mYdPMkei+nk6EhdqFBa/qSyfe/SIQUoCm05bFGmsyWmhaf57t/ZEuKHV6kmQ64XCjZ
         +b7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346696; x=1797951496;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkX0l254CFC54HXv4GcMbll85+MpxOH0iyB4oIJV9hE=;
        b=nh5wbSMpczTsRp3svPJmYlQiIUQID8jY4P0KJ/s9Aj8bHwlh7FiVCz0OH4cM8YBGyL
         pTRA9/4aZyObXcCTrzaazIeoKs6g4VXzJuXbk3IZOzAsLyfBqBrW9IGKfz/E1zR61rqV
         G8o+qsJDfXzHu656OLNkCxLmiC0NFAhUDabqLwdIzbEqOzrWUeAEM6c2UGZENzeXaV+E
         IH+W7V1TuV6nmJPdYE2R3Er8vWN4f3fLsgYus4xneILRgE1crSyDH3Z7s/VnwwsWbyhk
         sg/6a7yyeDCC3c7l3duawE29LAvogQAQj7IwoyDWST1IFsfTXG4mA+5VYNa5AvT5FbeG
         MMGw==
X-Forwarded-Encrypted: i=1; AL+hErEMwZh3HB8LVf7cAt5fs9+sGsnzEJ5vbyAj3uzGkarHZv4NAfjuhelXUzSm4vEilhed3650npjOmOM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEMYiLMGR0Z/w6Hx3mfIJx+GZcE5joluwfMImdJG1PFhI9NJc5M
	SA3w0+ZcrS7qQB35VTj0NT6FvE8K4E1MgTwkz2g/fSVZDfPRPNci93Fg
X-Gm-Gg: AZFdTZcLy4x1z3JbRHNiXIXD1guw7PhnOEO1pdaoWeiOTMUlyne1/RdImwzWyNFyEzl
	sBhZ++xMtbFuyI/nrwVlT2zpnQvBTRbbVUYgiMWf2AV8Ei5DjpaExKPOxjifk5yjdRfsUIb5ZJE
	RKcCjRBmIqnKShORTbxj04l5mPGZqXnwqm8RKsL3o/if/zMOiyN375mDNn3HpWyFleRHcPZ1SUY
	g23XuSBA9UGZKCPOI5qaYhNBRxHi0NAvkkBXwXXM1PJOE48NmkhLV3Tn9pxl0SGkY2X71u7Hg7W
	mz9/YpPdI9vAD9XXiTJksvIIwBLy8BCnrLxUea6/Lg5FYd21IaYZ+IW6cVO2GV43j45U43M1xbV
	/mdo6ualaW6ymMYGnHy99KTyr6ZG5yuK7gxq7cjcVtvztUeJCnrlXHfRy+Z67g27t1ekqBU2ELC
	qilm9n3Qa889wrk2sSp9d4ty0p6Fzd9QS9w7WDfAH58+pWLWz7H+LQ8fgPuyqxFdcO/KpHfbtI3
	W44BUoQIULjeyT2Iwy4xbO3KXnBH6f3EuxH1WIH3DxcvNpVwnZnsoWeWVpag0C8+S9YS98PsxNO
	y9t2lVXcKW1Ffs9EOTVqx0vTbTQ3x+77C7fzAusQmjRaE9a7abxZ
X-Received: by 2002:a17:903:1a10:b0:2f3:eaae:72bd with SMTP id d9443c01a7336-2f5047b96damr19672725ad.60.1797346695842;
        Tue, 15 Dec 2026 06:58:15 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm22885835ad.7.2026.12.15.06.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:58:15 -0800 (PST)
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
Cc: Peter Zijlstra <peterz@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>, Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Tue, 15 Dec 2026 22:58:06 +0800
Message-Id: <179734668668.2168950.11576230504418038432@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <ayFGYs8LuRNTorAg@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-4-vincent.guittot@linaro.org> <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com> <20261215103723.GA1925483@noisy.programming.kicks-ass.net> <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC> <ayFGYs8LuRNTorAg@scheduler.schedules>

> FWIW, looking at DEQUEUE_SAVE alone is not enough as Prateek said
> earlier in one of the versions. Class changes use it too. And in that
> case we need to really increase it.

Agreed, DEQUEUE_SAVE alone is too broad. I re-tested with the condition

  if (!rq->nr_running && (!(flags & DEQUEUE_SAVE) ||
                          (flags & DEQUEUE_CLASS)))

on the v4 series:

- setpriority() on the only runnable task (flags=0xa, DEQUEUE_SAVE|
  DEQUEUE_NOCLOCK): no idle_seq bump; the sleeping pr/ttyS0 task kept
  vlag=19612 (seq=0, idle_seq=0) across its wakeups.
- a fair->RT class change via sched_setscheduler() (flags=0x4e,
  includes DEQUEUE_CLASS): idle_seq bumped, then sleeping tasks lost
  their lag via reason=seq, as expected for a real class leave.

I also checked the other DEQUEUE_SAVE users: a cgroup group move
(flags=0xe, DEQUEUE_SAVE|DEQUEUE_MOVE|DEQUEUE_NOCLOCK) did not bump
idle_seq; affinity migration and CPU hotplug use the same initial
DEQUEUE_SAVE, and the actual move uses DEQUEUE_NOCLOCK, where the
migration stopper keeps rq->nr_running > 0, so no bump happened either
way (a pre-existing limitation, not caused by this condition).

I might be missing another flag or path that should count as the fair
queue going idle (DEQUEUE_MOVE, hotplug?), but "skip DEQUEUE_SAVE
unless DEQUEUE_CLASS" seems to separate the two cases. Is that the
right direction, or is there a better way to tell a transient same-task
dequeue from a class-leave dequeue?
