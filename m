Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935491;
	b=dEg30h7/t6rrUv36ny3TPxeY4+oNLZAr8aQ0sW7+R8rF0yLeY+Kd3BvlCPwAteJv9j7S
	 VkatzoEOx7BcdSal4kVsLUWspQTVviGeXRcoi306L+kHV1Q2XkRJwgnT0E+re+ba8AQGe
	 pS846ETg8w5pF/0p8qnEpbNqKAbEgCb3h2B2ed1cMKijiV3ljLbSuLB3ZZomvifGtz5Sm
	 Zhnovv4XmfZi3Qa4EMQ5fOJc8Vc8L4Mg75TQbe4vr2OCUmlajSmBcHbeHeLRHQumxFkmj
	 SN7mKXT1SerXaT/QjNP/8c8O8R4AHSbBL39VFC9djcPihVjzkm9nteFagViEC7/3jEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935491;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Va/iM0o2Hvjm+ZFFqyJBVCvl671pIFfv4UwJqDSQw8U=;
	b=2hl+sNX1cl9C+V3NU4y/esbFvqrYl0sjWFUaDEX4ojkYDCTLg2bebj7c7Bl5DpjSkmTh
	 rW/3p3QG0MXwwuJ0JAfJiMZa9H0xD6UKmqqNh+YguvXbm5YLlwX/6F1cBHJ6fkYwS7MvG
	 FMlf+aL95nbm14HbGUmkYbL25kviSKA1nrs2JCOB/qRKJDUwKqNYXpiOGf5t1CufkiH3q
	 5LGdDV52iAEYb+hQJHPNIz06ZkFcQHcBFFz1jIjUwycoXTdC1AO9pZ0aD86dtH3KjZ7oY
	 iAlUCGGpCASOR4zYgIMbPjofvcVa6it4MAN3jZemFWfWKz6YAmNDi+sbqNZADI27JMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDBUqVc9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF298606A32D;
	Thu, 10 Dec 2026 20:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDBUqVc9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6551F0092B;
	Thu, 10 Dec 2026 20:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935491;
	bh=Va/iM0o2Hvjm+ZFFqyJBVCvl671pIFfv4UwJqDSQw8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KDBUqVc9YTGIUZY7JJtAD/7IcsQLoz4lcYtjIo6fA7nfFJgkdatJI7ah+Tf1goSc0
	 +8OqR4ovW/ZEgcZlmpv5vSw5XjSngT4DD6z3qXbpm1Y4kTkls4uwRwRzBVzfIV8V1/
	 kJFsh+eFloIGCvUJlU9ghyx1bgybI+3BVdfaixggyw05GapuUPQqYX3ruGQbFizPi9
	 E5cp6/j/JOhvk2o2SDZ93EqaB1jZ7KzZFrshOwZckYioHmE7/Ub+507VxLMF5ar5TR
	 2cOS0CHF6nNUjmXuTNF9GLveMoebLaQWY23Hs/rR+xPni2FeBAz6w/jlNd2kYnwsjq
	 X71NHiHewsEBQ==
Message-ID: <sashiko-outbox-262048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 4/6] selftests/bpf: Test kfunc variant
 selection by prototype
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ihor Solodrai" <ihor.solodrai@linux.dev>
Cc: bpf@vger.kernel.org, sched-ext@lists.linux.dev
In-Reply-To: <20261210203257.11814-5-ihor.solodrai@linux.dev>
References: <20261210203257.11814-1-ihor.solodrai@linux.dev>
 <20261210203257.11814-5-ihor.solodrai@linux.dev>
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
Date: Thu, 10 Dec 2026 20:44:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: test_kfunc_variants() missing env.has_testmod
  skip check
--

commit f758dc2dbd43d93cb5f0a4ecebcad797a8aab9a3
Author: Ihor Solodrai <ihor.solodrai@linux.dev>

selftests/bpf: Test kfunc variant selection by prototype

This commit registers two bpf_testmod kfunc variants differing only in
their struct pointer parameter type and adds a kfunc_variants selftest
checking prototype-based kfunc resolution and unresolved __weak symbols.

> diff --git a/tools/testing/selftests/bpf/prog_tests/verifier.c b/tools/te=
sting/selftests/bpf/prog_tests/verifier.c
> index 2a96a3fb6e62e..09c800acca563 100644
> --- a/tools/testing/selftests/bpf/prog_tests/verifier.c
> +++ b/tools/testing/selftests/bpf/prog_tests/verifier.c

[ ... ]

> @@ -227,6 +228,8 @@ void test_arena_kfunc_jit(void)               { RUN_T=
ESTS(arena_kfunc_jit); }
> =20
>  void test_cb_refs(void)                       { RUN_TESTS(cb_refs); }
> =20
> +void test_kfunc_variants(void)                { RUN_TESTS(kfunc_variants=
); }

[Severity: Low]
Should test_kfunc_variants() check env.has_testmod and skip with a
reason when bpf_testmod.ko is not loaded?

kfunc_variants.c references strong __ksym kfuncs defined only in
bpf_testmod.ko, so when test_progs runs without the module
(env.has_testmod =3D=3D false), bpf_object__load() fails with -ESRCH on all
three subtests instead of skipping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210203257.1181=
4-1-ihor.solodrai@linux.dev?part=3D4
