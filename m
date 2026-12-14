Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258145;
	b=EiD/XshZbzWWZIt5InSXyMXViYGYqbSdZ4+L38wTgzFl+eL62QXCUZZlw/qR96JOQsE1
	 pJgb0N7SuEmvfLsHfPR7PfHaz5+n+qnX2JXuovmFX/5Mo5SgoG+3BvHa1fYNZNFYKFxXz
	 qQo22dch+Yz1WDiH+ivtccIjgBW7Ugw0jKr6NazKZqa/PbauapAgsyN4aNAsQRFmLnMuE
	 3WbG3lGSjz9qTnInb22E6W/TsNt7YIT3mJaO7/JsR+n8TMqoLGYsI4Rd6UsR553hDUvCb
	 pGBRSVeAr6riY93lMu3W7iU9O9wluvQiRtp4YRRou3+w1T5SVGHUQChIpA5+XC31DRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bekdYglmqT3c9pfK25QO2COy85XE/mJ318DUPO12OEA=;
	b=mQwc3ch/MKPnIbRI0X6s9LGtSohhYBE3bfns+lR+rMvNa0wtzW2gH05MdinwhV1r8571
	 g50DBxgtM8GSMk/V5jRkhFMdoVWRD/d6hYSscVuLkyazGPbptfwklZSwos3CdIlXjTlju
	 94n4Suy2k6ppKcSOZMkODgbKB6f6MGVN/mexDsVYJKXTI/JBjWQnKgYE310yz1hp5Eau8
	 FpmQ0apkBgsNMaaFvZy1SUuMB27plxWgcmhfn0ZCwTloE966dAbfxPItVJCGJW24tH9DK
	 mlwvOcPbfMfknXnPixFJE1dvquEfYLI1GsQUpY6hBpNtXOrKIN/PW6oVJnu7crLCnDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRI+jzFV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13710606A31D
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 14:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRI+jzFV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAC6E1F00936;
	Mon, 14 Dec 2026 14:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258144;
	bh=bekdYglmqT3c9pfK25QO2COy85XE/mJ318DUPO12OEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dRI+jzFVP0NY2fVgKvumbXDXBO4qxpNredGZRPYdpMpmQsrUXXM5FhmqbayUmZSzM
	 CpVfhyNPqu8kpcJSmBsUwNA1ZcaBYbO3nIQuFGPl7vbqoPL+6x6In7HK067LoF0Q0o
	 MCVsMTTVZueiwFNnw2S1vUEN36hl1JukyPYFCVoQqrleC6TK33WfTx2TgzkJAoUD5h
	 LroArb/2ZE4H6Sg1q5jtyPBOhdly4WZPP7Gim056p4X/5PZd7c8AFe4eMuwxUNSnAe
	 TIG5M3BWh77Z9FCZgcuFUpJb3eSeGRxdAr9w8V+jBTKJPH/db9nKb9rjHnMOOQLEl7
	 EQwXZc0Y6xs1A==
Message-ID: <sashiko-outbox-268682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] sched_ext: Skip put_prev_task_scx() ENQ_LAST
 warning under core scheduling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuba Piecuch" <jpiecuch@google.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261214141447.2096622-1-jpiecuch@google.com>
References: <20261214141447.2096622-1-jpiecuch@google.com>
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
Date: Mon, 14 Dec 2026 14:22:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched_ext: put_prev_task_scx() comment cites non-existent
  do_pick_task_scx()
--

commit 44d83e3d6c6f0f27cfaec9b335031adf25b0b312
Author: Kuba Piecuch <jpiecuch@google.com>

sched_ext: Skip put_prev_task_scx() ENQ_LAST warning under core scheduling

This commit replaces sched_cpu_cookie_match(rq, p) with
!sched_core_enabled(rq) in the SCX_OPS_ENQ_LAST warning in
put_prev_task_scx() and updates the comment above it.

> diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
> index 793a4e0e509a5..bf9063f0d224d 100644
> --- a/kernel/sched/ext.c
> +++ b/kernel/sched/ext.c
> @@ -2451,12 +2451,12 @@ static void put_prev_task_scx(struct rq *rq, stru=
ct task_struct *p,
>  		 * sched_class, %SCX_OPS_ENQ_LAST must be set. Tell
>  		 * ops.enqueue() that @p is the only one available for this cpu.
>  		 *
> -		 * Core scheduling can force this CPU idle while @p stays
> -		 * runnable. @p's cookie then won't match the core's, so skip
> -		 * the warning in that case.
> +		 * Under core scheduling, a pick dispatches only when nothing is
> +		 * locally runnable and can legitimately go idle with @p still
> +		 * runnable (see do_pick_task_scx()).
>  		 */

[Severity: Low]
Does this comment match 6.18.y?  do_pick_task_scx() does not exist in
this tree, and pick_task_scx() does not dispatch here since dispatch
still runs in balance_scx() -> balance_one().

The text comes from mainline commit d954004205c1 ("sched_ext: Fix
rq->core_pick corruption under core scheduling").  Should it instead
describe pick_next_task() forcing the CPU idle with @p runnable when an
untagged sibling wins core_cookie 0 over a local cookied task?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214141447.2096=
622-1-jpiecuch@google.com?part=3D1
