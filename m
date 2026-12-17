Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493608;
	b=NxBTJjLeY3Q6CN6y1wa9saixL3Km2QFBBYYAwzz84tQnqqCUMrkhjnUK48BpEVxzRN8D
	 Basw8VxNpkslk1Ybd+Hpw3Xk+pF4KcdAO3FjFTYThrbOLPP2Kr9q0sOJB+PaMaBaHlu/g
	 cmoNGwhPOZByvmkvzvzDFEk9oeP/5dJNcX8y8/SiwEkIH9d90CTsIhYkRhm63GauSDoXP
	 Ezfc9l1v/CQmPw+GJrpUXWDQHwt0iO9wGRTN4Jyofc8zS8tiI4rqareLuEFb4YNEyZwNJ
	 xmpVm+Getxf1W/WLkGpF4Pm082B1QbNfA4PK2U9awVY0FGXMwVIkuOFYcKHonx7SINg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S6YLgIQEf+u3EhRrFfunVMw2QMu4cIpo/Iq2BjtyHFo=;
	b=4UCShJ1pK4peqgi0Egw1R0+atJPQW4SnIF6Qc4edgWZ9ZUj/6bG9C2c7msPuD0q+y6Mg
	 qtpDa9rHA0LvtgaeEDxYpUG5COMdQRLkECulbuIH0b+JG08g6kyKfbMxtGPnnn451Z1UY
	 ZvC/aKhX9MDnMHWMM9zacVokEs+lVgUWt/nbJu1hyabTPenJOEzlA8iOBF5amJ6YtVQ0s
	 iCOQ7JZOnbDtbt9k4GY+6+5h7X7hOn08R5k5oTXEJuhEiHuGtpF6IWM3aCZ8nYs6Un2Hk
	 hWIm5mnsdHKBoyqJkEgOREzm0FvjBejmV0l4z3bN5BR+7nEqMSr1SpxGL05UXyxV7Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SXmsTcEF;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620E9606A32F
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 07:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620E9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SXmsTcEF
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so219561a91.1
        for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 23:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493608; x=1798098408; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6YLgIQEf+u3EhRrFfunVMw2QMu4cIpo/Iq2BjtyHFo=;
        b=SXmsTcEFporPeXllvkOKpsCpKhb/uphPAAdXwia8R2e8t6E3ZTwRi28+w/04ekmRxi
         DxtqFnvR3qaDr2hyj1aXaBU4nIcoRPkV/EScaSJ3x87ilinwdicW/39r8glfwe1+XDMe
         W8Gg0M39jV2N4qs+Qc1Rbw6Ozadqfz1haCebEh4/pIj69kZCP6I9HJIVO1bsxRx8DIVW
         VebtoXg3CqaJxpfG/71VdhUON8MJ8QUmrGh0gH7v7xSIFV9O5AuVNQ4fjrQypcBulecr
         2LdRcVE4axaw1dKPUQeKhpS8/d8gPTiIXFebxPmIzTgPDPLWhEFbxjrFlGaeNOMVtQHq
         eRSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493608; x=1798098408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S6YLgIQEf+u3EhRrFfunVMw2QMu4cIpo/Iq2BjtyHFo=;
        b=MAGGmpXnqlLAxbGpZSCP9HQ7WScxKj9gmZlT4LyW8n//ZppT805LGSwxN0OkjlEjjG
         DdVAR7UGW6FU302imPyyA6bjZQ6O8A/+jjq8YHbhc3NQJmpy4RUu0sbc166cE/MssTll
         R4oEJmkfmgPnHeOKHAVwCiAxeRRYNBXtwVx1MBF9C0IJ8aHnRRQVgUIXNvLHIL40kQLN
         Y2rCLsawWrohweD/oEc50xCxIqyhgrPvy8U3sDYL5tSLRdVY3KGP9RZIRDe6cwT+BUHF
         UO7fE8lvSJQpfzyoVu2vfYuRj0ht7pac28NGIXdmoBDQ5iHDG03lBu63l7+6h8YGD6SS
         mkZw==
X-Forwarded-Encrypted: i=1; AL+hErEcfQrEfH/MSmUGAmdfOuS9H0noN+a/0fuAWIM8ee/qv586W2OzcrUBRN4/RSEuwn5U20mYUBoNSUc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFr5dI4NXIBICd6e1uGcH4w2RAFs9xUCYwuCjPKOAkgg6UsZJKI
	7ZeNqYYQ/YWCsWRnF2P1XjqgDm6KWB5id+iLfnW1ZhU/ohqdoyGIOn0v
