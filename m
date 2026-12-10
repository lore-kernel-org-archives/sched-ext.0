Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935524;
	b=IK/LII39/h8Jt+Zit39eOtD4JMYdrAF3KjzcJB5yeTVCAuOZ4bHftQfLUzAJ6EgjgdYT
	 qIbAThXLxwglP0V0oQLeM4Nalim1/YHWO3S4Cr+I/BSzs1nJsPIT3guMDrp16r5FmhXfO
	 I2A0QyQBmdDTKGLPLAhMxXpMLTiibkLLKBKL3ZDmgGkE4apRZhKc2/DIS8gnYx2/h+YMM
	 YZKY64BvNbo6+haqLkTr89ihI/aK70qAitCigrgMUSuCo5AzZ1F9SjK43Dm/P8QG7PG0I
	 vsn+XmmDifl8xDc+1LgWb8OPJDrD/VMX8KzhOPUeTT2L9rtuz0xs0NWqGSDnOQR2uCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mOfifokQ/w5MlOJXiQQ7N/2fNyNnFMZSM9wewaiEgos=;
	b=1UN9SaIfL5vfbkzzUvvDCSoE5sQK0N7pHJZcSuRKHtUN4XWIJGpNdZqZlZuH2qBYjIzQ
	 KFPuPsrtvPWibrhpdaQthY6QS2OGMTAiuXC6lUdO0SAG5GEIOhFbnl0BNuj56z+vyO3Cw
	 NMq713P5iESVzs3+BUxcc2QurrIKa7z48t4ijjdpsBU23w4+gmlNBpJlVWheJlUEdmUM3
	 HcOfYyTF+ti3ZTGYn/CZ80PaB5gubTDc8OTjDgFXkGs1jOMFntEti2avOdMF9GhISRvTt
	 FPsa4sWfYG9+vUL4BFWLAkuQ26tPPF8X364ZD3ZaTm0clsxd6QGI+i7wM4rfnbCP8jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYaH8+Vv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63853606A327;
	Thu, 10 Dec 2026 20:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYaH8+Vv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D0CE1F00936;
	Thu, 10 Dec 2026 20:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935524;
	bh=mOfifokQ/w5MlOJXiQQ7N/2fNyNnFMZSM9wewaiEgos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aYaH8+Vv94QXqdBpfPcBvAxUN+FJ7ngWYWAzHMENi23QS8W0vGuGTVfytUerAHmWN
	 IwYvMXhBJtRwrkT2flD6dwRmVCC8GQVPMNQLkQUFhmTRrkhXBzTroc7En7uFCBoguf
	 L0dA6UmV3i2jrPbWvV0la2MEjzohY42NpZimueJLRDFZ8L9kTvSH+1aQvGUKFf5+PF
	 6lhmq39l5F1lC/kkmxA1d672nKnUXoBXAYUnvq85duSCFqlsiWggTQMLvKJsdsQBVb
	 k5KNnX213jHmt2kSi1HV7Kdf6+1j1urvUE7w3qHQc3eMgOHxXxQ6s8twp3ASnn+crl
	 I38P4WDL7I8KQ==
Message-ID: <sashiko-outbox-262049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 5/6] resolve_btfids: Reject ambiguous kfunc
 variants
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ihor Solodrai" <ihor.solodrai@linux.dev>
Cc: bpf@vger.kernel.org, sched-ext@lists.linux.dev
In-Reply-To: <20261210203257.11814-6-ihor.solodrai@linux.dev>
References: <20261210203257.11814-1-ihor.solodrai@linux.dev>
 <20261210203257.11814-6-ihor.solodrai@linux.dev>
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
Date: Thu, 10 Dec 2026 20:45:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: resolve_btfids: NULL passed to qsort() in
  check_kfunc_variants()
--

commit 2eb3bd0d6cba733a705f5f4bde4804f2b6a7ea09
Author: Ihor Solodrai <ihor.solodrai@linux.dev>

resolve_btfids: Reject ambiguous kfunc variants

This commit adds check_kfunc_variants() to resolve_btfids to check at build
time that no two registered kfunc variants in vmlinux or a module have
prototypes that match each other under libbpf's matcher.

> diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/m=
ain.c
> index bd65fb4cf51d7..d0ed17fbbe82f 100644
> --- a/tools/bpf/resolve_btfids/main.c
> +++ b/tools/bpf/resolve_btfids/main.c
> @@ -1922,6 +1922,70 @@ static int sort_btf_by_name(struct btf *btf)

[ ... ]

> +/* libbpf rejects a declaration that matches more than one kfunc variant=
 */
> +static int check_kfunc_variants(const struct btf *btf)
> +{
> +	const struct btf *base =3D btf__base_btf(btf);
> +	struct kfunc_variant *kfuncs =3D NULL;
> +	u32 cnt =3D 0, cap =3D 0;
> +	int err =3D 0;
> +
> +	for (u32 id =3D base ? btf__type_cnt(base) : 1; id < btf__type_cnt(btf)=
; id++) {
> +		const struct btf_type *t =3D btf__type_by_id(btf, id);
> +		const char *name;
> +
> +		if (!btf_is_decl_tag(t) || btf_decl_tag(t)->component_idx !=3D -1)
> +			continue;
> +		if (strcmp(btf__name_by_offset(btf, t->name_off), DECL_TAG_KFUNC) !=3D=
 0)
> +			continue;
> +
> +		err =3D ensure_mem(&kfuncs, &cap, cnt + 1);
> +		if (err)
> +			goto out;
> +		name =3D btf__name_by_offset(btf, btf__type_by_id(btf, t->type)->name_=
off);
> +		kfuncs[cnt++] =3D (struct kfunc_variant){
> +			.name =3D name,
> +			.essent_len =3D bpf_core_essential_name_len(name),
> +			.id =3D t->type,
> +		};
> +	}
> +	qsort(kfuncs, cnt, sizeof(*kfuncs), cmp_kfunc_variants);

[Severity: Low]
Can check_kfunc_variants() pass NULL to qsort() here?

When a BTF object such as a kernel module registers no kfuncs, ensure_mem()
is never called, leaving kfuncs NULL and cnt 0.  Passing NULL to qsort() is
undefined behavior even with a zero count and triggers UBSan failures under
glibc's nonnull attribute.

Returning early when cnt < 2 (or guarding qsort() as symbols_collect() does)
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210203257.1181=
4-1-ihor.solodrai@linux.dev?part=3D5
