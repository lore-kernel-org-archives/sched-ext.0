Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017372;
	b=cumW0wpZhXp6349CXC14JQ/0VQws1+VvdrvkyYHBRwWbBJsWkNIpxZc080EoYOeHUpE5
	 Ho8ek3J+ZNhAIwieIxqka3kFHU9R2M9uXgE2eXE4W2ee2ZGAWBYLaVOqMUNfIO78PfdQB
	 D7qAt3q8LudX2qdSwcONCq+hrQFnCpWeR4nLHOKwVGOCAD9oxB/oIHF/f2+q28tclFAJo
	 YfCuE20l6pWQDOYGjBVT3NG4A1lWK87Kb4bnIb0oZw8EViZb+xeFy34M6/DSUwLWpGwp7
	 +45v1KwePby/UMc4vkTKAXhfyqzLDB0IwI3lrWYzXebrmYZyqLibQ6w/ioxYtzN0aGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017372;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y8mrJVob7k59q92gH+aunoIkXDuUPoncdqEIjj4/ztI=;
	b=FJVSX+cAjLzgGrLRZX87vcEWl6q2OroCYNYADRjQaXwKuNlbjT5Mb9EXwSJXSjbpVqZQ
	 naLjMOkO1quFtqQX5etohvPnTCBsGNE/e9VrBy3xrNL+rm5PM/Gt8dcn61j1+ey8yTK2d
	 K5BMuRk8MANcPVIwjZsU9P04RSitVcMhsgiPbwKKJXrayBQYYgolu86LH1FDjoaqpONTk
	 c98hAYKztLAHd7cXgh3RKmruWueERJMW95YNLNmtpwRpfJuWxytOEfFoAQL2RsDnI3Nz4
	 ftJzj7IpkKENImbczhTfbpByvXBhU2ecEK6WRQRhEBpqltlwpm9s+SlzMUvSk+2pU2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtyYTY3A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18DB606A31A
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 19:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtyYTY3A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A96561F01563;
	Fri, 11 Dec 2026 19:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017371;
	bh=Y8mrJVob7k59q92gH+aunoIkXDuUPoncdqEIjj4/ztI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OtyYTY3AvuUoS3AqNNHg/vbriNDVtLxVxKJV5VtDVpdd5DksfgNsMholteuGo5jxT
	 xTT/7jsmgpuvGaPOyAWXM1VmAZ60NPzoE/qH7kZhtDxLC4AqsXsgysSXHBD+TiYYpu
	 R1HHAjMwFi3IgxNSvQun814EoEtR3aLJOsiZK4yaWUdfYM9OnG0IneK8TwoaO5zUnf
	 j+x/B3+l6ca+8W/LE0nn7BjkMvYA1PRpBr5v3q1jNYOLfXI+4hNfU5FbN/MNDbiaMV
	 wT7G6FCqYJbJLY4SqK/nFwm4SOphZDL367Urk9vpm4B54sRsdpKsUgpTiFSCAKfa5s
	 CmT1cV+61qZOA==
Message-ID: <sashiko-outbox-264409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] selftests/sched_ext: Add dispatch_kick test for
 kicks during dispatch_one()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuba Piecuch" <jpiecuch@google.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261211190756.2674089-5-jpiecuch@google.com>
References: <20261211190756.2674089-1-jpiecuch@google.com>
 <20261211190756.2674089-5-jpiecuch@google.com>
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
Date: Fri, 11 Dec 2026 19:29:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/sched_ext: kick_target() races with spontaneous
  dispatch_one()
- [Medium] selftests/sched_ext: dispatch_kick_dispatch() omits spinner
  prev check
- [Low] selftests/sched_ext: wait_extra_dispatch read races with retry
  dispatch
- [Low] sched_ext: dispatch_kick_dispatch() withholds DSQ_SPINNER in
  MODE_WAIT
--

commit 0cd37e2fa0a58490305a8098678978e9c026c4ed
Author: Kuba Piecuch <jpiecuch@google.com>

selftests/sched_ext: Add dispatch_kick test for kicks during dispatch_one()

This commit adds the dispatch_kick sched_ext selftest to verify that
SCX_KICK_IDLE, SCX_KICK_PREEMPT, and SCX_KICK_WAIT kicks arriving while the
target CPU has dropped its rq lock inside dispatch_one() are handled
properly.

> diff --git a/tools/testing/selftests/sched_ext/dispatch_kick.bpf.c b/tool=
s/testing/selftests/sched_ext/dispatch_kick.bpf.c
> new file mode 100644
> index 0000000000000..8e469aad3f9f6
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/dispatch_kick.bpf.c

[ ... ]

