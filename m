Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831851;
	b=1ju7UU+1mED4YqzoPW6kOn71CNKLO/UPwXSeMNsFu99N7B5Hk3xByhJQViG2tvNXXDgT
	 GapMWippUqKZz0+iYEy/U/Zf1xAiWCSu/Pep7HNHGCzCwCA7G6bpt47KHXSHlfJjTvQ7f
	 nNjkFb2hxpgPDZcFN3bfdbEH3I/ozbv2o8cQIuFCQq2WYwJbMdzwsxoEXpNc2vyAmDW7G
	 5mgrPizYLKf5kPQww7W3jMuTDyNcbVwz7YVOSmrZal9hJrG/8PNhWRdu35bAnwG1ur43U
	 mEOMALS6zXF3Y0SwoFLkKa030PjKP0eLcu9qPnnINWk15LfOF1oPOXLVYRnSYFhph+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZAPzllGRO+DoVCyKd3AlpLb7fxXxxb/kp2jbVhWwdvU=;
	b=Q8TAD/LeQ+ribw2NhTpyCTuTbsj2NhE6T3UMA5ffTOCg0JuXuQqFxtY4jcdpO72EVd3B
	 n7BvSIkyjuMpsrscfyDmlM71+5A6X26IwxMHQCAa0CFMfR+dBUCmJKQc0EPfUAi3xhDcQ
	 xapLG2sGGqDWDgh7My6eCGn/3FhXbOGyxDIue+4aQkS8C3rn9LEBSAKI+MOqhHYtNGLZ3
	 TU+PEMOahL7l0DxpfsBDtLMylGnX075YM2vORmLGDGB/s51DqU76vqZMO140Lu6Y029AT
	 Fr7r/VRYykhkswBfDEnZz+Nq3Xw7RhQpvfl9AnJjLkuGP7yTgBiOgFllARWUrOcWtzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7XdKP3D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AA8606A31A
	for <sched-ext@lists.linux.dev>; Mon, 21 Dec 2026 05:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7XdKP3D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3151F000D9;
	Mon, 21 Dec 2026 05:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831851;
	bh=ZAPzllGRO+DoVCyKd3AlpLb7fxXxxb/kp2jbVhWwdvU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n7XdKP3DYokldCwHg/lK6DhtzPTkWNZ8XXrNpCCDZJ9czcGVm9bva8IG7ZkG8iSyJ
	 TX66+x9GOxzVYsJ2dRZ1xzpYSQxdQHYeDe6/uLzcSReNYe9LOuXOX3Ehz+66kPzuHO
	 BR3TfNIhhXXkmIrSvXT7m3lMV/Jj7K9DzVAshTj+FOYVHq2HBEmB60xqGoOsv86Vv2
	 nxFSDL8wjlePmBLtoLWWEwCvmMnMlbdjehuyP5kYPX83uq7MTLF4AtHYNuinbWqA+N
	 UmJ781t6NFrWjwt8snQKnhvEYCxOqpALyMN+lfl3xhUUgPdin4dKffbe7TfITBARX2
	 B0YPD5tbWclAw==
Message-ID: <sashiko-outbox-280990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/7] selftests/sched_ext: Test p->scx.bpf_priv across
 class changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwoo Min" <changwoo@igalia.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261221052824.545151-7-changwoo@igalia.com>
References: <20261221052824.545151-1-changwoo@igalia.com>
 <20261221052824.545151-7-changwoo@igalia.com>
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
Date: Mon, 21 Dec 2026 05:44:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/sched_ext: task_bpf_priv.bpf.c breaks 32-bit and
  CO-RE builds
- [Low] selftests/sched_ext: child exit race on child_tgid in
  task_bpf_priv
--

commit cadc5ee7399f7b5ec0992d99ee17a71996689675
Author: Changwoo Min <changwoo@igalia.com>

selftests/sched_ext: Test p->scx.bpf_priv across class changes

This commit adds the task_bpf_priv selftest to verify that p->scx.bpf_priv
is preserved across scheduling class changes and fork under a
partial-switch scheduler, and cleared on scheduler unload.

