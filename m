Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935780;
	b=F5usdA+IwSLjmAI/B7obaSV6YcLebnv67cxz2QDwgIJBf0KofgOydB3zv0KNn+Bmv+fn
	 L8eJGl51TOPpnYPyFNhJVr0GDwgARLf+EltdB4ymVdGwKwJYcRmgt4rO/iw9hvYGA/y7p
	 BVhiYdX7BYWD/EFMSwnn/eGq9su808b5Yf+AW8uJx7PHisw7k/FTAY1h8MjXI+71RvB4c
	 NbCPna8nCCBtyJHZiwfzI8rIy/th/Nmr1byl+5mQ8QBFoNfhtC2mSCtvRapZQZFEcVPKc
	 QUUX6eNY5O4L7FRGcoAq2odKj4PqnX6+nwTwwZ7iG4Vs/ETf1CGFZkeUmPjMAFEgHuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lHubE7IlXpttepgB91nau80z85ErO0meK60NAvK4s8Q=;
	b=WalkDS2nOZdNlN8bT3+vUXpzA9XolaEFQVAaljgSmfoxMDNpCMcAEX8EJiAMSqWTMSxV
	 e5PZnBVHAQSi8+pcmtI8wGCPh1f6WqDd5TVaUV/GEq6YADbngriHGgUNS3hPjJH/Jk35V
	 Hld0X7AJtX3K4whWJvNlZpk2wzQYDaT+FEtesNgKDAQcyWzzuKsPlhcOZiGUce2apCTQm
	 3XMS73LJsRWWxbahFs++RGmrk1fk8qLaz3fW8ryM1C3chbUAbz+20T7ZPME538aLMjjOe
	 +uk67/95wj+2N+KIC3ciE6ysxe5LnzenWv2EpyAdA0Q+XlHz/ja6jNes90HwFHRTZmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oChgpmmd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3501606A31A;
	Thu, 10 Dec 2026 20:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oChgpmmd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5493D1F0092B;
	Thu, 10 Dec 2026 20:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935779;
	bh=lHubE7IlXpttepgB91nau80z85ErO0meK60NAvK4s8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oChgpmmdl+ofOX1UJQOOa7+pmmEq+2sdCKIyqV4acO3G+u2U9LMLVgK0pS1SnRHio
	 Sev2a7Con+Uo64IoiPG8GTnHUmoesAQluVqA4PTfWyAHoVGnEWr1ilqcXNM3Qd3CtQ
	 x6QqnR5PyrojvZuR026ezoZI59tjyftst9afaeyUxLVIjFS37SJ5Vg8DiDHHkqkacL
	 u5V4BATx3XmhRv8Wtztj5L4VgVIGzz89atyMY/UpQMgTzf3IWXSYi6BYbHJ7frsQwI
	 VZINNaEsrCtt5oViJTREBu3Jzc6dS4t4oELjYii8NEKAbcLubf7MH2OWe6Lk7BaRYe
	 Etyog19VcO5Ow==
Message-ID: <sashiko-outbox-262056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 2/6] sched_ext: Prefer ___v2 kfunc names in
 compat.bpf.h
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ihor Solodrai" <ihor.solodrai@linux.dev>
Cc: bpf@vger.kernel.org, sched-ext@lists.linux.dev
In-Reply-To: <20261210203257.11814-3-ihor.solodrai@linux.dev>
References: <20261210203257.11814-1-ihor.solodrai@linux.dev>
 <20261210203257.11814-3-ihor.solodrai@linux.dev>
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
Date: Thu, 10 Dec 2026 20:49:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched_ext: mismatched compat guard in scx_bpf_reenqueue_local()
  wrappers
--

commit 3d512e9a55505e0406a5616e5a74711156eed8ba
Author: Ihor Solodrai <ihor.solodrai@linux.dev>

sched_ext: Prefer ___v2 kfunc names in compat.bpf.h

This commit updates compat.bpf.h to try ___v2 kfunc names before the
___v2___compat fallback names so sched_ext BPF programs resolve the v2
kfuncs with both newer and older libbpf.

