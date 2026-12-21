Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831805;
	b=Lpffedx+m4OFRbTOKZRvcRpqLWi2qyKjAEkLHVQHOJlItHr2w39iguay3Ha8WAhtla4Z
	 rCjIf/DVcjuVkArz41Bo0n5cPVRK4KTSQ/SWeS5BVrSCkp25n12jsn7ygT/ShUEx0ik8P
	 U0l4fYAfGVBOPQyKwY2+qRCMlXGs3HofQ93EwxH8GI4rrrpxlByfFm7ojm41E1RmsxW0r
	 0v/iH+4/QCX9wL9+ETuq9X1j34yMoDY0COLvRD5Fk2NofCAsHowHPqB4zMavmziOdXJmx
	 ccV1vPS0Xjm60ADxxOb8Lnolc4N153zAbZCk7S82LsTsCdFZ7iPCQDl3LFTM35FKQdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8DXfZ5N6MlhwnT7RTPaIkgyqWxMYRs3cJuz5TyC3+RY=;
	b=Qz9U4i+hsaY9EksCfPVRlC/ysrtFrqy+LRGfYMQjbo/tlAEJTS1oaaLuHQje+V2Dsopx
	 TqDjHvJ4eW6MvM2siUJRiHAw1pA8f3/ydtBW56gTUNUjkhLHbQukoXngY/YyLEvWzU9ef
	 3WOSbrJIhuDY0CBId/ZRR1PtpV4bLIByLOaCm0RvxYt93XygKqJPeyuyW1hmv3+f/ZxfG
	 QW7O4g/y8sjB4TbE+aX+UsW8LzBNE4gR90uaamFKSeD+tZqy9z1grb12JWfDtDUf9uN+e
	 r/zmsrxKKbeW+UaH/YoWdgwiac5dSnU6ogbFGC3hq/3l68jiQqF4vDmpE1xyMokFagQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZ+NX5U9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8B5606A333
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 05:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZ+NX5U9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B627B1F000DA;
	Mon, 21 Dec 2026 05:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831804;
	bh=8DXfZ5N6MlhwnT7RTPaIkgyqWxMYRs3cJuz5TyC3+RY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bZ+NX5U9r3tyd4wv7NxU9ONLC+Gdk2VduAeNGqbONMnStpKvOFOcSrlu/yeUOf48O
	 71HaXdvISv4XpbXt0DFcrXrzLG2oJw546EiwIDeNcjE2lmWDrvUEsLEjw0DBNyfqIF
	 SDo3gk9WBgmc8u97zRha3fl6eDkM+OJBuy68lnAzJt+ER5QaWmeCs8k51sZmdcFS0A
	 4EBkNxMUV+oE4Tg3FGDQAibIS+zz+BDhhOD6Pfv0ct9EN6xsHwyWHwFqFCYpvMGjt/
	 af+U2s79e/U5z6C1Fzs017PRteViNxQMQIaf8fn/sLu0vom0eORtHXym1odfJp5JA+
	 RYWYwRw2/HVdw==
Message-ID: <sashiko-outbox-280988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/7] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261221052824.545151-5-changwoo@igalia.com>
References: <20261221052824.545151-1-changwoo@igalia.com>
 <20261221052824.545151-5-changwoo@igalia.com>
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
Date: Mon, 21 Dec 2026 05:43:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched_ext: init_task_args_type set but unused on 32-bit builds
--

commit 89502fcd3e1608992fa4eea02a9ba0edd4ea883f
Author: Changwoo Min <changwoo@igalia.com>

sched_ext: Add p->scx.bpf_priv for O(1) task context lookup

This commit adds p->scx.bpf_priv and p->scx.bpf_priv_oob for 64-bit
kernels so BPF schedulers can store an opaque per-task value in
ops.init_task() and retrieve it with a plain load or in ops.exit_task().

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index 1af75ea1e12da..b325a732b6f01 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c

[ ... ]

> @@ -9211,6 +9240,9 @@ static s32 scx_enable(struct scx_enable_cmd *cmd, s=
truct bpf_link *link)
>  #include <linux/btf.h>
> =20
>  static const struct btf_type *task_struct_type;
> +static const struct btf_type *init_task_args_type;
> +
> +BTF_ID_LIST_SINGLE(scx_init_task_args_btf_ids, struct, scx_init_task_arg=
s)

[ ... ]

> @@ -9239,6 +9271,13 @@ static int bpf_scx_btf_struct_access_common(const =
struct bpf_reg_state *reg,
>  	    off + size <=3D offsetofend(struct task_struct, scx.disallow))
>  		return SCALAR_VALUE;
> =20
> +#ifdef CONFIG_64BIT
> +	if (t =3D=3D init_task_args_type &&
> +	    off >=3D offsetof(struct scx_init_task_args, bpf_priv) &&
> +	    off + size <=3D offsetofend(struct scx_init_task_args, bpf_priv))
> +		return SCALAR_VALUE;
> +#endif
> +
>  	return -EACCES;
>  }
> =20
> @@ -9483,6 +9522,7 @@ static void bpf_scx_unreg(void *kdata, struct bpf_l=
ink *link)
>  static int bpf_scx_init(struct btf *btf)
>  {
>  	task_struct_type =3D btf_type_by_id(btf, btf_tracing_ids[BTF_TRACING_TY=
PE_TASK]);
> +	init_task_args_type =3D btf_type_by_id(btf, scx_init_task_args_btf_ids[=
0]);
> =20
>  	return 0;
>  }

[Severity: Low]
Should init_task_args_type, scx_init_task_args_btf_ids, and this
assignment in bpf_scx_init() be guarded with #ifdef CONFIG_64BIT?

CONFIG_SCHED_CLASS_EXT does not depend on 64BIT, so on 32-bit builds the
only read of init_task_args_type is compiled out.  That leaves it
set-but-unused under W=3D1 (-Wunused-but-set-variable), which fails
CONFIG_WERROR=3Dy builds on Clang.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221052824.5451=
51-1-changwoo@igalia.com?part=3D4