> diff --git a/tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c b/tool=
s/testing/selftests/sched_ext/task_bpf_priv.bpf.c
> new file mode 100644
> index 0000000000000..4521994a51f89
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c
> @@ -0,0 +1,162 @@
[ ... ]
> +s32 BPF_STRUCT_OPS(task_bpf_priv_init_task, struct task_struct *p,
> +		   struct scx_init_task_args *args)
> +{
> +	struct task_struct *cur =3D bpf_get_current_task_btf();
> +	u64 magic;
> +
> +	/* The target's fork, with @p the child */
> +	if (cur !=3D p && cur->tgid =3D=3D target_tgid)
> +		child_tgid =3D p->tgid;
> +
> +	magic =3D target_magic(p);
> +	if (!magic)
> +		return 0;
> +
> +	__sync_fetch_and_add(&nr_init, 1);
> +	if (args->bpf_priv)
> +		__sync_fetch_and_add(&nr_init_args_nonzero, 1);
> +	if (!scx_init_task_args_set_priv(args, magic))
> +		__sync_fetch_and_add(&nr_init_set_fail, 1);
> +	return 0;
> +}

[Severity: Medium]
Will this direct access to args->bpf_priv break the sched_ext selftest
build on 32-bit kernels or against an older vmlinux.h?

The bpf_priv fields in struct sched_ext_entity, struct scx_init_task_args,
and struct scx_exit_task_args are guarded by #ifdef CONFIG_64BIT, while
CONFIG_SCHED_CLASS_EXT does not depend on 64BIT.  Because the Makefile
compiles every *.bpf.c unconditionally before linking runner, missing
member errors here prevent building the entire runner and make the runtime
__COMPAT_struct_has_field() skip check in task_bpf_priv.c unreachable.

task_bpf_priv_enable(), task_bpf_priv_disable(), task_bpf_priv_exit_task(),
and probe() have the same issue with direct accesses to p->scx.bpf_priv.
Those can use the existing scx_bpf_task_priv() helper from
tools/sched_ext/include/scx/compat.bpf.h, and the args->bpf_priv check can
use a CO-RE flavor struct with bpf_core_field_exists().

> diff --git a/tools/testing/selftests/sched_ext/task_bpf_priv.c b/tools/te=
sting/selftests/sched_ext/task_bpf_priv.c
> new file mode 100644
> index 0000000000000..d414a79a89d28
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/task_bpf_priv.c
> @@ -0,0 +1,180 @@
[ ... ]
> +	pid =3D fork();
> +	SCX_FAIL_IF(pid < 0, "Failed to fork");
> +	if (pid =3D=3D 0)
> +		_exit(0);
> +	SCX_FAIL_IF(waitpid(pid, &status, 0) !=3D pid,
> +		    "Failed to wait for the child");
> +	SCX_FAIL_IF(!WIFEXITED(status) || WEXITSTATUS(status),
> +		    "The child failed");

[Severity: Low]
Can waitpid() return before task_bpf_priv_exit_task() has run for the
child?

In do_exit(), exit_notify() wakes the parent before do_task_dead()
schedules the child out, so waitpid() -> release_task() -> free_pids() can
free the child's PID and return to userspace while sched_ext_dead() is
still pending:

CPU0 (child)                      CPU1 (parent)
do_exit()
  exit_notify()
                                  waitpid()
                                    release_task()
                                      free_pids()
                                  ...
                                  bpf_link__destroy()
  do_task_dead()
    finish_task_switch()
      sched_ext_dead()
        task_bpf_priv_exit_task()  <-- races with unload / PID reuse

Because steps() proceeds to Steps 3-5 without waiting for the child's
ops.exit_task(), bpf_link__destroy() can race with the in-flight
sched_ext_dead() and cause flaky failures on the nr_disable and nr_exit
checks.  While child_tgid remains set to the freed PID, a concurrent fork
reusing that PID can also falsely match target_magic() and skew the
counters.

Additionally, child_tgid is updated with plain stores in
task_bpf_priv_init_task() and task_bpf_priv_exit_task() and read twice
without READ_ONCE() in target_magic() across CPUs.  Tracking the child by
a non-reusable identifier valid through sched_ext_dead() (such as
struct task_struct * or p->scx.tid) with READ_ONCE()/WRITE_ONCE() and
waiting for the child's ops.exit_task() before unloading would avoid these
races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221052824.5451=
51-1-changwoo@igalia.com?part=3D6
