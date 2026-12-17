Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533139;
	b=1UwyS7f8T3fLRo0P5XAklDKRZ+Wiemah2iy1LmL1xWSeJ6xDSs1JrNt9y+LVgOQuVioy
	 T9jk/e+Bk2R3DoIAxo3C+VNc3xYhO2ladrbfJuUbiTbcImBz2t7eFOwMP8y3eCEQQJY7l
	 FYlPwznIEdol3CH7aNMEUfMWTuET3uFouLBv4hYwXSWCJxP3Z7CtXIJSkkXQQrw9XEZtk
	 laa8cGrPE2os9FspOXAXkeKvEyEZ1T25ijXBkEwyWSyw3dr0JEtOPtBzYxRfYsovEz3Al
	 3JawZcEZlGyxM2dOe23R+yHYMqFD+SiDBLzHg/AbUwxQouvomW7ak2Urv9brXWxCb3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bpLKmd+1Vf8In2XMzOpBXIex53OJHwDX0yOhtHWJCY8=;
	b=PwPN7OrqXux4mzH9YK49fQBp37eV7AXBG2ZkksNn0kYZpzq8XBJEILBElEO46dUR+UPY
	 /3/gWaKcqeddRPCFHcAtb151eFE9JxMEC7TDzSipInXRfDvjWvvBakjhOATVkSRj/sfny
	 9zzHoAufFduHzN1vihsg5NbQWScyrKDtI25ajcnpPXNIKDA869uWmifsG8E85mjZyFY44
	 e/u8s1TuHN9cLCMtwHVH0+dew+AiNnR605wn3XeHerYAjxHD6hxu3BTS02YlufsBk3kJJ
	 zrO7oMyT6/r1AYeeZHy1cjIL5Cccc6Q7VDIrE4RWIXuYNWYmPlYHUYJttVMnosIDfnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EdqDjNsx;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68AB606A329
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 18:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EdqDjNsx
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1233944eec.0
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 10:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533138; x=1798137938; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpLKmd+1Vf8In2XMzOpBXIex53OJHwDX0yOhtHWJCY8=;
        b=EdqDjNsxkAjASC04/MHVYv4kl5lgqaHVkhc6Y0rKwfiuj53rjhmSc8pE0+sJOPT59H
         FpUnN9NdbGgOuS2iJ1CUhG3jQ+g3AMRwFjWAEqLzaAJTkYJQf4+q3HwkLJf3ROlK8oKa
         p6jJb88B40mbdaddbA4xjmWa4FGfKbbvaTB/OBH/zmVkmqTgedTlPW5eBixXQkJVD7/+
         4hJRxZJtTIWi7yGeEuye/lmrBb18iINewxucuJjUfyiTv+DFfCOVAfuGLwI2ybDiuaLJ
         /VZZWUGrVFJDTJV4wAnzxEWLzQKE8wl9yzTzfuqER8bCdRRItE2HMeP9i++ybE95p1Di
         6V0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533138; x=1798137938;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bpLKmd+1Vf8In2XMzOpBXIex53OJHwDX0yOhtHWJCY8=;
        b=O7JJTr2hLRoEtBUWxiBUuIgtM45qd8BbWv4E+MZBbU0zvb4NfkGa4NWXD35T++SlGU
         OXZltQmMtSanS9f8Gc/AS/iZFy+BDfr4iKjCkk4jps/IEBBEfPcZyUl/dUkVS7MQgaEM
         RRw2apsahAGANr9OsGVFaPJNShq1ynypcy084jWVfWjn0NykvZIr9NtwBJV/h/7QSB2c
         v6C24cVos1JEPEv2DCq7RF6SctV5uNqqdgy6GYDIPvvXgSmJXAsd/neFLcapl6l0k4wh
         T7Ab+WLChcZVSeVztIU0WDQg6fYLiKgy0KPtgvC+hi+GjUWyESeUFFajf1P6myJs24xl
         u6hA==
X-Forwarded-Encrypted: i=1; AL+hErE4h8Rox6RLifoqpDJj3zKiWo0VQJU9QOQkHBVjOfzLIp0xWQ8l0EBH9QnlHhrmfpn/gfU2O0HjQO0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFLOG3xMSFSv7iwSryjQehsd0XoeRq0sCNH4DELD9Bt0NMIw525
	BaETHfLa6LoZWSNxhaIVSYYN2MpCYEBrG78JZePYBLtSjdOMdGmct8QpqAblqS14/h7urLOP8py
	9SF7dydvdsmj6FpMxEA==
X-Received: from dycqw27-n1.prod.google.com ([2002:a05:7300:c01b:10b0:387:13e7:d0de])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:a508:b0:386:b351:d5eb with SMTP id 5a478bee46e88-38a725b311bmr3558530eec.7.1797533137426;
 Thu, 17 Dec 2026 10:45:37 -0800 (PST)
Date: Thu, 17 Dec 2026 10:45:36 -0800
In-Reply-To: <20261217074640.4124384-2-soolaugust@gmail.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209033523.680024-1-penghuang@google.com> <20261217074640.4124384-2-soolaugust@gmail.com>
Message-ID: <20261217184536.3185441-1-penghuang@google.com>
Subject: Re: [PATCH v4] sched_ext, sched/fair: Flush removed fair load on scx_switched_all
From: Peng Huang <penghuang@google.com>
To: zhidao su <soolaugust@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, 
	stable@vger.kernel.org, Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 03:46:41PM +0800, zhidao su wrote:
> If the intent is to drain removed on empty cfs_rqs before fair stops,
> the unthrottle path looks like the place: tg_unthrottle_up() re-adds the
> cfs_rq to the leaf list without flushing removed, and after switch_all
> nothing will. Or maybe throttled cfs_rqs can't hold removed entries for
> a reason I'm missing - would be good to know which one it is.
>
> Would a per-cfs_rq flush in tg_unthrottle_up() be the right shape, or is
> there a reason not to?

Hi Zhidao,

Good catch. A throttled empty cfs_rq can indeed hold removed entries while
off leaf_cfs_rq_list, either when a sleeping task wakes and migrates to
another CPU (which wouldn't happen on a single vCPU), or when a task
triggers throttle_cfs_rq() and exits right away so dequeue_entity()
unlists the cfs_rq before task_dead_fair() calls remove_entity_load_avg().

Flushing inside tg_unthrottle_up() wouldn't propagate past cfs_rq->tg to
rq->cfs.avg, and it would add work to normal CFS unthrottling. Instead,
calling __sched_balance_update_blocked_averages(rq) at the end of
unthrottle_cfs_rq() behind if (unlikely(scx_switched_all())) (after
assert_list_leaf_cfs_rq(rq)) should cover it cleanly with no cost when
sched_ext isn't active.

If you'd like to send a follow-up patch on top of sched_ext/for-7.5, I'm
happy to review it; otherwise I can put one together.

Thanks,
Peng