> diff --git a/tools/sched_ext/include/scx/compat.bpf.h b/tools/sched_ext/i=
nclude/scx/compat.bpf.h
> index 254882bd8ce61..fcbf7908defda 100644
> --- a/tools/sched_ext/include/scx/compat.bpf.h
> +++ b/tools/sched_ext/include/scx/compat.bpf.h

[ ... ]

> @@ -506,23 +513,32 @@ static inline bool __COMPAT_has_dsq_reenq_task(void)
> =20
>  /*
>   * v6.19: The new void variant can be called from anywhere while the old=
er v1
> - * variant can only be called from ops.cpu_release(). The double ___ pre=
fixes on
> - * the v2 variant need to be removed once libbpf is updated to ignore __=
_ prefix
> - * on kernel side. Drop the wrapper and move the decl to common.bpf.h af=
ter
> - * v6.22.
> + * variant can only be called from ops.cpu_release(). Older libbpf can r=
esolve
> + * the v2 variant only through the extra ___compat suffix. Drop the wrap=
per and
> + * move the decl to common.bpf.h after v6.22.
>   */
>  u32 scx_bpf_reenqueue_local___v1(void) __ksym __weak;
> +void scx_bpf_reenqueue_local___v2(void) __ksym __weak;
>  void scx_bpf_reenqueue_local___v2___compat(void) __ksym __weak;
> =20
>  static inline bool __COMPAT_scx_bpf_reenqueue_local_from_anywhere(void)
>  {
> -	return bpf_ksym_exists(scx_bpf_reenqueue_local___v2___compat);
> +	bool v2 =3D bpf_ksym_exists(scx_bpf_reenqueue_local___v2);
> +
> +	/*
> +	 * Without the barrier, clang folds || into a bitwise OR of the two ksym
> +	 * addresses, which the verifier rejects.
> +	 */
> +	barrier_var(v2);
> +	return v2 || bpf_ksym_exists(scx_bpf_reenqueue_local___v2___compat);
>  }
> =20
>  static inline void scx_bpf_reenqueue_local(void)
>  {
>  	if (__COMPAT_has_generic_reenq())
>  		scx_bpf_dsq_reenq___compat(SCX_DSQ_LOCAL, 0);
> +	else if (bpf_ksym_exists(scx_bpf_reenqueue_local___v2))
> +		scx_bpf_reenqueue_local___v2();
>  	else if (__COMPAT_scx_bpf_reenqueue_local_from_anywhere())
>  		scx_bpf_reenqueue_local___v2___compat();
>  	else
> @@ -541,6 +557,10 @@ static inline int scx_bpf_reenqueue_local_from_anywh=
ere(void)
>  		scx_bpf_dsq_reenq___compat(SCX_DSQ_LOCAL, 0);
>  		return 0;
>  	}
> +	if (bpf_ksym_exists(scx_bpf_reenqueue_local___v2)) {
> +		scx_bpf_reenqueue_local___v2();
> +		return 0;
> +	}
>  	if (__COMPAT_scx_bpf_reenqueue_local_from_anywhere()) {
>  		scx_bpf_reenqueue_local___v2___compat();
>  		return 0;

[Severity: Low]
Should scx_bpf_reenqueue_local() and scx_bpf_reenqueue_local_from_anywhere()
test bpf_ksym_exists(scx_bpf_reenqueue_local___v2___compat) directly instead
of calling __COMPAT_scx_bpf_reenqueue_local_from_anywhere()?

Both wrappers already check scx_bpf_reenqueue_local___v2 right before, and
barrier_var(v2) prevents clang from folding the duplicate check.

When scx_bpf_reenqueue_local___v2___compat resolves with older libbpf, both
targets of that branch are marked seen, so
bpf_opt_hard_wire_dead_code_branches() does not remove it before JIT.

Guarding scx_bpf_reenqueue_local___v2___compat() with a composite predicate
also relies on the preceding branch to avoid verifier rejection and goes
against the comment in scx_bpf_reenqueue_local_from_anywhere() about
testing each ksym in its own branch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210203257.1181=
4-1-ihor.solodrai@linux.dev?part=3D2
