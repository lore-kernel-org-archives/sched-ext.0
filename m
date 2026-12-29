Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513969;
	b=AHNTROA7jrfNurdcRgQa7jo3CycbLfSdzUUGUVTYvI+mUCvCyb13zUxfaXIn5FuevtQ1
	 Gmu9RFjHI90N13i8O/Qj4Ad4LEcNrhFK/uyzkldm/kLyH/nkKcCeybNSIE5JIAxlmFEyG
	 ywWXhKA+66HOB7qU84imJmnBUhbdnEJVSW053yUrTgHXGrq9rtBzj4uaixxgYXsvytnRX
	 szk1I6w260B95yPoWHWVDhHbSIztMiLEsbz6mXeIFZK4LH2bAIgXmc/qKuSNshc2nwQf5
	 ct0GMjWrncLVlWLVxDT/69XfGnNE4H8zq+7r8sNzXR/xHQZDC98M2JwZfvfrxXU9/eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Status:X-Comparison:X-Evidence-File:
	 Content-Transfer-Encoding;
	bh=lLdZoxujkfDpAo2JynOo2CQVrHOJrpEQvRqkrMlVVfs=;
	b=iJeqvUvS0j1Yje0Z3Thq0i4tCm7Jiwd98afGuFrPVkcoCOLl/4XQhRWHzJPxFvwO69Rm
	 fc/ADkhV55aaiCHtndns6eoLuDKEwcciKtgb/uNSgVayPnw6DCxNIIW51zFQYPvfxvPRQ
	 W+vxKq+ztO7wJP9s9zQvnV4Rv3dDQNk6qibzYC9eO7nVEB2EjQuiMRojD//E2HoVsKgk+
	 PEwJyzahMzarsULRjd+BVaLgYsK+wffx2BFo+FwuyvvVZ4LTCnICninYzSfXOlAr3MLKQ
	 LLn99gpq9yOhRPSaJU/wYrBvSSLCx1G1wgypE7f1uZw+EGNvB60IgZPDaTCJVTJDDtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoTtPQ6t;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1C59F606A335
	for <sched-ext@lists.linux.dev>; Tue, 29 Dec 2026 03:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C59F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoTtPQ6t
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7a7d28898so34353995ad.0
        for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 19:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798513968; x=1799118768; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLdZoxujkfDpAo2JynOo2CQVrHOJrpEQvRqkrMlVVfs=;
        b=VoTtPQ6tpVsXmfq8iYZwnIuno+8GHUiZUYE8H5Oe7Uz+RpzvBEYGnSg+7QQPfP8Bjt
         1xeAICu4yh4CoSoOlXbZ1H/wI8HQE4jaLGozzLmyMa4qVoMk5Hxac9+JFn1VkVSEqPTB
         pT8UeagfBBb+aNwXbFit9Q1MHx+yEO6/G2yEp/n0gVJxDmN5kCu6lNnCvtbBfxXNwNII
         xKVc/4O6+D8GNLR1LLbg9/ytbMWHcDLqqUC2Ua717iSv1EFU1piVxpHMMG3N6p0fH1gE
         LIFG7CQrOOfJ2K2gcv0lcACbpb/PiEhNeG2iW2nSOfVXukACB8S3cxKMje9xNFi24pCh
         hxSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513968; x=1799118768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lLdZoxujkfDpAo2JynOo2CQVrHOJrpEQvRqkrMlVVfs=;
        b=ZjTrJqNH4Ahk+auPiiIQRCnMrZ3BkTAOfCbO8W+QeAJ++g2wFBSF7alTXuxocScHWk
         O8yBJ3Mk/Ye42tj0+WpjRaNw2XLOF13zt/Tw6k+C77qBWUbmokHQTAIza2bQIV1J/2qi
         ztW0Rv4CO2Tj1IZJ+jQjNXAXOlmvTPXFSPs3Mm/jKMqfl9JV40ODKSqM+gU3BPTXxB9p
         rVqg6+vSbO5vT/3C8aN22BeXkD24cOODNtrnrqgJL2FbirfIEZHbw0FE6XCh9GF9QwO7
         n0VFKvLYtOMzv28lY8tJNd+rRWh83VMCgC8ADonGEehVs5QvuG2BDtA+qaYJ2H0bTe+R
         hP/g==
X-Forwarded-Encrypted: i=1; AL+hErEW7fvfKEJsdQoPTw/dM0s2cGhyRQY+Q5LwTaQItZJJHJAXUD5aE5bYntoR3FAG3NQVUYEdsFxYVEA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEF/Nhip9+GK+L/aBMGD3yHRuy9JYXGTyHR0tVbWtUJRVg0BheY
	FZyn7UUOYTO0mJjHJoXk5D5LCCt1dk2O1l9/R6MG7M+Gen0416DqT4TX
