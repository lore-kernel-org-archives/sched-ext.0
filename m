Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832087;
	b=NuAbNstWxyWT/i9pDwXdRAS3l9AZWY1Zjx3qsu5QCNWOfCi3DVasLKnvJ4erb9/FCHHF
	 GhRdcnS1w6F/36WDG0LtrqAuD3B5Jt0+sXR+IA4+ALa6q08rXJAy9uYM7R/qLIKqWL5QX
	 H/sy56I3v1sEPOQgQ7tXjfTNSLp96Bwc9m+nFVXRy0o5pJ6GXZqFpx1fEpKLRcItEX0pX
	 LZMadSBeMvtgAwjyEJMhEZY3PvpnHKVFEQc7qD6autyFhDCzboVWS+6Thm7p6ituaUWvP
	 n7476XdlQBs7wu27cUewvqfUxeuXb/z4OQ4LwTjynDecRMYqeD6WtQPo3iHVDLCADug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832087;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wa/zX28sRJsgY4sl2rG7unxW2ZcjBjLwWIINWw+lTy8=;
	b=DkMnebaZ+LvX+me24KkvmaWQN64SFTOykfzvMxYrMP5EbLeXAEJSf6dTLYTbFd0W8ed7
	 XkiDymVELVouwacCfpMQIhbr50xae7ta4hBXV9Ltuzf+oS75ykVob9vZUqslX9pdvpkiv
	 e97ZrQM+y33x4W4jPfR1g78P63PkA6v4eEhszQ5sDR5k/cyi1SWOPPVl14VZZo98+8MUA
	 HHeGyJobQwvqIJAV0K24Ed7HBMDg3mSmhsWWdsiamf42bH6nxgDecaabapVaCACDLqwqY
	 uDPlqWB8VosBbONogrW00uazIhhgoC8Cz20bc+Ubd1bw5tvxqNPvoAkTV6BQFh7LZAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqdtsgdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3323C606A31A
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 05:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqdtsgdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9C0C1F000D9;
	Mon, 21 Dec 2026 05:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797832086;
	bh=Wa/zX28sRJsgY4sl2rG7unxW2ZcjBjLwWIINWw+lTy8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LqdtsgdW0jcnm9nt87lG+zxsKmCUABsA36etA71pWRkahUzVFG8xKn5Ra8/iUko41
	 l+YsJdMqyEdtqlOwj57VYJkO+QN9G1u2q41OB83RRBH7bQUT1rb/yOO89i6jPALH16
	 1GExxIwfAHWG3qBRJXs18HknUfZjCIyWBDQDp00HybWKColEOzAcD0DDwxkTs7TCXN
	 IP6nUdy5abseKkZNdol1bTMeERIABaen8+nmOSfNoPMSciRlNVpmOP4kMZnFKd/dW3
	 QI4hOzK5OqzA04hxzojHPrgKu5AJh6p8AB3mSX34HrLF0pZq+DHNEIPX/Ca4brxvfJ
	 iC/sEUM8TY0Hg==
Message-ID: <sashiko-outbox-280992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/7] selftests/sched_ext: Test task field reset
 across sub-scheduler handoffs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261221052824.545151-8-changwoo@igalia.com>
References: <20261221052824.545151-1-changwoo@igalia.com>
 <20261221052824.545151-8-changwoo@igalia.com>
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
Date: Mon, 21 Dec 2026 05:48:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/sched_ext: direct bpf_priv access breaks
  !CONFIG_64BIT builds
- [Low] selftests/sched_ext: sub_handoff setup() fails on arena
  -EOPNOTSUPP load
--

commit bb338618c292ebd35871b208ef0ffb3d3392d14f
Author: Changwoo Min <changwoo@igalia.com>

selftests/sched_ext: Test task field reset across sub-scheduler handoffs

This commit adds the sub_handoff sched_ext selftest, which loads a
cid-form BPF scheduler as a root scheduler and two sub-schedulers to
verify p->scx.bpf_priv and dsq_vtime handling across sub-scheduler
handoffs and cancelled task initializations.

> diff --git a/tools/testing/selftests/sched_ext/sub_handoff.bpf.c b/tools/=
testing/selftests/sched_ext/sub_handoff.bpf.c
> new file mode 100644
> index 0000000000000..ba9a0924cc4f0
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/sub_handoff.bpf.c
> @@ -0,0 +1,230 @@

[ ... ]

> +s32 BPF_STRUCT_OPS(sub_handoff_init_task, struct task_struct *p,
> +		   struct scx_init_task_args *args)
> +{
> +	u64 owner, nth;
> +
> +	if (!is_tracked(p))
> +		return 0;
> +
> +	nth =3D __sync_add_and_fetch(&nr_init, 1);
> +	if (fail_nth_init && nth =3D=3D fail_nth_init)
> +		return -ENOMEM;
> +
> +	if (args->bpf_priv)
> +		__sync_fetch_and_add(&nr_init_args_nonzero, 1);
> +	if (p->pid =3D=3D target_pid) {
> +		if (p->scx.bpf_priv)
> +			__sync_fetch_and_add(&nr_init_priv, 1);
> +		owner =3D scx_task_sched_id(p);
> +		init_owner_id =3D owner;
> +		if (owner =3D=3D scx_bpf_sched_id())
> +			__sync_fetch_and_add(&nr_init_own, 1);
> +	}
> +	scx_init_task_args_set_priv(args, own_priv());
> +	return 0;
> +}

[Severity: Medium]
Does accessing args->bpf_priv and p->scx.bpf_priv directly here (and
p->scx.bpf_priv in sub_handoff_enable() and sub_handoff_exit_task()) break
building on !CONFIG_64BIT kernels?

Both bpf_priv fields are guarded by #ifdef CONFIG_64BIT, while
CONFIG_SCHED_CLASS_EXT does not depend on 64BIT.  Since the Makefile
builds all *.bpf.c files unconditionally, a 32-bit vmlinux.h fails to
compile sub_handoff.bpf.o instead of skipping at runtime.

Using scx_bpf_task_priv(p) from compat.bpf.h for p->scx.bpf_priv and a
CO-RE helper for reading args->bpf_priv would avoid the compile failure.

[ ... ]

> diff --git a/tools/testing/selftests/sched_ext/sub_handoff.c b/tools/test=
ing/selftests/sched_ext/sub_handoff.c
> new file mode 100644
> index 0000000000000..0dc257f9e1a3e
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/sub_handoff.c
> @@ -0,0 +1,370 @@

[ ... ]

> +	if (sub_handoff__load(ctx->root_skel)) {
> +		cleanup(ctx);
> +		SCX_FAIL("Failed to load root skel");
> +	}

[Severity: Low]
Should setup() return SCX_TEST_SKIP instead of failing when
sub_handoff__load(ctx->root_skel) returns -EOPNOTSUPP?

sub_handoff.bpf.c declares a BPF_MAP_TYPE_ARENA map, so map creation fails
with -EOPNOTSUPP when bpf_jit_supports_arena() is false (for example on
64-bit RISC-V without ZACAS).  setup() then fails immediately instead of
skipping, and never reaches the EOPNOTSUPP skip check in handoffs().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221052824.5451=
51-1-changwoo@igalia.com?part=3D7
