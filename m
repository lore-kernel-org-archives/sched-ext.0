Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956673;
	b=iyT7FOO0mtSp1H53tSCQNGSLKk1vSl2t5ua3bI3wG/4DF3uRi7WQ7NtPkXwHN4VbVUbz
	 Zy542O8O2NIC2HcvnMfmVJ0B4ldo4X+z+neP/8GFbXN6PaVpwlG74MkYTT8h+v8QvZDn6
	 WR/N81iLs63iOUVhP5LAb2gQQFJMJrEiuepsn/NF0dBrtH8pmJAPvf2KcAZXY5n8tIrjL
	 LFTFeXscjGK78hyPQq6JG/XWuI2SjlwoBJahYleluNdAQFbcYWRY0bBWFIAwX+PIGS9uM
	 G9DdrC05wTM6aocO4ulZD99KmpZz1YQkvoTxm168e3JYTE+Bwa9hAm9qKUAqfqFP5tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jdq+NEt2ggFfp5u2mhy3+0H+KMo0troIOTMPEChvxPI=;
	b=XjfKVbjrAz1EAaYbADkX9a5dTL13UvgD0UzVOjCL08/QOH7jeZa+rr6TglY3uw1zFJv3
	 1wWzYpzRajfrYgMrhbWFEm5tPm5iFF+CRAZJ9iFm9ZDUbxLot4pI0hM49CRW07XJGEboM
	 MqglH3wqWReYqygphlZZpwbRN54Gokn3fFH83RnPtxm6zA42/sTteeAimTPgEu1Z4o2UW
	 4jHZwTG21lQcvyp1rbYFG11ZcVNR3+QtYrup0QNpBCxQ8GJt1ffgTUiIvwbgMapCpl9kk
	 XSciw8y7VNtnzVWac5BX4e0AkaFSphsyfe2oUnaRSl/2F0mXWrAYRe2NvUQuOSwik0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daLcgkee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC05A606A31A
	for <sched-ext@lists.linux.dev>; Tue, 22 Dec 2026 16:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daLcgkee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D7AE1F000DC;
	Tue, 22 Dec 2026 16:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797956673;
	bh=jdq+NEt2ggFfp5u2mhy3+0H+KMo0troIOTMPEChvxPI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=daLcgkee89VPylf9QMGQuZxHaUhsJiogyDXO/pvBjo+vUwb9LS61pcOn+M3aV7QEF
	 UOZXTIgIomahWuieZaorU64S7ACffXZVqUh2CIsE50DMvOPGy9Xg5Tx843KiBdIJYG
	 3zvqH22iZtGvCYHb4YpYG5XETYlanlfPOKyRgjMR3a+gxIoOJS2FrDTofuyt67beKJ
	 cly5n87Jy8rBhNNQnD4kBLvuZ7XAqX+4N2hZZ25sBrDfnnwcla6UHZgcTPmD9ShyJS
	 Wj2uYh8mMbCUvP7H16EMaLFExKCmqmG5PMRr3PPdkGcMkLNbcbN90c/wE6a36aU2DD
	 SS8sfjPTUt0/w==
Message-ID: <sashiko-outbox-284594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 sched_ext/for-7.6] selftests/sched_ext: Fix
 select_cpu_dfl idle check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>, sched-ext@lists.linux.dev
In-Reply-To: <20261222161223.19160-1-cheng-yang.chou@linux.dev>
References: <20261222161223.19160-1-cheng-yang.chou@linux.dev>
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
Date: Tue, 22 Dec 2026 16:24:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/sched_ext: PID namespace mismatch in
  is_child_wakeup()
- [Low] selftests/sched_ext: fixed cpu_set_t ignores EINVAL in run()
--

commit 83c4504d8dd27de8d31f1721e20f765662d4410e
Author: Cheng-Yang Chou <cheng-yang.chou@linux.dev>

selftests/sched_ext: Fix select_cpu_dfl idle check

This commit replaces the broken task-name check in select_cpu_dfl with
wakeup and enqueue counters for forked children, skips the test when
fewer than two CPUs are available, and verifies that the scheduler only
exits on detach.

> diff --git a/tools/testing/selftests/sched_ext/select_cpu_dfl.c b/tools/t=
esting/selftests/sched_ext/select_cpu_dfl.c
> index 7e342c0cec653..8da3687912c1a 100644
> --- a/tools/testing/selftests/sched_ext/select_cpu_dfl.c
> +++ b/tools/testing/selftests/sched_ext/select_cpu_dfl.c

[ ... ]

> @@ -49,14 +51,25 @@ static enum scx_test_status run(void *ctx)
>  	struct select_cpu_dfl_ctx *tctx =3D ctx;
>  	pid_t pids[NUM_CHILDREN];
>  	int i, status, nforked =3D 0;
> +	u64 nr_wakeups, nr_enqueued;
> +	cpu_set_t cpus;
> +
> +	/* ops.select_cpu() isn't called for tasks that can only use one CPU */
> +	if (!sched_getaffinity(0, sizeof(cpus), &cpus) &&
> +	    CPU_COUNT(&cpus) < 2) {
> +		fprintf(stderr, "SKIP: needs at least 2 CPUs\n");
> +		return SCX_TEST_SKIP;
> +	}

[Severity: Low]
Can this single-CPU skip guard be bypassed when nr_cpu_ids exceeds 1024?

sys_sched_getaffinity() returns -EINVAL when sizeof(cpus) is smaller than
nr_cpu_ids bits, so !sched_getaffinity() silently ignores the failure.
If the test is pinned to one CPU on such a host, it runs and fails
instead of returning SCX_TEST_SKIP.

Growing the mask with CPU_ALLOC(), as in allowed_cpus.c:alloc_affinity(),
avoids the fixed 1024-bit limit.

> =20
> +	tctx->skel->bss->runner_pid =3D getpid();

[Severity: Medium]
Does runner_pid break when the test runs in a non-initial PID namespace?

getpid() returns a namespace-local PID, while is_child_wakeup() compares
runner_pid against p->real_parent->tgid in the initial PID namespace.  In
a container, this either matches no children and fails the wakeup check,
or collides with an unrelated host TGID like PID 1 and counts its tasks.

Capturing bpf_get_current_task_btf()->tgid from a SEC("syscall") program,
as in task_bpf_priv.bpf.c:set_target(), avoids the namespace mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222161223.1916=
0-1-cheng-yang.chou@linux.dev?part=3D1
