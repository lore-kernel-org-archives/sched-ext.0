Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452030;
	b=O/l1WmGEFjd7xy+nd6AdkdEgRD+RJxIxlVuIGwkaUMP+buAhcWSyFvQlAgaHnv7Feqjv
	 dhC1N6b2GiKyuVqpcabPwdiBC6Mn6cdTST7F4cz4RWN9VfUBfJK6BeVLlfRH799Jlzjui
	 PipRBLUvmYte/aB01Lb591GnMtZbwonhPtg4gbTdf9biadmP2JmpCs/GQe43ZIAdTLyjz
	 4bw6cgqWnSN5ODlj1eUcBPLIw5ecoRR1YXDfMiUviAJkWyo0LP1+scV7jaWvg0NoyReDF
	 TvNZQxO0pnfWRkoFsk/CMXBaY2QxKhXFKdaOy9leUM69y8MlnkRz9xcrsIX3EyJttMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aiuXMTcKn1PRhHFfNIrR+fyFwEBDTGsKAxMs9q9hSJ8=;
	b=IoEsVg2GBxRMKi0hFQNkLgH/pXuMV7sCR9fvTo/XRFTfJ2iA4d8J+Pi3uGGH0AtxBgPj
	 R3FfUxNufBMCNJi1On0diKMdzMTFG0e+AR31k0nK5qAqM/a75UhxACJBsC13l3tnOPLJf
	 itr9k1gajgSffIIbCDGWroEAhS7B84Tu6f/MWn+7X81Qvvtq2uh/cBIUKOc9R+XmNUXSX
	 gb/wytliE9ijd8+OxsjCF36/mLTnoRkZqTFptNGsDSmqGNLYGNuR4geUswWs2MutDXu0B
	 bed1C1OR8bQ137N83TpEgaeJOb13QvWzrUebeG+Xzu4kJNnY2UsWCwK/NFNh1NVrp4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R6/5iBhN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59800606A6A6;
	Wed, 16 Dec 2026 20:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6/5iBhN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3B251F00936;
	Wed, 16 Dec 2026 20:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452029;
	bh=aiuXMTcKn1PRhHFfNIrR+fyFwEBDTGsKAxMs9q9hSJ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R6/5iBhNcOdZpv6m3PAKTbbTKh7gyAaKlU8OJhOAstDRZ8WRUdzRUtJzHKVArCaKv
	 T42MuJIn1qTcDKxqBaBYq3fcPOn8KLEq8IhyGPSwpSfQasV9zC7bLmAsLzRn4RW26H
	 WU2KB8LA2YZAP+TSh+FkHg9+v74yQoTuIFVcn8ehsCG0zuGNQnh9iDO86awZLRysCa
	 mHWBXp6n5jnNfDx5jD7zYhngJ9bjyxK2c7QVCkbEXKnHcXbXkHOv2taeZt4vKeZwke
	 oTP2OZDBKxX76nNpdTL0kWGVUvc37MuBt4lHHiYdkC4Odt7mVUfnK+Wlr6CtL97qb+
	 tPVZ6DEekP0og==
Message-ID: <sashiko-outbox-273807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] tools/sched_ext: scx_flatcg: Clear SCX_WAKE_SYNC in
 fcg_select_cpu()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahdi Alizadeh" <alizademhdi@gmail.com>
Cc: sched-ext@lists.linux.dev, bpf@vger.kernel.org
In-Reply-To: <20261216200145.99303-2-alizademhdi@gmail.com>
References: <20261216200145.99303-1-alizademhdi@gmail.com>
 <20261216200145.99303-2-alizademhdi@gmail.com>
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
Date: Wed, 16 Dec 2026 20:13:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tools/sched_ext: scx_flatcg disables idle prev_cpu fast path
  on SMT systems
--

commit 70d397fddef8d44bfafc3921dc426f072895c9b9
Author: Mahdi Alizadeh <alizademhdi@gmail.com>

tools/sched_ext: scx_flatcg: Clear SCX_WAKE_SYNC in fcg_select_cpu()

This commit clears SCX_WAKE_SYNC from the wake_flags passed to
scx_bpf_select_cpu_dfl() in fcg_select_cpu() so that a waking task is not
locally enqueued onto the waker's busy CPU.

> diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatc=
g.bpf.c
> index 1d168d492203c..e08b73fb022f4 100644
> --- a/tools/sched_ext/scx_flatcg.bpf.c
> +++ b/tools/sched_ext/scx_flatcg.bpf.c
> @@ -315,7 +315,15 @@ s32 BPF_STRUCT_OPS(fcg_select_cpu, struct task_struc=
t *p, s32 prev_cpu, u64 wake
>  	bool is_idle =3D false;
>  	s32 cpu;
> =20
> -	cpu =3D scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags, &is_idle);
> +	/*
> +	 * Leave SCX_WAKE_SYNC out. With it, scx_bpf_select_cpu_dfl() can return
> +	 * the waker's CPU, with @is_idle set, while the waker still runs there.
> +	 * Two tasks waking each other would then keep that CPU's local DSQ
> +	 * occupied and the CPU would not call ops.dispatch(), so tasks waiting
> +	 * in FALLBACK_DSQ or in a cgroup's DSQ could wait indefinitely.
> +	 */
> +	cpu =3D scx_bpf_select_cpu_dfl(p, prev_cpu, wake_flags & ~SCX_WAKE_SYNC,
> +				     &is_idle);

[Severity: Medium]
Does clearing SCX_WAKE_SYNC unconditionally also disable the safe idle
prev_cpu fast path in scx_select_cpu_dfl()?

kernel/sched/ext/idle.c:scx_select_cpu_dfl() {
	if (wake_flags & SCX_WAKE_SYNC) {
		...
		cpu =3D smp_processor_id();
		if (is_prev_allowed && cpus_share_cache(cpu, prev_cpu) &&
		    scx_idle_test_and_clear_cpu(prev_cpu)) {
			cpu =3D prev_cpu;
			goto out_unlock;
		}
		...
	}
}

That first branch atomically claims an idle cache-affine prev_cpu without
ever returning the busy waker CPU, so it cannot cause local-DSQ starvation.

Without it, on an SMT system when prev_cpu is idle but its sibling is busy,
scx_select_cpu_dfl() falls through to scanning LLC and NUMA domains via
scx_pick_idle_cpu(..., SCX_PICK_IDLE_CORE).  That adds cpumask scans and
migrates the wakee away from its cache-affine idle prev_cpu.

The commit message also states that only placing the wakee on the busy
waker's CPU is given up, which overlooks losing this idle prev_cpu path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216200145.9930=
3-1-alizademhdi@gmail.com?part=3D1
