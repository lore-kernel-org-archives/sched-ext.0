Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838292;
	b=oIvqbJHK0jQxfxIFI5JJq2q1gqzQA8ZWCWe7SS/ULftJuPazv+AFUBn8aIl/A1R5QkAy
	 A2KFQLNQiTg40s4AXrRs+2gaD30H+V8W6Msy3usNChlwbkNQ0mSA6yUbLJCyolsvDH/hN
	 NqyMeqbQROdxFFeDmQgAK4B5913xezgZSYEyvAgusFwKIOnYMp31prfs9PXsqHfc9WMTJ
	 nNE3O+dxDAThmCH/ZBdKs4lrY8yXQHDC4vPrE13SMYjvvB10wvGdFdvJPjIetSB7cuJL1
	 LmmtD9WZfOxCD2EyhOb5XYNLpJYL30HP+JOywnFo1rtXfWqbRQ5ERFHwulnVcU1sv8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XfusYoIwmqBvA++hDYKEYpT76ZRrtEAzNIrOdXaodh0=;
	b=WlqWbz0kna+Lu5zNnSt1mWzsUhkrEyQOCykOw2WTfuDbohgDOI61E2fw+EcGhRie8bCl
	 r9VDgGw48wiPFZAjyJ/HT55c/VUFWq8S4tLutTwRdDeK/Xzq0nLeCFTXlv1dZWF0rrBZP
	 Kb2WrB/V7ymemSy5jbcxyeFi2Cbuj2fVIn5Xe1EmnOoFcFWxxeRdqw32F0bFkh16TXgTe
	 Z/hvVV+jtd3VGs028TvUQwGTkU4te2bTEb7zo8bfJcVPsamJsNDhGJ3JUDiUswbBz8MVx
	 OwtuKsFVY69YcZePsgfLbeibaD60pRcMinvxLg+1HeZ6Z5wWiXn0BkIUx+EDIC4FkdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MTyZEKGL;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EBE606A32F
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 17:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EBE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MTyZEKGL
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc1194a728so6944855e9.1
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 09:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838291; x=1797443091; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XfusYoIwmqBvA++hDYKEYpT76ZRrtEAzNIrOdXaodh0=;
        b=MTyZEKGLl+qBN2xOER8nyQtYVmmENYsfgeqr/uFEUamVtP6JXpQtZyg66nDakheAKj
         BvD+3KsymJ4x8Drm7sIiqRbZcDQ0G+yuvHXlWoYwIo253t7tI0TVmZQAGmOOvfKRz0ea
         TN+bQKqyJu0jZXXP2nTtWrdaIdjhfnERFB9p0Fmdq+R2IH6vF5uJRu/ivuHzj662Hx7X
         NkPBc2BluQXLPO/9oad8zgJY9PYfPDt9gBZt42IESH6N/aJxva7wxodvLJapP1ia321Y
         N6hxQGeEfe7lyNbMdgaVKjz0Rrkw3MkSC5lTyywdJ1qnvH44c9tHj5Va9YI00SV+VEkG
         1MJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838291; x=1797443091;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfusYoIwmqBvA++hDYKEYpT76ZRrtEAzNIrOdXaodh0=;
        b=EV9sCawSu6OAs1Xs1o11HQY2YdZebWNTRrSgLhL+fiE7VUmc0G2W4pUBdkqaUDMgQp
         rFHMOz7PMoPNf2KDCyNVzvrzVsmwYFAZoGNXFNPzjN7yZfYdpeXYTD5yRYqod+z+IQ7q
         v1Csh4FzNsmq66nsrw8In+J2+SFMAM5mLuuYMPBDHObjPgQ5/TJ97njYkqOdx7c9b2cq
         Iibb8esfst60vAgD4B4BpkOVVKHXRXwGE33mFzaBt6XijRAIYLadpfpm07J/K0tGRnF2
         49wyUAjyh+ld7gKv1M8ymxjGRaFxdsboVEQ2kcV5zSwBZAXREkMtcZKCAO1NIitqQqrc
         gnFA==
X-Gm-Message-State: APuU4Z/k6qdfDKYZdW6B/dcpO7iyRcnr3T+CYfYX5eKtJ4tlubqyuIB0
	oBS+p89cCc5nNlP9cfjZ84dDLY1g+WqZDnIiSgp/dNbBjUSS50/Il3b5/zcFPCiOTXIIzH9ZsHB
	PIgzOmLEI+vSoSw==
X-Received: from wmsw12-n2.prod.google.com ([2002:a05:600c:c44c:20b0:4b6:fd58:3209])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b0e:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc0ed5d961mr69228435e9.34.1796838290826;
 Wed, 09 Dec 2026 09:44:50 -0800 (PST)
Date: Wed,  9 Dec 2026 17:44:50 +0000
In-Reply-To: <sashiko-outbox-259275@kernel.org>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209164840.1867875-1-jpiecuch@google.com> <20261209164840.1867875-3-jpiecuch@google.com>
 <sashiko-outbox-259275@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209174428.2551180-1-jpiecuch@google.com>
Subject: Re: [RFC PATCH v2 2/5] sched_ext: Park running proxy owners instead
 of reenqueueing them
From: Kuba Piecuch <jpiecuch@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, 09 Dec 2026 17:29, sashiko-bot@kernel.org wrote:
> When reenq_local() runs from deferred_irq_workfn() -> run_deferred() ->
> process_deferred_reenq_locals(), irq_work_single() has already cleared
> IRQ_WORK_PENDING.  irq_work_queue_on() therefore raises a self-IPI even
> though run_deferred() calls scx_reenq_reject(rq) right afterward.
>
> Once IRQs re-enable, deferred_irq_workfn() interrupts the CPU executing
> the proxy owner for an extra rq lock acquisition and a no-op
> scx_reenq_reject() pass.
>
> Since p is already known to be on_cpu and __schedule() calls
> scx_proxy_reenqueue_retry() before context_switch() clears p->on_cpu,
> arming SCX_RQ_PROXY_RETRY directly instead of scheduling deferred work
> would avoid the extra IPI.

The finding is correct, we may have one extra deferred_irq_workfn() pass
on a rare path.

I'd rather keep reusing scx_proxy_reject_task() as-is here instead of
special-casing SCX_DSQ_REJECT in rq_owned_post_enq() for this caller.
process_ddsp_deferred_locals() -> dispatch_to_local_dsq() already has the
same behavior when it parks a task on reject_dsq from inside
run_deferred(), and reenq_local() can also be called outside
run_deferred() (via scx_bpf_reenqueue_local()). If avoiding the extra IPI
matters, suppressing schedule_deferred_locked() while already inside
run_deferred() would be a cleaner separate cleanup covering all reject DSQ
callers.