X-Gm-Gg: AZFdTZdYVl+5O0QZ1RdjHxK1xzE7CgL4Yi1U0yrK69xeD97sZqDqeIkIk8GGkLYasiJ
	6Oz2DBKLyLG2WM2yfndQdhiEZHRwIIID6mOwUigDdq53ceD1MoWQpjH70MrlUclr/gWoWMFiGb0
	iRq7Bl5vAHfOFD1g1pR3FDqfkYBsTSrFLqI12uqvGyYeUQQMGgDsw43o3IeZ5M6NvpJZQ/93SoV
	5qSAJFBouL7DGXdZ+LBB2gY527m/qM2SAlDSefKmaOIwy0BkqUg+flbb4c3e8ZRjAiPIN3qHC62
	WcvuL2hIlP6acg/7Hqlz7AApldtO1eSlnQE0ZQ1l26XRN4V5YXsaeWcapTgaxNM+nJ5MDVwBFV2
	di7xOBfpWHiVY1zgNhOypkcSTq9t2PUnIV8aKCGUXnhvpG9wXfxJ1SX9QRe+MWC7QRAvYzoFvAd
	GEKn1lpKfz1VhqGKzXDjaDiCgWLWoVUqCV0EwDOaHqM1jCDYLekgEx/nFPzJ915mOEOEdgOEAuj
	lGozhjvo509MmAnFCWo7PC0L1V9yihxYuzs0FptJyS94VwnGpJPUiWXXT8vEN6NXizJ8gfuOnoL
	5fWj/IEe+8pT2JkNp7FnqGAYx0TvTB+splfLkNLi3kZ/MulVV37cEz1r75ph3vQWItiMo2IUCeq
	QbuiwcnF9ol9l3cVWt2ouzkYEXejp
X-Received: by 2002:a17:90b:4d87:b0:3b4:fea3:180 with SMTP id 98e67ed59e1d1-3b96fe34db6mr782746a91.11.1797493607580;
        Wed, 16 Dec 2026 23:46:47 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm1829821a91.3.2026.12.16.23.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:46:47 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Tejun Heo <tj@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	sched-ext@lists.linux.dev,
	stable@vger.kernel.org,
	zhidao su <soolaugust@gmail.com>
Subject: Re: [PATCH v4] sched_ext, sched/fair: Flush removed fair load on scx_switched_all
Date: Thu, 17 Dec 2026 15:46:41 +0800
Message-ID: <20261217074640.4124384-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209033523.680024-1-penghuang@google.com>
References: <20261209033523.680024-1-penghuang@google.com
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 9, 2026 at 03:35:23AM +0000, Peng Huang wrote:
> Tasks that exited or migrated while sleeping before the switch leave
> their PELT averages in cfs_rq->removed instead of subtracting them
> right away. If a cfs_rq has no live fair tasks left when the switch
> runs, switched_from_fair() never visits it, so those removed entries
> stay in rq->cfs.avg. Once __scx_switched_all is set, sched_tick()

I ported this to a 7.1 tree and traced it with a small probe (QEMU,
single vCPU, CFS_BANDWIDTH, cpu.max=1ms/100ms, scx_simple). The flush
does run once per CPU right after __scx_switched_all is set. But when a
cfs_rq is throttled and has no queued task, tg_throttle_down() takes it
off rq->leaf_cfs_rq_list, and the flush never visits it: I never saw an
update_cfs_rq_load_avg() call for that cfs_rq from the flush (its
pointer stayed untouched from throttle to SCXFLUSH and after).

The other half is harder: I couldn't construct a case where such a
cfs_rq actually holds removed entries. A sleeping task's wake+migration
in my setup didn't call remove_entity_load_avg() on the throttled
cfs_rq, and a throttled task can't run to exit. So I can't show the
stale util_sum itself; what I have is the coverage observation above.

If the intent is to drain removed on empty cfs_rqs before fair stops,
the unthrottle path looks like the place: tg_unthrottle_up() re-adds the
cfs_rq to the leaf list without flushing removed, and after switch_all
nothing will. Or maybe throttled cfs_rqs can't hold removed entries for
a reason I'm missing - would be good to know which one it is.

Would a per-cfs_rq flush in tg_unthrottle_up() be the right shape, or is
there a reason not to?
