Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523552;
	b=WDbbGC4MgyiWkFIx2IHoH3qp64WFjgADdtKANUgpmbDhPe5zxIseWim5lmBrU6fj/i2d
	 aCZVx/KWD0vDGiNqmVcQJ2bfbmdMoF2MeHABWVSdd1cJXv+06blRqhmpohDHY9fsV9gmg
	 i8nhK7LU1iWQ0Em7LPyXtKZeXMn9VVLE68a6gqSOxGYWlHDgnho5hGpUnPMzF7Joh89p+
	 uNkBTB2/KSHTHNenHcafsaxI6QBsicjhU1YZS4mV9qjpocXLzh8StVkA1JpOTVYQj2LIS
	 I9mD/BvyBRWDIRTyJtK99cr2Pp8qHE7eOYBXrOksDEV/QPUwMDEDEEF32cOixGYjFDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=LMDfdFVjjdaN4SWroUQFnJxo77+ab4ncUhkg5Imq3B4=;
	b=hqQ3r/WqIlmh5GBCtdwJfQLtcoSFAXDtix88h69jdTz2hAuEl2zWWx8GCbutDbGGUC6q
	 KJxA9IKr47znUTrO6+CfhKbjpS33PcFupGLq2apCvcLPW/kjRBdlJjd5tD1117U4AdgKL
	 Ud2bHzA34SE9UXvY2Jja4c+gdyyjrHTYoixSkZ0dszr12ZdAqgBPqcDSQMwbqfJiGQEEE
	 uK+FjwYiPBiX3JSkqa+aIEVNNVWz8dXi4JEJA/H6iSCR5hxhAxTEfL6wsyMqSqw+ZKPxM
	 I799aoTsBPAahMSQ8lEyjgI0zFZsg5KiPwQvEvwmJOYduqwXuGZdiXK25Ju7+rz4R2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WfztvTco;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAA6606B7FD
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 16:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EAA6606B7FD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WfztvTco
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd8f9a9742so6125755e9.0
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 08:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523551; x=1798128351; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LMDfdFVjjdaN4SWroUQFnJxo77+ab4ncUhkg5Imq3B4=;
        b=WfztvTcoRHLPMDuJJ0XpOuvarU4jCGGSL9YVuaf8cSsZikxog6UnTwsZGw42hJ0NKA
         c7ju0nTjd1WZijCtb2OuAfykTWrgzgdb/WGGKEYvb4wE/u7prGwStU3qwql8UKoU41M6
         eacqVKBxseqY8Gy9Y0KyR74+JcCtvU7BdibTYjPMqktiP35YBzeoGaeaTyXQ8c71qJGH
         Imi++olGshkSzDS0Kw931Pvt30hyt7BEoIDVIGH4q/55xQ1UmTVqSHql4EKIklASsnKB
         P8rB01ukqczNZ5gE5FrHD0GG0+51RH+jGw/Jhc0hKYOIZtIQap6uTSM3YGPkr8BrFKs7
         aDjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523551; x=1798128351;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMDfdFVjjdaN4SWroUQFnJxo77+ab4ncUhkg5Imq3B4=;
        b=FYzDWr3JR7FyECgILdNmzJ3zWk/6OlAQoPnCja/rHrl8YsmdcS88tEuXBhuftNmfQx
         L1hTDMUu7awDlYv8DpQwhgMPAD57ew+VJBl2RZHi1ez3/IajJLDriP1hDGiBMWNrifIW
         9IDoIdYEUgaNosLJB+k0+SGBIJ4+LGk487XDxoaufC921de+RRXixrUjS8YaTfnNRpE8
         vMjEY8joOCQLhgm8yNit8iLumjUYlZmX8NuVyDCCU/kFx1gVV0YkW9UoRxXP//Ycb3fB
         tRQCm9VslOm2rDcCLREy46XeX7aaGneq3tru8joIp3Bmu27lvfIyq4UNGVwMnr0xtH+F
         A5pw==
X-Forwarded-Encrypted: i=1; AL+hErHNm1Sz8dTkbRqLaEQSoLToHqUHT+lBTSl32SshSwqJn9v/MbqPWEPU3wBaIZF29IJUyvtTSkwJ8nI=@lists.linux.dev
X-Gm-Message-State: AB4q+uE8hfDofOfU6wYbVOrmPyewtfLQK91VFCCY42NXBsQQN+9l+gYI
	TsDugRkShfgWTDdnwXWCVPJspzwgxzONcgMTe21xAHhwiF/4Se86Z5/rBiGbme+Ga+WBMr+ePOt
	O8Cd9pOwtkygNkQ==
X-Received: from wmbh20.prod.google.com ([2002:a05:600c:a114:b0:4bc:2a4d:9b44])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a0b:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd9dee88c5mr40337385e9.0.1797523550381;
 Thu, 17 Dec 2026 08:05:50 -0800 (PST)
Date: Thu, 17 Dec 2026 16:05:47 +0000
In-Reply-To: <2026-12-14-1-daily-reply-0015@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214141447.2096622-1-jpiecuch@google.com> <2026-12-14-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217160530.2521315-1-jpiecuch@google.com>
Subject: Re: [PATCH 6.18.y] sched_ext: Skip put_prev_task_scx() ENQ_LAST
 warning under core scheduling
From: Kuba Piecuch <jpiecuch@google.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 20:09, Sasha Levin wrote:
>> This is a 6.18.y-only fix: mainline v7.2+ already applied this change in
>> d954004205c1, whose remaining hunks depend on commit 4c95380701f5
>
> d954004205c1 ("sched_ext: Fix rq->core_pick corruption under core scheduling")
> first appears in v7.3-rc1, not v7.2.

Right, will fix in v2.

>> +		 * Under core scheduling, a pick dispatches only when nothing is
>> +		 * locally runnable and can legitimately go idle with @p still
>> +		 * runnable (see do_pick_task_scx()).
>
> do_pick_task_scx() doesn't exist in 6.18, and dispatch there happens
> from balance_scx(), so this comment describes mainline rather than this
> tree. Please write one that fits the 6.18 code.

Will do in v2. The new comment will say that core scheduling can force
the CPU idle even when @p's cookie matches the core's (both are 0), which
is the case this patch fixes.

> 6.12 has the same false warning: it carries
> b7d9c359e5cf ("sched_ext: Don't warn on core-sched forced idle in put_prev_task_scx()")
> as well. Could you send a v2 for 6.18 with both points fixed, plus a
> 6.12.y version?

Will send v2 for 6.18 and a 6.12.y version shortly.

Thanks,
Kuba
