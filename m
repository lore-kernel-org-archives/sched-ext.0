Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477260;
	b=3wP/0VsOMaxpfmUkuUpsPu1YDbQlxMTWJ0Zbk96HzLz0hC0NaAI8ONjxpg7UXk+nz/pd
	 p4IqOmaKVgoCkk9gYwQTUfdnO0RCi6ErrVc7BvBdP6SeH3Waa4Imq2qhhd5xg6i9t3mKT
	 zBgeW965zKdKbb18XkOAkEDhNB3pUFOmCRCb6P9S/NyznMtLfNCSskvZN0aER19aJNDXr
	 llGzOn8Ei5ZcijuFZq1ntNy3EGvLrKcusm1DSj8DTDc1pAWuMAshgHwdToWER4jR6K1Kh
	 TF50Vra6NzpmQdovQtAc9rdIWlYojsXdA5S+wJ2rW3I+wWowLp5lq1+YeVccO+gohiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p9V2Dk2nMrFcMXsvD5rPyIcJIPikmhJikKNOVclBZeU=;
	b=1Xl5iXmTUL4XwZArxXIdFTCt3Bi7NQQ17PAaNNa5ALnbUECy7J2P+8905eoc32x50x5U
	 AkeOckJmioD4BM0nAVHCsP2LeqW+DOsVWiHH7JHjtxSTA+V/IT+S0w0tpvf8zdJn9JUqz
	 B5Hkp13Dm+js8aoUefe2Kbxlx+r36Mx5qRUIrY5WCraFsQrN7I8lNjrZU2382wUCOtTB6
	 vfaaM3K9GEkPfqlNs5pxUOB7oYUmvK5tefAHPqGAtEvTfpe/fTcL56vV3d7V2LXTGPRPO
	 hiHjZ3sSIOX4IfFWiECbjlfObm8Z/drlFRXxsIsLQm72mGe9zaSD0p6/DRGcRUz47jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPg1hijp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC02606A31F
	for <sched-ext@lists.linux.dev>; Mon, 28 Dec 2026 17:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPg1hijp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E021F000D9;
	Mon, 28 Dec 2026 17:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477260;
	bh=p9V2Dk2nMrFcMXsvD5rPyIcJIPikmhJikKNOVclBZeU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TPg1hijpaoAKVgHSZ4zvgibmMGhKtdEYXxuYK7jzS6uK4MBpGkBCvp1oHf2FZJSS8
	 jzG7C0Hh5kvqprx4hwqZKHs+Rd0kwOOGBr99whPsxRtRBewR+/TpRtOK+n1AMSDGHf
	 pekvAqhkDtDu3P1HnE79Rr+aL4endj5m6lNVIth6J4OuauFzhP/85SM29I7kV9u2P/
	 1ibBZtI5UOk7D29TplMD9wubrnweVf9+jeo6e81uMmfrJGvSNQN5RmK9TBHpUxXhu0
	 pVe5zOW8alm93VepEjiYrZ0qnnT9ERHQh/YJ/VMgFz71n247kSrNjuz8cCHSBJSrAE
	 yMsd7Dji/8niw==
Message-ID: <sashiko-outbox-290643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH sched_ext/for-7.6] sched_ext: Avoid self-IPI for kicks
 in wakeups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>, sched-ext@lists.linux.dev
In-Reply-To: <20261228164716.15516-1-cheng-yang.chou@linux.dev>
References: <20261228164716.15516-1-cheng-yang.chou@linux.dev>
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
Date: Mon, 28 Dec 2026 17:00:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched_ext: post-call cpumask clear in scx_kick_cpu() drops
  re-entrant kicks
--

commit 3729e1458db89b006ec012608f6a56249c1d545d
Author: Cheng-Yang Chou <cheng-yang.chou@linux.dev>

sched_ext: Avoid self-IPI for kicks in wakeups

This commit kicks the locked runqueue directly from scx_kick_cpu() during
wakeups instead of deferring through kick_cpus_irq_workfn(), avoiding a
self-IPI when the target CPU is not in dispatch and SCX_KICK_WAIT is not
set.

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index 81018f6fa45c0..dde8941fb7a80 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c

[ ... ]

> @@ -10963,8 +10974,18 @@ void scx_kick_cpu(struct scx_sched *sch, s32 cpu=
, u64 flags)
>  			cpumask_set_cpu(cpu, pcpu->cpus_to_kick);
>  	}
> =20
> -	if (list_empty(&pcpu->to_kick_node))
> +	if (list_empty(&pcpu->to_kick_node)) {
> +		if (can_kick_locked_rq(cpu_rq(cpu), flags)) {
> +			if (flags & SCX_KICK_IDLE)
> +				kick_one_cpu_if_idle(cpu, pcpu, this_rq);
> +			else
> +				kick_one_cpu(cpu, pcpu, this_rq, NULL);
> +			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick);
> +			cpumask_clear_cpu(cpu, pcpu->cpus_to_kick_if_idle);
> +			goto out;
> +		}
>  		list_add_tail(&pcpu->to_kick_node, &this_rq->scx.sched_pcpus_to_kick);
> +	}
>  	irq_work_queue(&this_rq->scx.kick_cpus_irq_work);
>  out:
>  	local_irq_restore(irq_flags);

[Severity: Medium]
Can clearing pcpu->cpus_to_kick and pcpu->cpus_to_kick_if_idle after
kick_one_cpu() returns drop a nested kick?

scx_kfunc_context_filter() allows BPF tracing programs to call
scx_bpf_kick_cpu(), and resched_curr() invokes
trace_sched_set_need_resched_tp() synchronously even with IRQs disabled:

scx_kick_cpu(sch, cpu, flags)
  cpumask_set_cpu(cpu, pcpu->cpus_to_kick)
  kick_one_cpu(cpu, pcpu, this_rq, NULL)
    resched_curr(rq)
      trace_sched_set_need_resched_tp(...)
        <BPF tracing prog>
          scx_bpf_kick_cpu(cpu, SCX_KICK_WAIT)
            cpumask_set_cpu(cpu, pcpu->cpus_to_wait)
            cpumask_set_cpu(cpu, pcpu->cpus_to_kick)
            list_add_tail(&pcpu->to_kick_node, ...)
            irq_work_queue(&this_rq->scx.kick_cpus_irq_work)
  cpumask_clear_cpu(cpu, pcpu->cpus_to_kick)  <-- drops nested kick

When kick_cpus_irq_workfn() later runs, it iterates over cpus_to_kick |
cpus_to_preempt_lazy and skips cpu.  The nested kick is dropped and
cpus_to_wait stays set, so a later unrelated kick to cpu will spuriously
wait.

Passing flags directly on the direct-kick path without touching the
deferred cpumasks (or clearing the kick bits before calling
resched_curr()) would avoid clobbering a re-entrant kick.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228164716.1551=
6-1-cheng-yang.chou@linux.dev?part=3D1
