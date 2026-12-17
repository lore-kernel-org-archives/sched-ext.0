Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479841;
	b=uXgv4TU6QTB0MUqBHCVztgpFkT9xw9k7KVkUB4OM69YH8FAhhr9bSgsSI6vH/5azBuZv
	 eP5BXVmjrDzJuTWoH7wpuIZvFeglrG3sG8/hFguCW6O+H67PnQGypZr8QAMyQ7OfGCUzs
	 7MqjyQgWXo4Zoat4uKT3ozcmWuPOqFevZI03+IlqlDEjpLnUYJhswJCdkuNt3emaPQQJP
	 Nk/Eh6WUyZkUkR9HowmP+qEgt2o/QxxJW5tmoG9gdl3Yoq4oDS/gz8/t4UotF1aKTXlnT
	 OXxCwMRPBehygk2t9TvJO5DgU/aeWIFFjjTd4TOHR5cdyovgCi9vcvwjCs1JNVokj/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YQov0+cAy6IrDHhF25dlcIfc0wQd+TRbkDhYp17Nr0s=;
	b=mRcGCAA0cOkqsfLGHIhZZJXWHWCkemFbwo8NrstGEeq19FFfyOP0/1IQMJRZB8gOfNjU
	 sI3k2d+FZyHUH0HgTbk5oVHsP0179hvZ/ZDD9gl2+MdmCqszaWzteIWGLiUXHmIs0erEx
	 GLsiOJFYg40cT9+DfpoFrw51YxNGHoKRIeeTeyoID/pDd05TqB6wKdN506OG7Va0icXjd
	 /MaWHV5dc3zSQNndjHl6Ov+E+mjjNNg9Apd4bqFZc+tIHM1ldZUccjqnBgsCHBA77TcUD
	 XThQ+ga1eAZG+UzMw8NBo1TM8lNLqa+VvnWmQr7tSIcSQ9RGCTaj1MK8v6Kh9XCg+Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnyJIel0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55116606A31D
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 03:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnyJIel0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC5581F00936;
	Thu, 17 Dec 2026 03:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797479841;
	bh=YQov0+cAy6IrDHhF25dlcIfc0wQd+TRbkDhYp17Nr0s=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GnyJIel0X39pJ396UYXvt/ckGifcqy6jI9evb/duiiwDzVOp6UKDCI5nlNu0LBJZK
	 Bq5CQARotOx29UuH8IaYrTPvY1ztrsUWRW4ppXwgcn+HdBmehJLZbORlWy5HejDP0s
	 ZWCLrOhZ1A8MFhFHKcXgzNBAnlwX+VnpkSIDmw+TXRunkGcga8zoIeYri1PR0tXQEc
	 rM4Tx5wRmKTr/lK5oR8NCj0ebKwG13m7cWc3dv7aX3b7WR+lDHMXL98DLU9aIUPmvm
	 MAh1FmaEEbh4xQoVmsNfXUoVVtr9FiSR6/lraL5jSvXQt2pj9EsFdh6HdAfaFOKXB0
	 WwtQCJSlNQd3A==
Message-ID: <sashiko-outbox-274436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] sched/proxy: Defer DL donor blocking into
 sched_change_begin()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Huang" <penghuang@google.com>, sched-ext@lists.linux.dev
In-Reply-To: <0b41e4443811f962ecd1b81d96677d53b7a56233.1797477291.git.penghuang@google.com>
References: <cover.1797477291.git.penghuang@google.com>
 <0b41e4443811f962ecd1b81d96677d53b7a56233.1797477291.git.penghuang@google.com>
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
Date: Thu, 17 Dec 2026 03:57:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/proxy: Complex sched_change_begin() workaround instead of
  fixing switched_from_dl()
--

commit 845a435591cc2694c4b76659a87ebd1399e7a13e
Author: Peng Huang <penghuang@google.com>

sched/proxy: Defer DL donor blocking into sched_change_begin()

This commit adds sched_proxy_block_class_switch() to defer blocking
SCHED_DEADLINE proxy donors into sched_change_begin() via DEQUEUE_SLEEP so
switched_from_dl() runs while p->on_rq is still set.  It also updates
dequeue_dl_entity() to release rq bandwidth and skip task_non_contending()
when DEQUEUE_CLASS is combined with DEQUEUE_SLEEP.

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index ef3cb61b080c5..42597102e3e38 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
[ ... ]
> @@ -6902,10 +6915,25 @@ void sched_proxy_block_task(struct rq *rq, struct=
 task_struct *p)
>  	if (task_current_donor(rq, p) && !task_current(rq, p))
>  		proxy_reset_donor(rq);
> =20
> +	if (class_switch && p->sched_class =3D=3D &dl_sched_class)
> +		return DEQUEUE_SLEEP;
[ ... ]
> @@ -11231,6 +11259,32 @@ struct sched_change_ctx *sched_change_begin(stru=
ct task_struct *p, unsigned int
>  			ctx->prio =3D p->prio;
>  	}
> =20
> +	if (flags & DEQUEUE_SLEEP) {
> +		unsigned long state =3D READ_ONCE(p->__state);
> +		bool dequeued;
> +
> +		/*
> +		 * Blocking a retained proxy donor while leaving its
> +		 * class: dequeue as sleeping with DEQUEUE_CLASS so
> +		 * switched_from() still sees p->on_rq set, then finish
> +		 * __block_task() and suppress re-enqueue on change end.
> +		 */
> +		WARN_ON_ONCE(!(flags & DEQUEUE_CLASS));
> +		WARN_ON_ONCE(!p->is_blocked || !ctx->queued);
> +		WARN_ON_ONCE(state =3D=3D TASK_RUNNING);
> +
> +		dequeued =3D __dequeue_block_task(rq, p, state, DEQUEUE_CLASS);
> +		if (ctx->running)
> +			put_prev_task(rq, p);
> +		if (p->sched_class->switched_from)
> +			p->sched_class->switched_from(rq, p);
> +		if (dequeued)
> +			__block_task(rq, p);
> +		ctx->flags &=3D ~DEQUEUE_SLEEP;
> +		ctx->queued =3D false;
> +		return ctx;
> +	}

[Severity: Low]
Could this be fixed directly in switched_from_dl() instead of adding
sched_proxy_block_class_switch() and overloading DEQUEUE_SLEEP in
sched_change_begin()?

Working around switched_from_dl() here splits the proxy-blocking helper for
one class, breaks sched_change_begin()'s matched-flag contract with an
early-return path, and adds DEQUEUE_CLASS special-casing to
dequeue_dl_entity(), while leaving the leak for ordinary sleeping tasks.

Handling the !task_on_rq_queued(p) && p->dl.dl_runtime &&
!dl_entity_is_special(&p->dl) && !hrtimer_active(&p->dl.inactive_timer) case
in switched_from_dl() with __dl_sub() and __dl_clear_params() would fix both
cases while letting callers keep using sched_proxy_block_task().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797477291.gi=
t.penghuang@google.com?part=3D2
