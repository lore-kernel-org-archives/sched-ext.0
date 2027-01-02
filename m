Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891608;
	b=OVZzvr2bxHS71f5spAC7CkTGBGfVxolPLv9WqDO4IaQ1FDV0mlDWUnPDfQBssus3FSQ7
	 4mqsJW88JerdVQ5ZtkntYtpvYRmyqSgmFyxJ3oCAdCAX3jsbXBIxs6Xt7L+ol4CsDK17M
	 JeuIugQ1vRlD/LunAbgngIuWS9lq0iyTmNWvYR/0g1s1U3A9KY9XsLK5t/mQLI9V/No3v
	 2ivbIIV8RQ3FSWVNST3bPd/ezxR5FGGxw+XJszR1mhbAwrlwP4umpgrGsq35DPThv5diz
	 CneDQzLatl45jLsJkp1nALQiwmHogKEIOSBlRo7sF/1/hCvhUru1TpyfuTuflYbSZZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891608;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jqo4KO9t2KYLz4e+e9fLMwQiKNaBxECMabsa+CaWnqA=;
	b=0eWcQEW61gRZTOSf/DkR9F7u+/tK7FhgkHCUItZlgMHKE6yL44Ha5PhVbYiDn7qKjnE2
	 CXIegjPJuGo9Raj1XFXU/8ZtQzEAo2f3WJ6OKL3/sh2QchexKRRt8EpN6V/wXvmusS1Vr
	 BjljOZlBaXMJhKKPFLASUy202nBd5A7+fgpSRWyWDR6+a5XX/udgIImeF7C/zXG8w40HV
	 PLCEkOOhz1fH3cdle/6+MTmwaXpxfUXwDOu+3G8cerD/4njmHvVcJUIDcCWRJIgS0hcvd
	 V3w5p0qhyJCFmmbaoBNKw+rrpY6oALaBEfB8sbahF6n1FcHuncI75B4+KmTE94S20RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7t+Z4qq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1611606A31F
	for <sched-ext@lists.linux.dev>; Sat,  2 Jan 2027 12:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7t+Z4qq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89E801F000C4;
	Sat,  2 Jan 2027 12:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798891607;
	bh=jqo4KO9t2KYLz4e+e9fLMwQiKNaBxECMabsa+CaWnqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P7t+Z4qqR8jC5VU6d4KDdQV00x4N1tNzK0QBBW60AnNbvly6CKa8da2uLxFR2Oy+z
	 mGL7/eLSNay11g85VfJo5jgk4VY2JCHlckPqV3x8qrqmHbOoDl/cNoIZzZfic22fvY
	 b88fn+u/2juRhNFCdtcUm3gGkftHLMKO7ZAsm+3Jow+Xa0t6WMWkSKALo7QZJFXDGd
	 w557R/nvPy/VXqXeN+D+twvyOx43tzWfap2iGyJoT45yks8V1+NsOtMzJ8OH/Kn7BB
	 CLMUx1J9ugqYYpPr9XMhzknvoR8InJfW2AzYm1zuTbAdZ4VKzbC8lkBxUiPUh7+D8k
	 E2oACk7mecrjA==
Message-ID: <sashiko-outbox-295395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] sched_ext: avoid non-atomic full-mask writes to
 idle_smts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fedor Truntsev" <ftruncev@gmail.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20270102-scx-idle-smt-atomic-v1-1-d868bc2dcf83@gmail.com>
References: <20270102-scx-idle-smt-atomic-v1-1-d868bc2dcf83@gmail.com>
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
Date: Sat, 02 Jan 2027 12:06:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched_ext: per-sibling atomic RMW amplification in idle_smts
  helpers
- [Low] sched_ext: missing Fixes trailer for idle_smts concurrency bug
  fix
--

commit 5d7a2792ee3c89bd54d4c83c658ea2c2a6644aa4
Author: Fedor Truntsev <ftruncev@gmail.com>

