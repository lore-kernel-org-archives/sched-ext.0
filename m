Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831610;
	b=jAAMjD1IW3T3toGw+pKqkFTPL2iPPYjM3AYtbLLatlJOaO+NPzPORBDGn9uYKW36W0Y9
	 yiOWjrcOSZi4YqbAtPX6QVMyaYsaMd8S0HXsSy1dVGyaRksMoZqpymuex/GNFPB51sSFa
	 cwyCHektEkwWZb47YaW6RPTsvYV6rHQ3iqrN/Wn45Zl+XkK/LebtItHhjSxqeenLUKLSn
	 y+O9353oAcO/vQFF+8pSGzYlavSzrQ9YFhaktOYTS7qiVuauMaXpOLdELo9c25xe1vseZ
	 NHmZ/t2U6SQjX+Ni2Nv1GOQ+tnCmOIZp4kaucZh50zqIDtnbQI6482lucOLiV5bpA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831610;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wUBMXhYnhAMlPV+ETDlSwjTsjeuJfz9GSRAR3wHhLkk=;
	b=wCl+qzKhuuxwM6+M+6+Gw2NXXYI78gEYLlTKRtUORUtfjcMYkfEa0nkA+r1HXXSIknKn
	 qayen3V2J7KJqqNJ3I/RIouek5B/XvKtZlgK3dgtg3IzES4hHZd/trwPMeZ3v+ldYJDvp
	 gtrcdtjscAnBDkNdnPrdfQeBWzOF5MgMUG5z1W0BTOrOymq3/i7BBP6Ard+fvP74ZKV4x
	 seOtZuodopry/8cdN9/GK8VsO3tYI0dUrp+c0eH7juAE2pDifnG4QGjbtOzArxhEWv6tL
	 riLwfFdHm3IIkHrzSG2iDSTZXeV3keLonDqLecLEWHcSCpqvzC+luulj4BEDjdRq2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbO1M6h8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB53606A32D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 15:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbO1M6h8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 375031F00936;
	Wed,  9 Dec 2026 15:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831610;
	bh=wUBMXhYnhAMlPV+ETDlSwjTsjeuJfz9GSRAR3wHhLkk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TbO1M6h8wO1kwJfu5rtSOkTbdWkwODqL6f3M6A9Uzw/0AnY4OOv/cMhnl09o01LcC
	 ni6H0TEv5JWhlByHx55+gNMy0t8iKLU1TxX3mzjteEO/sRieGs5IshUzqadYXjHkMb
	 keymqof/xHLdUwJGox5VQPKbXpGX2F/D6NEs49aSDgd39FU0rfNrTRS3wKoHnN1Uqu
	 TPvusCBSjoTRIFoULG5Ujkp4HpZASZkytcfrDQcMdsZ7WJidZ8CkBtTj1p1Uq/FzNa
	 n4pjOmfgLUZrFeeJnQIY0tdhx1PrZgVPVFBD+H4nU6lcwU0TUM3qmJp5LrCBHM0wZg
	 /R+ycMQ2OyCPw==
Message-ID: <sashiko-outbox-259104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/7] selftests/sched_ext: Share common test helpers
 in util.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261209154450.1281432-3-changwoo@igalia.com>
References: <20261209154450.1281432-1-changwoo@igalia.com>
 <20261209154450.1281432-3-changwoo@igalia.com>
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
Date: Wed, 09 Dec 2026 15:53:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/sched_ext: missing BPFOBJ order-only dependency for
  util.o
--

commit f2b62af59a1d3f4da000ccbff98b6658294b7144
Author: Changwoo Min <changwoo@igalia.com>

selftests/sched_ext: Share common test helpers in util.c

This commit moves shared cgroup ID lookup, monotonic clock, and sleep wait
helpers into util.c, and adds scx_test_set_policy() and scx_test_run_prog().

> diff --git a/tools/testing/selftests/sched_ext/util.c b/tools/testing/sel=
ftests/sched_ext/util.c
> index c93fc5df552dc..fbcc1cf6894cb 100644
> --- a/tools/testing/selftests/sched_ext/util.c
> +++ b/tools/testing/selftests/sched_ext/util.c
> @@ -3,6 +3,8 @@
>   * Copyright (c) 2024 Meta Platforms, Inc. and affiliates.
>   * Copyright (c) 2024 David Vernet <dvernet@meta.com>
>   */
> +#include <bpf/bpf.h>
> +#include <bpf/libbpf.h>
>  #include <errno.h>
>  #include <fcntl.h>
>  #include <sched.h>

[Severity: Medium]
Does $(SCXOBJ_DIR)/util.o in tools/testing/selftests/sched_ext/Makefile now
need $(BPFOBJ) as an order-only prerequisite?

With <bpf/bpf.h> and <bpf/libbpf.h> added here, util.o depends on the libbpf
headers installed into $(INCLUDE_DIR)/bpf by $(BPFOBJ).  Since
$(OUTPUT)/runner lists util.o and $(BPFOBJ) as sibling prerequisites, make =
-j
can compile util.o mid-install and fail on missing or truncated headers.

Adding $(BPFOBJ) to the util.o rule, matching $(SCXOBJ_DIR)/runner.o from
commit 9b3c11a867a8 ("selftests/sched_ext: add order-only dependency of
runner.o on BPFOBJ"), avoids this parallel build race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209154450.1281=
432-1-changwoo@igalia.com?part=3D2
