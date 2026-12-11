Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999476;
	b=abDwHJXjyolf1QfYWIY/+iQ5jfmPzmTsvqi9s6Jw2ejhqb2urcb2FJkS7wY0G9Cm1f/F
	 jL36q78etpakZohxSd6Dumt1Sp2PeU2kqu7VRljaXkThv8ZovAiiSfOOrJoHpILvDoAcR
	 tY9Ul1SQz4IKWLLk7EWKhbz3sjyGuAXCxjirdiwfmJuyFn0cCYnhiTGsu1yeE4+CJ6Tdr
	 lo66n+AaGGSnt+ozC1EObQplC6B4OZ7JIP5H3CYcdEFCC1qPDCfgmOUDJr/Kwf3lRZ+Ef
	 0oaAzhjcRX3dSi3BtFaDiXEf9HonMlCDqTOvVSMqpABn4Jfmru2BqDfF2bObQjYfkHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999476;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v4LZMElyosFqWuxsOkQ/nSjQbGkGkKwrAOr/103x0k0=;
	b=kdTn1C/BzeO4aWKn+17mDGGxrGTyzW14I5zn8lcqdBEE8TBF9Njm2Bwb2V2rs9Nt0j0a
	 qZlfwC7dqMCePTuNT0qNU56LySY11i1Sc3Z+DBeUs5t6Zb9cnWVIWfJYBxyjBjjVLHz1Q
	 RiWCpi6b+70qnMJG2gVBhy9NALPEgjEx2qo0ZM69aGl0l7+nJv4HWmL/SWlWr2OFF8M4M
	 6Le06ryB70ZUYcUvHCfNFar0wPmIRVa+OGHCjf1uTiBtMWQYqc3rqNK22VGuZDfQeQexj
	 p/ljmWDtnkiSRRrDTCVlzfs4IL3Nj6zfCcfRG/FehinU7gnZn0WMP98svPD2h+7CAsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBh1zKkw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F246606A31A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBh1zKkw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89D891F01563;
	Fri, 11 Dec 2026 14:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999475;
	bh=v4LZMElyosFqWuxsOkQ/nSjQbGkGkKwrAOr/103x0k0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZBh1zKkw7vELb6pigOUDn2kqHoY/yHVqoRe+L+apyQkvpxzWbl7Y8KN2jGZfso/na
	 kX2/4AwKNbXzqRZ6NgwI+QQRvAc8KByROnG6NBQklu8oM4gyrl4iCS+dNP4LYjkzXp
	 iXCpxYDV4bXhpnsPYrLDOkvDh6pPGlnyPhpWgfzaPeLP0sj/vCFerbvAdpWO6B2oqT
	 uI1JRQXRK1NTHiHEOm1Jhu9QVNMiq1vOoGhqd0qsd5lyn1hxwCSs80QLzeKE6Vulsk
	 gz2sIF86k3etY7fZR5F0adAQl5Z4CDnGvIqHe23WZse4edtG340az5CFUvzwppYmES
	 u23gWCVNM11MA==
Message-ID: <sashiko-outbox-263687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/20 v4] sched/eevdf: Add per cpu cached min_slice
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Guittot" <vincent.guittot@linaro.org>, sched-ext@lists.linux.dev
In-Reply-To: <20261211141119.1442608-7-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-7-vincent.guittot@linaro.org>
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
Date: Fri, 11 Dec 2026 14:31:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched/eevdf: stale rq->min_slice after update_deadline() or
  ENQUEUE_DELAYED
- [Low] sched/eevdf: 32-bit ULONG_MAX sentinel collision in
  __update_rq_min_slice()
--

commit 5d001f9d65fe632b523bf75ceb3391893d48cf20
Author: Vincent Guittot <vincent.guittot@linaro.org>

sched/eevdf: Add per cpu cached min_slice

This commit adds a per-rq cached min_slice field updated on fair task
enqueue and dequeue so CPU selection can read it without inspecting the
cfs_rq.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index be48bca840811..37c7e3492263a 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -1079,6 +1079,30 @@ RB_DECLARE_CALLBACKS(static, min_vruntime_cb,
>  		     RB_AUG(slice, min_slice, min),
>  		     RB_AUG(slice, max_slice, max));
> =20
> +/*
> + * Entity's slice is in the range [100us:100ms].
> + */
> +static unsigned long get_rq_min_slice(struct rq *rq)
> +{
> +	return READ_ONCE(rq->min_slice);
> +}
> +
> +static void __update_rq_min_slice(struct rq *rq)
> +{
> +	unsigned long min =3D cfs_rq_min_slice(&rq->cfs);
> +
> +	/*
> +	 * When there is no task enqueued, we check idleness instead of slice.
> +	 * Reset min_slice so the rq will be selected because its idlenes and
> +	 * not because of slice comparison.
> +	 */
> +	if (min =3D=3D ULONG_MAX)
> +		min =3D 0;
> +
> +	if (min !=3D get_rq_min_slice(rq))
> +		WRITE_ONCE(rq->min_slice, min);
> +}

[Severity: Low]
Can narrowing cfs_rq_min_slice() to unsigned long collide with the empty
runqueue sentinel on 32-bit architectures?

cfs_rq_min_slice() returns u64 with ~0ULL when empty, while debugfs
base_slice_ns exposes sysctl_sched_base_slice as an unclamped u32.  On
32-bit kernels, setting it to UINT_MAX makes min equal ULONG_MAX on a
non-empty runqueue, resetting rq->min_slice to 0.

Comparing a u64 against ~0ULL before narrowing avoids this collision.
Also, the [100us:100ms] range in the comment above get_rq_min_slice()
only holds for custom slices clamped in __setparam_fair(), not
default-slice tasks.

[ ... ]

> @@ -8341,6 +8365,8 @@ enqueue_task_fair(struct rq *rq, struct task_struct=
 *p, int flags)
>  		__enqueue_entity(cfs_rq, se);
>  	}
> =20
> +	__update_rq_min_slice(rq);

[Severity: Medium]
Does rq->min_slice become stale when an entity's slice changes outside a
normal enqueue or dequeue?

sysctl_sched_base_slice changes dynamically on CPU hotplug via
rq_online_fair() -> update_sysctl().  When a running task without a custom
slice expires its deadline, update_deadline() updates se->slice from
sysctl_sched_base_slice without calling __update_rq_min_slice().

Similarly, the ENQUEUE_DELAYED early return in enqueue_task_fair() runs
requeue_delayed_task() -> place_entity() and __enqueue_entity(), updating
se->slice and the rbtree min_slice while bypassing __update_rq_min_slice().

On a busy CPU, rq->min_slice can then diverge from cfs_rq_min_slice() and
degrade slice-based CPU selection until a non-delayed enqueue or dequeue
occurs.  Updating rq->min_slice in update_deadline() and on the
ENQUEUE_DELAYED path would keep it in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141119.1442=
608-1-vincent.guittot@linaro.org?part=3D6