> sched_ext: avoid non-atomic full-mask writes to idle_smts
>
> Both update_builtin_idle() and scx_idle_test_and_clear_cpu() update the
> shared per-node idle_smts cpumask using non-atomic cpumask_or(),
> cpumask_andnot(), and __cpumask_clear_cpu() without holding any lock.
>
> Because cpumask_or() and cpumask_andnot() run non-atomic
> read-modify-write loops across all BITS_TO_LONGS(nr_cpumask_bits) words
> of idle_smts -- including words where cpu_smt_mask(cpu) has no bits
> set -- this causes two issues on SMT systems:
>
> 1. Concurrent updates from unrelated physical cores race non-atomically
>    on shared words (and across words where smt[k] =3D=3D 0), allowing one
>    CPU's non-atomic writeback of old | 0 or old & ~0 to silently lose
>    an unrelated core's idle_smts update and triggering KCSAN races.
> 2. Every idle/busy transition dirties every cacheline of idle_smts
>    regardless of nr_cpu_ids, and update_builtin_idle(cpu, false)
>    rewrites the entire mask even when the first sibling already cleared
>    the core's bits.
>
> Replace the non-atomic full-mask operations with per-sibling
> test-before-write atomic cpumask_set_cpu() / cpumask_clear_cpu()
> helpers, preserving the offline @cpu fallback in scx_idle_clear_smt().
> Unrelated cores' bits and cachelines are never written, lost updates
> across independent cores are eliminated, and waking a second SMT
> sibling becomes a read-only cache hit.
>
> Compiled with W=3D1 (0 new warnings) on Linux 7.4.0 x86_64 with both
> CONFIG_SCHED_SMT=3Dy and CONFIG_SCHED_SMT=3Dn.
>
> Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>

[Severity: Low]
This fixes a concurrency bug in the shared idle_smts updates originally
introduced when sched_ext was added.  Should this include:

  Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class=
")

> diff --git a/kernel/sched/ext/idle.c b/kernel/sched/ext/idle.c
> index 1e7b26869e8d5..eaa3fe509e815 100644
> --- a/kernel/sched/ext/idle.c
> +++ b/kernel/sched/ext/idle.c
> @@ -77,6 +77,35 @@ static int scx_cpu_node_if_enabled(int cpu)
>  	return cpu_to_node(cpu);
>  }
> =20
> +static void scx_idle_set_smt(struct cpumask *idle_smts,
> +			     const struct cpumask *smt)
> +{
> +	int i;
> +
> +	for_each_cpu(i, smt) {
> +		if (!cpumask_test_cpu(i, idle_smts))
> +			cpumask_set_cpu(i, idle_smts);
> +	}
> +}
> +
> +static void scx_idle_clear_smt(struct cpumask *idle_smts,
> +			       const struct cpumask *smt, int cpu)
> +{
> +	int i;
> +
> +	for_each_cpu(i, smt) {
> +		if (cpumask_test_cpu(i, idle_smts))
> +			cpumask_clear_cpu(i, idle_smts);
> +	}
> +	/*
> +	 * If offline, @cpu is not its own sibling and scx_pick_idle_cpu() can
> +	 * get caught in an infinite loop as @cpu is never cleared from the
> +	 * idle SMT mask. Ensure that @cpu is eventually cleared.
> +	 */
> +	if (cpumask_test_cpu(cpu, idle_smts))
> +		cpumask_clear_cpu(cpu, idle_smts);
> +}

[Severity: Medium]
Can the per-sibling loops in scx_idle_set_smt() and scx_idle_clear_smt()
amplify atomic contention on the hot wakeup and idle paths?

Both helpers run from scx_idle_test_and_clear_cpu() and
update_builtin_idle() on every idle-core claim and idle transition.
When siblings share a 64-bit word, looping bit by bit executes N
back-to-back atomic bitops on the same word (2 on SMT2, up to 8 on SMT8).

On kernels with NR_CPUS > BITS_PER_LONG, small_cpumask_bits expands to
runtime nr_cpu_ids, so for_each_cpu() also makes N+1 out-of-line
find_first_bit() and find_next_bit() calls on every invocation,
including already-busy checks.

Coalescing sibling bits per non-zero word of smt into a single
atomic_long_or() or atomic_long_andnot() (when the bits are not already
in the target state) would avoid both the repeated atomics and the
per-bit scans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-scx-idle-s=
mt-atomic-v1-1-d868bc2dcf83@gmail.com?part=3D1
