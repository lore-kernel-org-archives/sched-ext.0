Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461112;
	b=m3+U+11nZbDHOQZvtm+Jc2T7BNZWEft7GvkELYn8WIRQkmY3Wx+I5q5wc98umrKTCZ3B
	 99rFYRw4Pz1vIa6m+TsHWRZX9GZHdWalwPM/N45jBfNA6WCuvYOGhiEwM8Ww/FUCnRenc
	 s7Zi3qtwICprHfvGptzKmLeIoUDnt8qKk/Wy9Lt5OUC58+8I7EQDSHdsHOCAeryaLMmVl
	 T2EzLN02+rV5ZOqvBigphCySIFR9UxqXE2zUbguD8gMn0HkuuzCzHsReuy8S6GntrOQF9
	 DyLujdYcipbXWhdaXufxL+Ctus3xSfbBziDWYGCUmMs0I0BAPtsLYWbNSSQr6Yv71Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Xe+vvc0WbsNvrxoqqAzVpYhBFlvOMjWZVIAn3jg4fI=;
	b=jgmdfLWeSsqpopcgosshnIokfuEGgxM+K41n80KM26Ub51I5e9RcPfUqDc3STs6Vad5k
	 8zMPAhdy2zw9N2NxGybRRigHMzQn0zvYP2xaKQ90hLICZ/qRQj2teLGI55saeptwaEjZR
	 p7Ia5qTgbhww2lIp5GBgnWBeRSgdpYIQkjm+TFVXYK47KqYP7TAiQHJLED+M4OKMWq/VI
	 KFbJmPHvX+SkGTkmLesEUqRKIK41I+dsYbh9Kt3Bl/Sb14oiwYUJhONAkmH1tGDIS4/U+
	 B6GjqFDnFrNRlOjhK70PhAEjaHo2voGHlNBMhfjN8/mTcgLy7W9TNRiBxg4ZYglLk6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nN8Ocujv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8082606A321
	for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 22:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nN8Ocujv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 550661F00936;
	Wed, 16 Dec 2026 22:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461112;
	bh=6Xe+vvc0WbsNvrxoqqAzVpYhBFlvOMjWZVIAn3jg4fI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nN8OcujvB74koqIf6YgFx5NxXQlRw0C7+lgCS2PggZiTy2ozEQ8jJqZcBeimj5Wsi
	 ZnRMf2UDaUecCvMrQajt3gSy/EwTZhiGD8bwf/q2XQAZWrSrMzAAO8+QBFlGYJcADk
	 wtBfzVGG89p4nvsRWopwqMVhHAvlDbMSkvPwuVJJbYn4Td5FGbTGlAV4sH/eBVC3QE
	 dseebDxW4Hhc8nxAsr05K1WEqkue27D0yDm+4hH3R8nKSuyVdzBZ6JxM0xcH+Z5htg
	 L5j/pK9nW8usXdpJCUSuL5bL0UFg8wSh+VU3qO5yTND9A6sFaTdllztWQgL+TEw1br
	 M0XA3phtukUeg==
Message-ID: <sashiko-outbox-274133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH sched_ext/for-7.4-fixes] sched_ext: Keep the PM bypass
 balanced across root replacement
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrea Righi" <arighi@nvidia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261216223259.2578255-1-arighi@nvidia.com>
References: <20261216223259.2578255-1-arighi@nvidia.com>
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
Date: Wed, 16 Dec 2026 22:45:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched_ext: boolean scx_pm_bypassing drops bypass on
  overlapping PM cycles
--

commit 155e3f129135b305b0b41d8fa3d99293dd16bac2
Author: Andrea Righi <arighi@nvidia.com>

sched_ext: Keep the PM bypass balanced across root replacement

This commit tracks active PM cycles with a global scx_pm_bypassing flag
and a per-root sch->pm_bypassed flag under scx_pm_mutex so that PM
bypass operations stay balanced if the root scheduler is replaced
between PREPARE and POST notifications.

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index 81018f6fa45c0..b3946d2c72f20 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c

[ ... ]

> @@ -9938,31 +9960,42 @@ static int scx_pm_handler(struct notifier_block *=
nb, unsigned long event, void *
>  		break;
>  	}
> =20
> -	guard(rcu)();
> -
> -	sch =3D rcu_dereference(scx_root);
> -	if (!sch)
> -		return NOTIFY_OK;
> -
>  	/*
>  	 * SCX schedulers often have userspace components which are sometimes
>  	 * involved in critial scheduling paths. PM operations involve freezing
>  	 * userspace which can lead to scheduling misbehaviors including stalls.
>  	 * Let's bypass while PM operations are in progress.
> +	 *
> +	 * The root can be replaced during the PM cycle. A root enabled while
> +	 * scx_pm_bypassing is set takes the PM bypass in scx_root_enable_workf=
n(),
> +	 * and POST only releases it from a root that holds it.
>  	 */
> +	guard(mutex)(&scx_pm_mutex);
> +
>  	switch (event) {
>  	case PM_HIBERNATION_PREPARE:
>  	case PM_SUSPEND_PREPARE:
>  	case PM_RESTORE_PREPARE:
> -		scx_bypass(sch, true);
> +		scx_pm_bypassing =3D true;
>  		break;
>  	case PM_POST_HIBERNATION:
>  	case PM_POST_SUSPEND:
>  	case PM_POST_RESTORE:
> -		scx_bypass(sch, false);
> +		scx_pm_bypassing =3D false;
>  		break;
> +	default:
> +		return NOTIFY_OK;
>  	}
> =20
> +	guard(rcu)();
> +
> +	sch =3D rcu_dereference(scx_root);
> +	if (!sch || sch->pm_bypassed =3D=3D scx_pm_bypassing)
> +		return NOTIFY_OK;
> +
> +	sch->pm_bypassed =3D scx_pm_bypassing;
> +	scx_bypass(sch, scx_pm_bypassing);

[Severity: Medium]
Can a boolean scx_pm_bypassing drop the PM bypass early when PM cycles
overlap?

snapshot_open() emits PM_HIBERNATION_PREPARE and releases
system_transition_mutex before returning, leaving the cycle open until
snapshot_release().  While /dev/snapshot is open, enter_state() can
still emit PM_SUSPEND_PREPARE followed by PM_POST_SUSPEND.

Previously, scx_pm_handler() called scx_bypass() unconditionally so
sch->bypass_depth tracked nesting across overlapping cycles.  With a
single boolean, the nested PM_SUSPEND_PREPARE is a no-op and
PM_POST_SUSPEND clears scx_pm_bypassing and unbypasses scx_root.

When userspace later invokes SNAPSHOT_FREEZE, snapshot_ioctl() calls
freeze_processes() without another PM_HIBERNATION_PREPARE notification,
freezing userspace BPF scheduler components without bypass active and
risking freezer stalls or watchdog aborts.

Tracking active PM cycles with a nesting counter under scx_pm_mutex
(and syncing sch->pm_bypassed with depth > 0) would preserve
overlapping cycles while keeping root replacement balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216223259.2578=
255-1-arighi@nvidia.com?part=3D1
