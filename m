Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670556;
	b=xe7+fCPRqmh4BMn8K0sWuiZmjDwstS9Tk0J3JNESoYAhNpA0J7L2N4MEbu2EMFuTCDT/
	 G3K6PYyOzRn594LNSkdbYCkRjldY0Cvgwehc146K5asOtEVloT6WbQUEQ6h4ag6wGnTvF
	 Ns0TP+yX/S+XP04FFWlXxJgqj23I4dlA6W9Z3wMmga5mADbWcZSoaxK/IWL85baoiU5Pg
	 6Mf1xS3CcMvu/h9V6VmX+HK+8VoUw2ZxwvOBCs1Fo5qLYA8+4vrjZ4PRVARJ+TvSyoXMX
	 yzTyTuLukLFZkY7neR2ZoUbhe6C8Um2JoY5kGTxCe+ETFZqKr8GpXItJktluYSRKDjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xAwKST/6GbSUG7kBBf63G53d5W3Vpg12eG2CxF0dbiY=;
	b=M6J/d9WrZzC+ZE8loksYLBl+MwITxwlIedvbh1S3C4ER894X7LUvF3ppzrEDTKXIfEUR
	 NbHbtsGRQmQ+TM8LwZkThxPltKdT8+zm5Ger4uvUK2BIiSNWCNWgRZxIic01EM+HXL3Lm
	 EzoXjE5O17GyWP2UMRlqdRnx564nCxfz2LxP0n4cc3N7cFSxNMuWYtZaf/ip6Gp2bPBzY
	 JuoqMyuZCq4siUwQwtMHoRhs/AA/QzpCwjlPKJ4H6y/n7KfM37sLY+CueiPj45cok0yMm
	 YCQV1g8C4OogpelYAJjpb/a29FtZ2LTz3OiMZDSeC8crtD5rSiPeo4YndXAOTwhstgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+1bDGZv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB293606A331
	for <sched-ext@lists.linux.dev>; Sat, 19 Dec 2026 08:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+1bDGZv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47C111F000DB;
	Sat, 19 Dec 2026 08:55:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670556;
	bh=xAwKST/6GbSUG7kBBf63G53d5W3Vpg12eG2CxF0dbiY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=j+1bDGZvLVmAECIomgra7cczvxeUjdjXrknfiw3a4O28cDmAWh5HNece4pxUJSh9P
	 9MttyshFzGGILTDzoIKwgRko6WUxNJH4P9hKw6EhOnSQMrR2+M513Dk1u+LyV5aHyv
	 Gpa6R0wKo8nsdEdspgOSwp6j6rwVrxsI5+VPNF/bUyy9inrv+hG2xbw49/MupC5TX4
	 pLHU9JanZuTjcsy8TdT0K75GyxQqwlQ0YD6cVpT/KjyTzJZFZkzcxwSehjsUgDjYWq
	 USvpIVS6xWUcEQnl1V5DxTLfJTQx8zUvJygm0auzZC0DpXsEdN4bjQAThcQj8HEWZq
	 Fofh2Xe2Sq+MA==
Message-ID: <sashiko-outbox-279242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH sched_ext/for-7.5 1/2] selftests/sched_ext: Remove
 duplicate bad DSQ test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>, sched-ext@lists.linux.dev
In-Reply-To: <20261219084908.48108-1-cheng-yang.chou@linux.dev>
References: <20261219084636.47800-1-cheng-yang.chou@linux.dev>
 <20261219084908.48108-1-cheng-yang.chou@linux.dev>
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
Date: Sat, 19 Dec 2026 08:55:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/sched_ext: removing bad DSQ test drops FIFO
  bogus-DSQ coverage
--

commit 25fc228ea23d5a84565d4aa1224c2fbc2e0c8b2a
Author: Cheng-Yang Chou <cheng-yang.chou@linux.dev>

selftests/sched_ext: Remove duplicate bad DSQ test

This commit removes the select_cpu_dispatch_bad_dsq selftest from the
sched_ext test suite and Makefile, treating it as a duplicate of
ddsp_bogus_dsq_fail.

> diff --git a/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_ds=
q.bpf.c b/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.bpf=
.c
> deleted file mode 100644
> index 2a75de11b2cfd..0000000000000
> --- a/tools/testing/selftests/sched_ext/select_cpu_dispatch_bad_dsq.bpf.c
> +++ /dev/null

[ ... ]

> -s32 BPF_STRUCT_OPS(select_cpu_dispatch_bad_dsq_select_cpu, struct task_s=
truct *p,
> -		   s32 prev_cpu, u64 wake_flags)
> -{
> -	/* Dispatching to a random DSQ should fail. */
> -	scx_bpf_dsq_insert(p, 0xcafef00d, SCX_SLICE_DFL, 0);
> -
> -	return prev_cpu;
> -}

[Severity: Medium]
Does removing select_cpu_dispatch_bad_dsq drop the only test covering
non-vtime scx_bpf_dsq_insert() with a non-existent DSQ?

Unlike this test, ddsp_bogus_dsq_fail calls scx_bpf_dsq_insert_vtime(),
which sets SCX_ENQ_DSQ_PRIQ.  When find_dsq_for_dispatch() falls back to
the built-in global DSQ, scx_dispatch_enqueue() independently calls
scx_error() for using vtime ordering on a built-in DSQ.

Because ddsp_bogus_dsq_fail only checks uei.kind =3D=3D SCX_EXIT_ERROR with=
out
inspecting uei.msg, it would still pass even if find_dsq_for_dispatch()
stopped reporting an error.  If consolidating these tests, should
ddsp_bogus_dsq_fail cover both FIFO and vtime insertions or verify uei.msg?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219084636.4780=
0-1-cheng-yang.chou@linux.dev?part=3D1