> +void BPF_STRUCT_OPS(dispatch_kick_dispatch, s32 cpu, struct task_struct =
*prev)
> +{
> +	u32 cur_mode =3D READ_ONCE(mode);
> +	u32 seq =3D READ_ONCE(trial_seq);
> +
> +	if (cpu !=3D target_cpu)
> +		return;
> +
> +	if (scx_bpf_dsq_move_to_local(DSQ_VICTIM, 0))
> +		return;
> +
> +	if (seq && READ_ONCE(deq_holding_rq) =3D=3D seq &&
> +	    READ_ONCE(target_in_pull) !=3D seq) {
> +		WRITE_ONCE(target_in_pull, seq);
> +		if (scx_bpf_dsq_move_to_local(DSQ_PULL, 0))
> +			return;
> +
> +		if (prev && prev->pid =3D=3D spinner_pid) {
> +			if (cur_mode =3D=3D MODE_PREEMPT_REFILL) {
> +				scx_bpf_task_set_slice(prev, 200000000ULL);
> +				return;
> +			}
> +			if (cur_mode =3D=3D MODE_WAIT) {
> +				scx_bpf_task_set_slice(prev, 500000000ULL);
> +				return;
> +			}
> +		}

[Severity: Medium]
Can target_cpu enter the DSQ_PULL lock-drop window when prev is not
spinner_pid in spinner-based modes?

Per-CPU kthreads pinned to target_cpu stay on target_cpu's SCX_DSQ_LOCAL.
When spinner's slice hits zero, __dispatch_one() picks the kthread and
re-enqueues spinner into DSQ_SPINNER; when the kthread blocks,
dispatch_kick_dispatch() runs with prev set to the kthread.

Because this block omits a spinner prev check, it enters the pull window
and skips scx_bpf_task_set_slice() (or keep-last on spinner), yet
run_scenario() still counts the trial as a hit.  Gating it on
cur_mode =3D=3D MODE_IDLE || (prev && prev->pid =3D=3D spinner_pid) avoids =
this.

[ ... ]

> +	if (!seq || READ_ONCE(victim_enqueued) !=3D seq ||
> +	    READ_ONCE(victim_ran) =3D=3D seq)
> +		scx_bpf_dsq_move_to_local(DSQ_SPINNER, 0);
> +}

[Severity: Low]
Should this guard exclude MODE_WAIT from withholding DSQ_SPINNER?

In MODE_WAIT, victim_st is pinned to kick_cpu and never enters DSQ_VICTIM.
If a per-CPU task preempts spinner onto DSQ_SPINNER and target_cpu enters
the pull window with prev !=3D spinner_pid, kick_cpu can release pull_cpu
before victim_ran reaches seq:

kick_cpu                          target_cpu
put_prev_task_scx()
  dispatch_kick_stopping()
    release_deq =3D seq
                                  unblocks from pull_rq->lock
                                  dispatch_kick_dispatch()
                                    victim_ran !=3D seq, skips DSQ_SPINNER
                                  goes idle  <-- spinner stranded
set_next_task_scx(victim_st)
  victim_ran =3D seq

An unrelated task ahead of victim_st on kick_cpu's SCX_DSQ_LOCAL widens
this window, because kick_cpu runs that task and blocks in
kick_sync_wait_bal_cb() before victim_st runs.

When victim_st later sets victim_ran =3D seq on kick_cpu, nothing kicks
target_cpu, so the next trial times out waiting for spinner_running.
Adding cur_mode =3D=3D MODE_WAIT to the condition avoids stranding spinner.

[ ... ]

> +SEC("syscall")
> +int kick_target(void *ctx)
> +{
> +	u64 flags =3D READ_ONCE(mode) =3D=3D MODE_IDLE ? 0 : SCX_KICK_PREEMPT;
> +
> +	scx_bpf_kick_cpu(target_cpu, flags);
> +	return 0;
> +}

[Severity: Medium]
Can kick_target() race with target_cpu entering dispatch_one()
spontaneously and corrupt the trial?

Because spinner_pid uses SCX_SLICE_DFL (20 ms) and dispatch_kick_dispatch()
enters the DSQ_PULL block as soon as deq_holding_rq =3D=3D seq, a timer tic=
k on
target_cpu can enter dispatch_one() while run_scenario() is polling
deq_holding_rq before calling kick_target():

target_cpu                        kick_cpu
tick expires spinner slice
dispatch_one()
  sets SCX_RQ_IN_DISPATCH
  dispatch_kick_dispatch()
    blocks on pull_rq->lock
                                  kick_target()
                                    scx_bpf_kick_cpu(target_cpu, ...)
                                      kick_one_cpu()
                                        sets SCX_RQ_DISPATCH_PREEMPTED  <--

In MODE_WAIT, kick_one_cpu() sets SCX_RQ_DISPATCH_PREEMPTED during the
already-active dispatch_one(), so dispatch_one() clears spinner's 500 ms
slice on retry and triggers a spurious wait_extra_dispatch failure.

In MODE_IDLE and MODE_PREEMPT_*, this early kick sets
SCX_RQ_DISPATCH_KICKED (and SCX_RQ_DISPATCH_PREEMPTED) before Step 4
delivers the real kick, masking a broken kernel kick path on that trial.

> diff --git a/tools/testing/selftests/sched_ext/dispatch_kick.c b/tools/te=
sting/selftests/sched_ext/dispatch_kick.c
> new file mode 100644
> index 0000000000000..2f6db8350209d
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/dispatch_kick.c

[ ... ]

> +		if (mode =3D=3D MODE_WAIT) {
> +			if (elapsed_ms >=3D WAIT_STALL_THRESH_MS) {
> +				SCX_ERR("SCX_KICK_WAIT trial %d: waiter stalled %llu ms",
> +					trial, (unsigned long long)elapsed_ms);
> +				goto out;
> +			}
> +			if (__atomic_load_n(&skel->bss->wait_extra_dispatch,
> +					    __ATOMIC_ACQUIRE) =3D=3D seq) {
> +				SCX_ERR("SCX_KICK_WAIT trial %d: spinner slice cleared",
> +					trial);
> +				goto out;
> +			}
> +		}

[Severity: Low]
Is this read of wait_extra_dispatch synchronized with target_cpu finishing
its retry dispatch?

do_pick_task_scx() increments rq->scx.kick_sync before calling
dispatch_pick(), so kick_sync_wait_bal_cb() on kick_cpu can unblock before
target_cpu runs dispatch_kick_dispatch() on the retry path.

Because run_scenario() only waits for deq_st, pull_st, and victim_st (none
of which run on target_cpu), a delay on target_cpu after the kick_sync
store can let this load observe wait_extra_dispatch !=3D seq and miss a
slice-clearing regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211190756.2674=
089-1-jpiecuch@google.com?part=3D4
