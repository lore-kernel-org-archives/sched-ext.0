Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620357;
	b=hbFtc8Z9a2xyxwg0NcNjmZx8fGJ1au51KGhXVqDG5jFG5pXNILRk2Jwi1IgATVf+/lky
	 GCwd80J5/ZYXbkMmErEAeYnBRQPIsP8e54SZ4hQvjECh0/U2ps2snZSrWt+MCKrFV71Ym
	 HwL10gFGtge2EmoS9JA9U9H2K05vCBDMYxTW6/cEj8W46Fe66GBTFxR1Zpd/GfrQ/z6PK
	 81+DHRsJ0LqC/7/54UX+xgQqo5ZJ8fS0IWr8yR5ifVimfICZzCG+UVXDbfbGPhSb3NTsB
	 XCcIVSyHyv+n/csveJEjKTBDktuZhAnutv+JyhfKAW6RwVmHVCVpfUmKNDvVs0Bo3FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iHJzBB7gJZJ33fZHWsd1Zr+YTxyoftkGDl9+U0IEtGc=;
	b=GzYNAkSHYJobh3aR0bJjlMELMram8nHgh8Br3+uDWETDoB1fPIxhEnD+XlZ3td2c9b/U
	 ToS7H0Xa5kWYuTPd3HGG6GotYV+M/gRBGIGXsIiLZ5RNhtscJLvdflOIA/VPgPFJUE2Oh
	 DaNYGrZ/eZ4Wsv7qk//YDaY5CFJH9OHQJqEzkIZxgpngXVtKa6xX4V/rsWfegetsLRY2j
	 yfRVYPGc9+TwUilDYkYV7eXdGY3m1ExaKMaPQ69IJKKXdB2QJ/YMlsMJE9z0qmb8Grd1T
	 EI0+meCuXfPGX4gOU7GN0YgjhV4E3HwDBdoKtbRk0X93umrUW3gIKCJP9Nc5h2jJozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRk5yITJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C2F606A32D
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 18:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRk5yITJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B07521F000D9;
	Fri, 18 Dec 2026 18:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620356;
	bh=iHJzBB7gJZJ33fZHWsd1Zr+YTxyoftkGDl9+U0IEtGc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XRk5yITJvpiSJzhRoY0Ykx2Vaii05aaOwLlNoj35VflS1D4j+S+97FSN13ulG01+3
	 m8MSIJPgxF5wgiOvc+7w/ibFVZsxF9qYhQeEzOab8p8H/cL5wN6ERWPgKjJNO1HPnU
	 +k81Undr83xULXdCUE+ppRDWv7Ge4ssIXHaTsaCirTI82qZkQ6jGw/grJ76DW897ie
	 Hfd+7oAZ/WVHIynxnDqhnXXNCsA7l6nXPF/CNEfWDrcWqDcdOWJJKG9XCMtnbUGEzl
	 KsZ9HChTdK5tWmjCy/ajtE7mv69IoUXqro8gx9VuLz92VBdjzfcn4XiFDmXl5spRPU
	 gblRp9x2yOhBQ==
Message-ID: <sashiko-outbox-278464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/2] selftests/sched_ext: Add skel and attach
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>, sched-ext@lists.linux.dev
In-Reply-To: <20261218185234.19850-2-cheng-yang.chou@linux.dev>
References: <20261218185234.19850-1-cheng-yang.chou@linux.dev>
 <20261218185234.19850-2-cheng-yang.chou@linux.dev>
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
Date: Fri, 18 Dec 2026 18:59:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/sched_ext: SCX_SKEL_SETUP() leaks opened skeleton on
  load failure
--

commit 77ff04576ac248e37e306e7fb875d539b38f0863
Author: Cheng-Yang Chou <cheng-yang.chou@linux.dev>

selftests/sched_ext: Add skel and attach helpers

This commit adds SCX_SKEL_SETUP(), SCX_SKEL_CLEANUP(), and SCX_ATTACH()
helper macros to scx_test.h to deduplicate BPF skeleton setup, teardown,
and struct_ops attachment across sched_ext selftests.

> diff --git a/tools/testing/selftests/sched_ext/scx_test.h b/tools/testing=
/selftests/sched_ext/scx_test.h
> index 8490b01fff74f..74a16c9f91b4c 100644
> --- a/tools/testing/selftests/sched_ext/scx_test.h
> +++ b/tools/testing/selftests/sched_ext/scx_test.h
> @@ -108,6 +108,46 @@ void scx_test_register(struct scx_test *test);
>  #define SCX_ASSERT(_x) SCX_FAIL_IF(!(_x), "Expected %s to be true (%lu)"=
,		\
>  				   #_x, (u64)(_x))
> =20
> +/*
> + * SCX_SKEL_SETUP - Define the common setup() callback of a test whose
> + * scheduler skeleton is "struct @__name", from <@__name>.bpf.skel.h.
> + * It opens and loads the skeleton, runs SCX_ENUM_INIT() and passes
> + * the skeleton to run() and cleanup() through @ctx.
> + */
> +#define SCX_SKEL_SETUP(__name)							\
> +static enum scx_test_status setup(void **ctx)					\
> +{										\
> +	struct __name *skel;							\
> +	skel =3D __name##__open();						\
> +	SCX_FAIL_IF(!skel, "Failed to open");					\
> +	SCX_ENUM_INIT(skel);							\
> +	SCX_FAIL_IF(__name##__load(skel), "Failed to load skel");		\
> +	*ctx =3D skel;								\
> +	return SCX_TEST_PASS;							\
> +}

[Severity: Low]
Does this leak skel when __name##__load() fails?  SCX_FAIL_IF() returns
SCX_TEST_FAIL immediately without calling __name##__destroy(skel).

In runner.c, run_test() skips test->cleanup() when setup() fails while
main() keeps running the remaining tests in the same process, so the
opened skeleton stays allocated until the runner exits.  Destroying skel
before SCX_FAIL(), as enq_cpu_selected.c does in setup(), avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218185234.1985=
0-1-cheng-yang.chou@linux.dev?part=3D1
