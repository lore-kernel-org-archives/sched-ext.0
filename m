Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832495;
	b=gO9KjQRe3WLxwqMNPMr8Ioe6DNrzeWG+lNg468RlHH9hzgfbUuXfwBu/9xOn00Ra8E1+
	 IxFpeK0SDJIQ5HuROgd/AC2zTJQjVP03DyO2Pr5L9TqeqyBSMcTkOs2y6CLyn3lHBx73p
	 j9tUNssWPMHxkvniZbgZF4161pa07LcDK4xySBDJF/gOLTwUVFqNAxprqbeOmQgCjd4yt
	 GhyaVccmJqZQBaJDqlMokjnT+3AAoOwpHS9niGsp/QZgEuFzU73zOGVOIhiygA4y4ixFs
	 nnMaShqf7haFV46xWVnLUPNgvYqLTJw+CVQoubmIdsaJprCXk6TTsaoAV4jqYtaK9jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832495;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=isg+P8RZVNDsFPPFUdERvoG6t0OSuiejGGP9z1QUevU=;
	b=F+3ev2YkXq4Zbfknry0CdWBHjH2K1Bna/Slt/HL7q0vZIRWwxhtUA6mYGxw3ZL1i4KZV
	 7LOYzrLhaXk/gDkndtdgtgwcLp9vbxRzcDDtwIVDDyoIxqtsKZ1RclRuPyRcUlywhkn1o
	 tIM9Jeha8x0dpR43QWb9UOlIDXtVCoqtjhZv40IJxkWJTDZLHV4Gflk30c51E8o2tXwMg
	 Yo3rYTMrTCK3M8TJmpN3T+VlnoYl5qemeYwxW/O8F5StdBhaiodfziv2oFyHhUicjRKP3
	 zJJ/6KY0TcV8ZlJN73WeVyOqNz0acxO+bcJEiemh5BMv/x9qhZltxhoxWnUCclujQIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4pj24YF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2770606A31D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 16:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4pj24YF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6E01F0092B;
	Wed,  9 Dec 2026 16:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832494;
	bh=isg+P8RZVNDsFPPFUdERvoG6t0OSuiejGGP9z1QUevU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q4pj24YFMC4crKBUwdBZT/daHjfyUlz3Zdt5mPZjGm7o632Qf4806vKqHK1phb8fP
	 ciUkXRHOOoNv+JwAwv/a9O+v/uTLYl4vMsoDU+r3DtpmNorcfjkAztkZpnX/AHaPHB
	 RWKdGcoT0FpeiFPv8OavYePJbdzRKe831fMz9mPU58TvVikHuLpLZjwMzXBE/6EURx
	 z14s63a8q6ka8/2LaZh2knHiqMYde0J2Q0TNEqw978eWattZk/KJoKNXKYP9ncyILZ
	 kSFcDFLl/+SRZMAsM0nceFExuJoc+PWcZ6NTxUaG/z/AlZgb+fczvdmPUzy/BK4/RY
	 KuZxABiIDiiYg==
Message-ID: <sashiko-outbox-259144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] selftests/sched_ext: Test task field reset
 across sub-scheduler handoffs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261209154450.1281432-8-changwoo@igalia.com>
References: <20261209154450.1281432-1-changwoo@igalia.com>
 <20261209154450.1281432-8-changwoo@igalia.com>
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
Date: Wed, 09 Dec 2026 16:08:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/sched_ext: sub_handoff setup() fails on -EOPNOTSUPP
  arena load
--

commit 68892d0500de29837d1111d2f37ac5d7da40190c
Author: Changwoo Min <changwoo@igalia.com>

selftests/sched_ext: Test task field reset across sub-scheduler handoffs

This commit adds the sub_handoff selftest to verify that a task handed
between a root scheduler and a sub-scheduler receives its new
scheduler's staged bpf_priv and has dsq_vtime cleared.

> diff --git a/tools/testing/selftests/sched_ext/sub_handoff.c b/tools/test=
ing/selftests/sched_ext/sub_handoff.c
> new file mode 100644
> index 0000000000000..7951a78c829a9
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/sub_handoff.c
> @@ -0,0 +1,288 @@

[ ... ]

> +	if (sub_handoff__load(ctx->root_skel)) {
> +		cleanup(ctx);
> +		SCX_FAIL("Failed to load root skel");
> +	}

[Severity: Low]
Should setup() return SCX_TEST_SKIP instead of failing when
sub_handoff__load() returns -EOPNOTSUPP?

sub_handoff.bpf.c uses a BPF_MAP_TYPE_ARENA map.  On 64-bit architectures
where bpf_jit_supports_arena() is false (such as RISC-V without ZACAS),
arena_map_alloc() returns -EOPNOTSUPP during sub_handoff__load(), causing
setup() to fail before reaching the EOPNOTSUPP skip check in handoffs().

On 32-bit kernels (!CONFIG_64BIT), arena creation returns -EINVAL and
scx_bpf_task_set_priv() is unavailable.  Checking
__COMPAT_has_ksym("scx_bpf_task_set_priv") and skipping with a reason on
-EOPNOTSUPP from sub_handoff__load() would avoid false failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209154450.1281=
432-1-changwoo@igalia.com?part=3D7
