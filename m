Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040925;
	b=By8PNp1tWlorCvP5CpOqA1qdHQcLw1HocuqlIYbD7wy+4qsz6uAFnoplSmo831/tEVEB
	 xpm8pAwzeCYW4kp49W/cXZEmBNsLLO4e9eQHpKQZ3h00x0v8OaLf4XHXDTZMcYDlzQiKF
	 nV3tO3rxB6/tErdCKC7yUelRypruxrroorzPd4rI5HE4UC1tg90SzHHiI6HzLtUKHvZ3k
	 Fdw8Qm1JSfYJ4ZXmqWC+AIQUC8WNYFpgxFmWIh6xMc6yOuTjLR2tg1FStJQ9nkYQZtvk9
	 wCawsWVR6ei2UO4LyvtIjTMNC74yI1gjIJYDtlEa9kWukyBOoSasfon5p2PEygyDoAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IYwJX5AC0KYwTeIX0A8wQNePlpCa8SFF5Ne/P+fCwxE=;
	b=gJ1liSSMxamq7Vx32MEqH2AMwgO6K4iu9BOnyDAK01bEBQET7uUsPkn8yTTc2eMJ4gw/
	 V5SUuXLl0ueFbl0jX3+KXucB7V5fiYauYV2ZHTFf68H3CX+ktCKfgwC2M/CRZ/TUGYz8S
	 5qjdyvDq46HtGbAt0wYZCLUONyVUCMoMQoajvSfkuOIKsolnu1yMFF7/EAm3Sl3V6l+Do
	 78QfVzWHNYtbNDyxrvxObQ88XeuwyuXZ3Rx2PV96iBpq/LGBkETouO9i2nWpEbkpzn9iR
	 ILNTdCS6+5aWJKljJ0ukBS4jQrDzVRXf6tKO/WPnoUBtr7N9KYg+VINEdMKo85AqceQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e84wtGSm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E846606A325
	for <sched-ext@lists.linux.dev>; Sat, 12 Dec 2026 02:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e84wtGSm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C261F01569;
	Sat, 12 Dec 2026 02:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797040925;
	bh=IYwJX5AC0KYwTeIX0A8wQNePlpCa8SFF5Ne/P+fCwxE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e84wtGSm7oQagn0EaDYnfjkFc17Tt+g/4qoDvpNRYsR4DfeSB2nu00XagMEG3+OhB
	 NLBJZZeg2/nEMwSLETHCyB0vgmA8dtZVKx2argC015uScWsVcBdXofVK7TTRC+n+I1
	 KpBjLAVj+w5tirI4mBFfRGjLrN9ZR7/fhf7mGW9GfaA00FzgSzjTkp3gtilFU6Ed1Q
	 fJVapv+OWUW/gcEf/NM1Smp7JU/utUcUEfePFjT5zgdLEN0gfNwEMfU/pzSn+xOCep
	 v4TA3HoqgNui//3Pxl0daJkRAkqlQbSXynGBuOJ7OT8kzzKa1GT9ohHQ3/Js3Hf0Qp
	 fEc1OiFnTPzzA==
Message-ID: <sashiko-outbox-264881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/7] selftests/sched_ext: Test task field reset
 across sub-scheduler handoffs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261212014406.2730744-8-changwoo@igalia.com>
References: <20261212014406.2730744-1-changwoo@igalia.com>
 <20261212014406.2730744-8-changwoo@igalia.com>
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
Date: Sat, 12 Dec 2026 02:02:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/sched_ext: sub_handoff setup() fails instead of
  skipping on unsupported kernels
--

commit c4ad9a540903bb8dd4f8e2d46fb644e96a102ec3
Author: Changwoo Min <changwoo@igalia.com>

selftests/sched_ext: Test task field reset across sub-scheduler handoffs

Add the sub_handoff selftest to verify that handing a task between a root
scheduler and a sub-scheduler installs the new scheduler's staged
bpf_priv and clears the old scheduler's bpf_priv and dsq_vtime.

> diff --git a/tools/testing/selftests/sched_ext/sub_handoff.c b/tools/test=
ing/selftests/sched_ext/sub_handoff.c
> new file mode 100644
> index 0000000000000..dc3adff3021f1
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/sub_handoff.c

[ ... ]

> +static enum scx_test_status setup(void **ctx_ptr)
> +{
> +	struct sub_handoff_ctx *ctx;
> +	char root[PATH_MAX];
> +
> +	if (!__COMPAT_struct_has_field("sched_ext_ops", "sub_cgroup_id")) {
> +		printf("SKIP: sub-schedulers not supported\n");
> +		return SCX_TEST_SKIP;
> +	}

[ ... ]

> +	if (sub_handoff__load(ctx->root_skel)) {
> +		cleanup(ctx);
> +		SCX_FAIL("Failed to load root skel");
> +	}

[Severity: Low]
Should setup() skip instead of failing when the kernel lacks
scx_bpf_task_set_priv() or BPF arena support?

sub_handoff.bpf.c uses scx_bpf_task_set_priv(), p->scx.bpf_priv, and a
BPF_MAP_TYPE_ARENA map, while sched_ext_ops.sub_cgroup_id exists even on
32-bit kernels and on architectures without BPF arena JIT support.  On
those kernels, sub_handoff__load() hits SCX_FAIL instead of skipping.

Checking __COMPAT_has_ksym("scx_bpf_task_set_priv") in setup(), as
task_bpf_priv.c does, and returning SCX_TEST_SKIP when sub_handoff__load()
fails with -EOPNOTSUPP would match the expected skip behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212014406.2730=
744-1-changwoo@igalia.com?part=3D7