X-Gm-Gg: AZFdTZcf21O1PUG5nXSyo9NDLo4Pwpo6UrSG0ehfZMF57O+TyCMApdx9mHImWNy/o9X
	zrlUbrDVOw8whA3hqOTWPHddn2SRUo5aih9ZljEReW1EJ7ltN6EthyjjYQ50uY5cLS0HKuuLo4n
	ftAfoDWD4qpwV3+aeRE6Aq9U1p9V+7KrZ9W2sqPJsFWUtY26mMwhsy48MYN9yqIVftaBd2HkOD0
	HBsd/tjZxU9Rd1EZ1vyVA0HWWJQyZul/GIITdkjOBbuJjXiQrhG72XEkNN+kiX30U/1LgaViN7D
	56vF0W2Mi8xUOoPuTWaUDrSRdV9nErbiBLA6cFkaXTDg7pCip77MPZUll2n0J475UBnGa/W5iJ/
	28DS1b019Yt+/pXkWK4pnVD4w0PRdLbs9W1xYL7WEtfHKR0swJkkVhqWoj8HIStGgtAxM9kp6BE
	bowADzJCSJhVme6315y/THEilIJk5RQ2b+1Um8T62Ch6DHQsioR6NQWoM8T++wVxlqmEfm2jb6r
	Y8lWgr0285sStyuUzBLPbuTIyVRAMufgW/PKod9en9c6Kp1JdXmEkzu8ll5xE44HhzRBbWgMnVH
	5UkYFdG8l7MxoUkIz/WU4x/dyzgcXRqcxA7qHqD/VETrfpXu7GugZNw3FvWbD3F4dRT5Ttij1MX
	axUqZaGUXrVc5DXZfu9XIkVAF7eRl
X-Received: by 2002:a17:90b:1c8b:b0:3bb:b6bb:5c9b with SMTP id 98e67ed59e1d1-3bbbaebaee0mr17621216a91.2.1798513968428;
        Mon, 28 Dec 2026 19:12:48 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm44499931a91.14.2026.12.28.19.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:12:48 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Xukai Wang <kingxukai@zohomail.com>
Cc: zhidao su <soolaugust@gmail.com>,
	Ingo Molnar <mingo@redhat.com>,
	John Stultz <jstultz@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	sched-ext@lists.linux.dev
Subject: Re: [PATCH RFC v4] sched/core: Separate task selection from donor commit
Date: Tue, 29 Dec 2026 11:12:41 +0800
Message-ID: <20261229031240.2368545-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com>
References: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Comparison: old pick path switch_class(prev ext -> RT/DL donor) emitting cpu_release vs new proxy_resched_idle() path with next=rq->idle skipping it — same blocked higher-class donor case, so whether cpu_release still fires adjudicates the regression
X-Evidence-File: analysis/proxy-separate-v4-cpu-callback-evidence-20261228.md
Content-Transfer-Encoding: 8bit

On Sun, 27 Dec 2026, Xukai Wang wrote:

> +	scx_set_proxy_idle(rq, prev_donor, donor);
> +	put_prev_set_next_task(rq, prev_donor, rq->idle);
> +	scx_clear_proxy_idle(rq);

This drops ops.cpu_release() when the picked donor is a blocked RT/DL task.

Before this series, pick_next_task() called put_prev_set_next_task(prev_donor,
donor) before find_proxy_task(); with prev_donor on ext and a blocked RT/DL
donor, put_prev_task_scx() -> switch_class() invoked ops.cpu_release().

Now proxy_resched_idle() puts prev_donor with next == rq->idle. switch_class()
returns early for idle, so ops.cpu_release() is skipped and cpu_released stays
false. The retry starts from rq->donor == idle, so
put_prev_set_next_task(idle, donor) runs put_prev_task_idle(), not
put_prev_task_scx(); the cpu_acquire check in dispatch_one() is skipped too.

A non-IMMED ext prev_donor with slice left gets proxy_put false
(prev_donor != donor clears SCX_RQ_PROXY_IDLE_SAME_DONOR), is reinserted on the
local DSQ, and scx_proxy_reenqueue_retry() only reenqueues on nr_immed.

I might be missing a path that re-issues it; please keep the class transition
visible to switch_class()/cpu_release in proxy_resched_idle() for a
higher-class donor.

Checked against tip/sched/core 1cbf1dad77b3 and ran 7.4-rc6 + this series +
scx_simple: 12/240 iterations hit this proxy_resched_idle() case with prev
ext / donor RT, and all 12 skipped ops.cpu_release() on that CPU.
