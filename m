Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838708;
	b=s1PYaaCtJV43ISRnxOwbC91wJ4/IeNdXh9gtHXW3yVTMg9H7yuzvvI+oyFdidpQ/KkHk
	 tx3axvVqSfQ3ieWUxtBbJ6lWsuZ2v1bRQORwPQyxGaI5Kf2o+I+2ZynUaPXd6WKJGfKRG
	 jJpaQaSNnwcPTl3C7AvB9HKv6qvlVJW1jYUviNPjh7l48NCWRNtmfMhj5WCfX7Sbsn0L6
	 0NlBOpoebCDVijy4Z1SxUFLSAHVuiZc6qZEHJSxhFl1eHTM+JQRRHli7hDi05ou8d5FGu
	 tpuyPL/4MXN8WSOLxOg4EZ9Gg1dgCXNh9zHsuEJW59J1NGNNwJe9tZQ5oNnePVI2muA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/2V4BsWQhxpfiu1e9U+GfeUAJHxUFztdjAEn3Mt9jTc=;
	b=XfbKuCTJkDPSbHwBF1T7KoFP6WkeBDu3TAI0FU8vzers4ryAYZSN+LVBqL4D83qGQeOd
	 k5HgHJMXaOwZHhrMxvHpTGDVYV6h6H6RveulZ6rSuRw2rShWn0SYOqAn09RjNnBSf8n6r
	 icSZUFtxjCr4uI/wMiq0nYF2yQTnl/+eWyuCJfWdvHIDuyyLSjWgOwHX/mA+w3Z85T7RN
	 653pIim3DwXhWSKuq/AqSN7BK7WTJcx834Co+53QOK8g8j6GRIVa6nJT/4A9KNg/X5KNw
	 XhMJscq1VZdZXs8QYAZUtgGeuXwcjVtuAEzWLaA1g/BJHs4CL3vaIOr4Brylx/LDPNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICvqRAsI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26912606A31D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 17:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICvqRAsI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E4F01F0092B;
	Wed,  9 Dec 2026 17:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838707;
	bh=/2V4BsWQhxpfiu1e9U+GfeUAJHxUFztdjAEn3Mt9jTc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ICvqRAsI7HSw/KhR3LvqFKKEpVKBaVKq8+NF+iU81kLsaH5sVOpOiAdnsjOBk6H2v
	 24RKaY1PPiF0wdw/5bLRJYIAuD1wXxy3PjyylJsP6aAECnSlDO2s64z3vg9SvsIO1e
	 RS+9c3876YqdjkxG1EWjK/96UjerD4bMzFMHBGOzw/6xOJtWfMWLGy/si49Uq4iERy
	 8UQoeR9rZ+WEx2RCk2S1q0Lbr03Qb9rqJgPc42JNKue/fXs++iqOE67XYh/iGsSiEf
	 1ZfJJ/MFHPSSNqWzDgPmrVUiQ3szv4TZMdybMNXQzGB8hQxGEhVj8kiGvcJkffAjCN
	 WFs9cjk3WQ+EA==
Message-ID: <sashiko-outbox-259318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 3/5] sched_ext: Reenqueue IMMED tasks left behind
 by core-sched cookie matching
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuba Piecuch" <jpiecuch@google.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261209164840.1867875-4-jpiecuch@google.com>
References: <20261209164840.1867875-1-jpiecuch@google.com>
 <20261209164840.1867875-4-jpiecuch@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:51:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched_ext: lone IMMED task missed on SCX_DSP_PREV when
  core-sched is off
--

commit faca3b64947109eaf408519890cc2b437dc826c6
Author: Kuba Piecuch <jpiecuch@google.com>

sched_ext: Reenqueue IMMED tasks left behind by core-sched cookie matching

This patch schedules a deferred local DSQ reenqueue in __scx_settle_pick()
when core scheduling is enabled and the CPU is not going idle, and settles
SMT siblings that keep running curr during core-wide picks.  It also makes
restarted core-wide picks finish core-wide once siblings ran pick_task().

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index 52978ff5d4c89..035a351cef199 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c
> @@ -2657,36 +2657,52 @@ static void wakeup_preempt_scx(struct rq *rq, str=
uct task_struct *p, int wake_fl

[ ... ]

> + * Schedule a deferred reenqueue when a higher class wins or core schedu=
ling is
> + * enabled. On a non-core-sched SCX pick, dispatch_one() already schedul=
es the
> + * reenqueue via the balance callback when proxy execution is off, so sk=
ip it
> + * here to avoid a spurious irq_work self-IPI. The reenqueue runs on @rq=
's CPU

[ ... ]

> +void __scx_settle_pick(struct rq *rq, struct task_struct *next)
>  {
>  	lockdep_assert_rq_held(rq);
> =20
> -	if (rq->scx.nr_immed &&
> -	    sched_class_above(rq->next_class, &ext_sched_class))
> +	/*
> +	 * Test @next, not @rq->donor. Without CONFIG_SCHED_PROXY_EXEC,
> +	 * @rq->donor is @rq->curr, which __schedule() updates after this call.
> +	 */
> +	if (!rq->scx.nr_immed || next =3D=3D rq->idle)
> +		return;
> +
> +	if (sched_class_above(rq->next_class, &ext_sched_class) ||
> +	    sched_core_enabled(rq))
>  		scx_schedule_reenq_local(rq, 0);
>  }

[Severity: Medium]
Can gating this reenqueue on sched_core_enabled(rq) still leave a lone
SCX_ENQ_IMMED task stranded on rq->scx.local_dsq when dispatch_one()
returns SCX_DSP_PREV?

dispatch_one() only schedules a reenqueue when more than one task is on
the local DSQ:

kernel/sched/ext/ext.c:dispatch_one() {
	...
	if (unlikely(rq->scx.local_dsq.nr > 1 && rq->scx.nr_immed))
		scx_schedule_reenq_local(rq, 0);
	...
}

That threshold assumes do_pick_task_scx() will pop the head task from
local_dsq.  When verdict is SCX_DSP_PREV, prev keeps running and nothing
is popped.

In scx_dispatch_sched(), ops.dispatch() can extend prev->scx.slice while
scx_flush_dispatch_buf() flushes a lone IMMED task to local_dsq.  With
SCX_RQ_IN_DISPATCH set, rq_is_open() accepts it without scheduling a
reenqueue, and scx_dispatch_sched() returns SCX_DSP_PREV.

dispatch_one() then sees local_dsq.nr =3D=3D 1 and __scx_settle_pick() skips
it with core scheduling off, leaving the IMMED task waiting for prev's
slice (or until the watchdog aborts the BPF scheduler on SCX_SLICE_INF).

Checking rq->scx.nr_immed && (verdict =3D=3D SCX_DSP_PREV ||
rq->scx.local_dsq.nr > 1) in dispatch_one() would cover this without
adding a spurious irq_work self-IPI in __scx_settle_pick().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209164840.1867=
875-1-jpiecuch@google.com?part=3D3
