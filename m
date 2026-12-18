Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620494;
	b=tEZfcpzqPGVPlW3SkqoKYke4FhJwteW/CtToS4FMZLUiFdhZNB+7oeW0fhywT48ruFel
	 eWZ9O7KAXeXzalNmQYooSJvHuntmckNgZOZ1iDybXH0j7FTmIIR01Abz4KDuCuvEQ52RJ
	 /1JJ6XGEwZKiL9d2IlQNeSywFR3ShHOq26ao/NUkBcPYGxVpcjlCtqu+d/SeMBKUZNHze
	 NI+fpFdW9EaXXvJvU73+5qcq09sL1jtRLfRt480C46oxQumWgFpj/SOXDQHvsSZ7laPh5
	 Stx6Csy6rvuT0ciogFdyejlH5TBHs7VQIaGVw/iaqxtiQ7tgBJhIOam4mluDJXH4zAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620494;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EIROVOZastqkjTTzl0f25bcjEs1XDB3Z8MREMXtSXCQ=;
	b=GEYitGsNilb6nH4sSD7/WO+wT9PzYqpKA8YHzp4Hpw4Xc5RhAu0Tu2PG8N+ZltGtOyAM
	 z5Qh3iX4LWVG/gKT9AsxVpJA07hvnH3xXe/G8b6s/HizBjeJiDSyezRaOFZ8oZsSzQ+1M
	 1/5EKmFwg3yhowTxX5Scrp7dpUEijQdqn0qH8YTGu5rxU1IeXkcBhMomeEIbOiR0xWGJe
	 N8FX7NBZUVfSfCi4G5NEAJXKIgdmkpdJXXUJDFT2l+Vpwix6Jbh40V0ZbolVIGKyMW3Lm
	 CX2l8NPieaAFp36dtFp7MmNgxmPAEhBJ9tQyE2CppB5zY1ACwggPtB8Phe6n2bzAsEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1nnVz3T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CBD606A32D
	for <sched-ext@lists.linux.dev>; Fri, 18 Dec 2026 19:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1nnVz3T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213001F000DA;
	Fri, 18 Dec 2026 19:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620494;
	bh=EIROVOZastqkjTTzl0f25bcjEs1XDB3Z8MREMXtSXCQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=a1nnVz3Tal8/hIuaXP8GQd1enQ39VxkCr8baOvZSFpe6OqRLcBGDilXsAYGqYdT0r
	 F1jdczV+NF3V58CpChpOr+uzi81VjqYDNKap+N7uzTMYRzLfX3jDkl+ShII2/IWuu5
	 z7MZFDorf/mKcj1Aoqjw2Og1qDI+oEEX1a3x2chA75LU4z2Jd7JX2qc1zpbUOxQiRX
	 lKIlqDlgmcRh89IQ3/MWp0iA8OIcMza7L/r5MbIKSlO/3vCJ16rqGyjABHBY1iNrOX
	 r/L46TW/1PQToIHu7Te/4pZ2C2AGN0w+21WVKfra2NBXFwAX0Lpx0eglDxd0r+7mmd
	 r8XF/g0ZZtJeg==
Message-ID: <sashiko-outbox-278466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] selftests/sched_ext: Use the new helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>, sched-ext@lists.linux.dev
In-Reply-To: <20261218185234.19850-3-cheng-yang.chou@linux.dev>
References: <20261218185234.19850-1-cheng-yang.chou@linux.dev>
 <20261218185234.19850-3-cheng-yang.chou@linux.dev>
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
Date: Fri, 18 Dec 2026 19:01:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/sched_ext: missed helper conversions contradict commit
  message
--

commit 45591cdcf9e3d33e26c204bc8b5c0ce8e6f7f8c0
Author: Cheng-Yang Chou <cheng-yang.chou@linux.dev>

selftests/sched_ext: Use the new helpers

This commit converts existing sched_ext selftests to use the SCX_SKEL_SETUP=
(),
SCX_SKEL_CLEANUP(), and SCX_ATTACH() helper macros.

> Convert the existing tests to the new helpers so that the copied
> boilerplate is gone and new tests have in-tree users to follow. A test
> is converted when its setup(), cleanup() or attach step matches the
> corresponding helper verbatim.
>
> SCX_ATTACH() reports "Failed to attach scheduler". Six sites in
> ddsp_bogus_dsq_fail, ddsp_vtimelocal_fail, dsp_local_on, enable_cmask
> and init_enable_count reported "Failed to attach struct_ops" before,
> so the attach error message is now uniform.

[Severity: Low]
Were a few matching sites missed in this conversion?

In tools/testing/selftests/sched_ext/rt_stall.c, run() calls
bpf_map__attach_struct_ops(skel->maps.rt_stall_ops) followed by
SCX_FAIL_IF(!link, "Failed to attach scheduler"), which matches
SCX_ATTACH(skel, link, rt_stall_ops) verbatim.

In tools/testing/selftests/sched_ext/peek_dsq.c, run() still attaches
skel->maps.peek_dsq_ops and prints "Failed to attach struct_ops" on failure,
so the attach error message is not yet uniform; declaring link at the top of
run() would allow converting it to SCX_ATTACH(skel, link, peek_dsq_ops).

In tools/testing/selftests/sched_ext/dequeue.c, setup() also matches
SCX_SKEL_SETUP(dequeue) apart from printing "Failed to open skel" instead of
"Failed to open".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218185234.1985=
0-1-cheng-yang.chou@linux.dev?part=3D2
