Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843035;
	b=dNq2CwEmCqdS/oHkpnlEepxpKp0gGVFtKS4mWDFZHfx4jGekMnRZ9wb4wAwxsO/BJOd0
	 uaMegAXJ1PlREyIt6l7Uy2/osZ85lLNFkswxyY3wArS6gzgVc2z4Uu1MqLQ7QFAUEZy6h
	 cHG21Rc3/j5KkXjMn5Fwr8vNUm2rB8AkqB20I7BINE/go2SgoEzCOb2aJnB53QXKFNigy
	 rmRVPq/ROBcnx9FDpN9gd4euhuUngh4dVmruCjn1AYxjWU0NRk9SPqQZp8KYIvvb5OtCy
	 GzP9cZnRWvIl23x8lw222JLIy3U/0AV48x1LCThEcvjnVvGzJ6VUyZSuWPfue7KVQwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zGMPEM+pxzBj14vs733UXi1eGbqfeKU9jlKV3jlRx2c=;
	b=Twh7jZiLZnIvuLZB4KcwktYHi8n+jtbLFjaJdzr9VuzFVAcoZUO51PBcoDQzf1sIAEw6
	 k2tVXYlM4O6NcMUegviDiteeUzywkVaLnaW9y1YTXbwd3/EolNzCYL83atwKhZiJfaj2X
	 fiVCDzG/QRuL0BUKKaK4ifVzGjr9vYPThKsj9e+u0WS6YgzjS+Jotfcuaju31qU4MON3q
	 KbuXtoYl/5HeWNcfloCYCYA8T2Lkdn4PH0KTORklRCQZcWDTpEVsXDxo0njDZGILOErvs
	 AQqsYI2fbvLev5EsfbouLElixdH5eF70ycjsZBSBIE9K6QdKXm+jtZvuXQheFvvkWug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SixlmwMR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEF1606A33C
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 19:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SixlmwMR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37B9B1F0092B;
	Wed,  9 Dec 2026 19:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843035;
	bh=zGMPEM+pxzBj14vs733UXi1eGbqfeKU9jlKV3jlRx2c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SixlmwMRxrU75xz8Y7M2zdHEIFn46yVIUR1MgYaIqjtAdj+o6vSzWFHUqLPmijBlt
	 ZofXj6H9u84bHzjol60JqwN/UpoqOUPSO+qkQjus541Y+1YEx7AJIJIs7F5t3XP/E5
	 YvXP+S6VRruD5wKIcnJcOzEcYAkRv6tScavilbAcpSVu13dOloYpWQnRoTO3x8poIp
	 UVpjBaJs1FAyzbVmbGAjRAl3zK6Mjq3679wBy5MIRrLbTKuI6O6UMoK30soFc6U6p0
	 UiBnUo4T9b3sMSnHVTkNewF8WghSlRHEntuysOADii8mUvPMemoZdH78hpgobfFZmk
	 mKL4IllDXd8+w==
Message-ID: <sashiko-outbox-259419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] selftests/sched_ext: Add core_forceidle test for
 voluntary idle picks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuba Piecuch" <jpiecuch@google.com>
Cc: sched-ext@lists.linux.dev
In-Reply-To: <20261209184735.68735-3-jpiecuch@google.com>
References: <20261209184735.68735-1-jpiecuch@google.com>
 <20261209184735.68735-3-jpiecuch@google.com>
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
Date: Wed, 09 Dec 2026 19:03:54 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] selftests/sched_ext: core_forceidle_enqueue() strands
  SCX_ENQ_LAST tasks
- [Medium] selftests/sched_ext: core_forceidle_enqueue() parks task
  during forced idle
- [Medium] selftests/sched_ext: find_smt_pair() picks same-core sibling
  as ctrl_cpu
- [Medium] selftests/sched_ext: premature busy_started races with
  worker_fn() pause
- [Low] selftests/sched_ext: missing core-sched and schedstats options
  in config
- [Low] selftests/sched_ext: setup() leaks sched_schedstats before fatal
  BPF open/load
- [Low] selftests/sched_ext: read/write_schedstats() duplicate util.h
  file helpers
--

commit 4664e588d659e2fd3cfd91ac03c0cf7f1e449b79
Author: Kuba Piecuch <jpiecuch@google.com>

selftests/sched_ext: Add core_forceidle test for voluntary idle picks

This commit adds the core_forceidle sched_ext selftest to verify that
voluntary idle picks on an SMT sibling are not counted as core-scheduling
forced idle, while genuine cookie-mismatch forced idle is still counted.

> diff --git a/tools/testing/selftests/sched_ext/Makefile b/tools/testing/s=
elftests/sched_ext/Makefile
> index 47dafa4c08c44..50b57875d3564 100644
> --- a/tools/testing/selftests/sched_ext/Makefile
> +++ b/tools/testing/selftests/sched_ext/Makefile
> @@ -165,6 +165,7 @@ all_test_bpfprogs :=3D $(foreach prog,$(wildcard *.bp=
f.c),$(INCLUDE_DIR)/$(patsubs
> =20
>  auto-test-targets :=3D			\
>  	cgroup_nr_cpus			\
> +	core_forceidle			\
>  	create_dsq			\
>  	dequeue				\
>  	dequeue_iter			\

[Severity: Low]
Should tools/testing/selftests/sched_ext/config also enable
CONFIG_SCHED_SMT=3Dy, CONFIG_SCHED_CORE=3Dy, and CONFIG_SCHEDSTATS=3Dy?

Both CONFIG_SCHED_CORE and CONFIG_SCHEDSTATS default to disabled, so
kernels built with make kselftest-merge will always skip core_forceidle on
PR_SCHED_CORE and compile out __sched_core_account_forceidle().

> diff --git a/tools/testing/selftests/sched_ext/core_forceidle.bpf.c b/too=
ls/testing/selftests/sched_ext/core_forceidle.bpf.c
> new file mode 100644
> index 0000000000000..152d20f681bd5
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/core_forceidle.bpf.c

[ ... ]

> +void BPF_STRUCT_OPS(core_forceidle_enqueue, struct task_struct *p, u64 e=
nq_flags)
> +{
> +	u32 ph =3D phase;
> +
> +	if (p->pid =3D=3D parked_pid) {
> +		if ((ph =3D=3D PHASE_1_VOLUNTARY_IDLE ||
> +		     (ph =3D=3D PHASE_2_VOLUNTARY_BUSY && phase2_armed)) &&
> +		    (enq_flags & SCX_ENQ_LAST)) {
> +			scx_bpf_dsq_insert(p, PARK_DSQ, 1000000ULL, enq_flags);
> +			parked_in_dsq =3D 1;
> +			if (ph =3D=3D PHASE_2_VOLUNTARY_BUSY)
> +				phase2_parked =3D 1;
> +			return;
> +		}

[Severity: Medium]
Can core_forceidle_enqueue() park parked_pid and flag a spurious forced
idle when sib0 is genuinely forced idle by sib1?

Because core_forceidle_ops does not implement core_sched_before(),
scx_prio_less() orders a waiting task ahead of a running one.  If sib1
runs pick_next_task() while parked_pid still has a small positive slice
left on sib0, sib1 picks busy_pid and genuinely forces sib0 idle.  If
parked_pid's remaining slice drains to 0 during IPI flight,
put_prev_task_scx() passes SCX_ENQ_LAST to core_forceidle_enqueue():

sib0                              sib1
----                              ----
parked_pid running (slice > 0)
                                  pick_next_task()
                                    busy_pid beats parked_pid
                                    sib0->core_pick =3D idle
                                    core_forceidle_count =3D 1
                                    resched_curr(sib0)
<resched IPI>
pick_next_task()
  put_prev_set_next_task()
    put_prev_task_scx()
      update_curr_scx() -> slice =3D=3D 0
      core_forceidle_enqueue(SCX_ENQ_LAST)
        parked_in_dsq =3D 1
        phase2_parked =3D 1
    set_next_task_idle()
      core_forceidle_update_idle()
        fi_cnt =3D=3D 1 -> phase2_spurious_fi++  <-- false failure

Subsequent core_forceidle_tick() calls on sib1 also observe fi_cnt =3D=3D 1
and increment phase2_spurious_fi until the next core-wide pick.  The same
race can trigger a false phase1_spurious_fi if an unrelated untagged task
wakes on sib1 before parked_pid parks.

> +		scx_bpf_dsq_insert(p, SCX_DSQ_LOCAL, 1000000ULL, enq_flags);
> +		return;
> +	}
> +
> +	if (p->pid =3D=3D busy_pid) {
> +		scx_bpf_dsq_insert(p, SCX_DSQ_LOCAL, SCX_SLICE_DFL, enq_flags);
> +		return;
> +	}
> +
> +	scx_bpf_dsq_insert(p, SCX_DSQ_GLOBAL, SCX_SLICE_DFL, enq_flags);
> +}

[Severity: Medium]
Can this strand unrelated SCX_ENQ_LAST tasks in SCX_DSQ_GLOBAL while their
CPU goes idle?

core_forceidle_ops sets SCX_OPS_ENQ_LAST globally, and put_prev_task_scx()
only sets need_resched when the re-enqueued task lands on the CPU's local
DSQ; otherwise the CPU goes idle unless the BPF scheduler kicks it.  On a
NO_HZ_IDLE CPU, an unrelated runnable task (such as the controller thread
on ctrl_cpu) that exhausts its slice as the sole runnable task can stall
in SCX_DSQ_GLOBAL until the test times out or the sched_ext watchdog
ejects the scheduler.

Enqueuing SCX_ENQ_LAST tasks onto SCX_DSQ_LOCAL or calling
scx_bpf_kick_cpu(scx_bpf_task_cpu(p), SCX_KICK_IDLE) would avoid the
stall.

> diff --git a/tools/testing/selftests/sched_ext/core_forceidle.c b/tools/t=
esting/selftests/sched_ext/core_forceidle.c
> new file mode 100644
> index 0000000000000..3b8875ba89c84
> --- /dev/null
> +++ b/tools/testing/selftests/sched_ext/core_forceidle.c

[ ... ]

> +static int read_schedstats(void)
> +{
> +	char buf[16];
> +	int fd, n;
> +
> +	fd =3D open(SCHEDSTATS_PATH, O_RDONLY);
> +	if (fd < 0)
> +		return -1;
> +	n =3D read(fd, buf, sizeof(buf) - 1);
> +	close(fd);
> +	if (n <=3D 0)
> +		return -1;
> +	buf[n] =3D '\0';
> +	return atoi(buf);
> +}
> +
> +static void write_schedstats(int val)
> +{
> +	char buf[16];
> +	int fd, len;
> +
> +	if (val < 0)
> +		return;
> +	fd =3D open(SCHEDSTATS_PATH, O_WRONLY);
> +	if (fd < 0)
> +		return;
> +	len =3D snprintf(buf, sizeof(buf), "%d\n", val);
> +	if (write(fd, buf, len) < 0)
> +		;
> +	close(fd);
> +}

[Severity: Low]
Can read_schedstats() and write_schedstats() reuse file_read_long() and
file_write_long() from tools/testing/selftests/sched_ext/util.h instead of
reimplementing integer file I/O?  util.o is already linked into runner.

[ ... ]

> +		for (tok =3D strtok_r(buf, ",\n", &saveptr); tok && found < 2;
> +		     tok =3D strtok_r(NULL, ",\n", &saveptr)) {
> +			int a, b, c;
> +
> +			if (sscanf(tok, "%d-%d", &a, &b) =3D=3D 2) {
> +				for (c =3D a; c <=3D b && found < 2; c++) {
> +					if (CPU_ISSET(c, allowed))
> +						pair[found++] =3D c;
> +				}
> +			} else if (sscanf(tok, "%d", &a) =3D=3D 1) {
> +				if (CPU_ISSET(a, allowed))
> +					pair[found++] =3D a;
> +			}
> +		}
> +
> +		if (found =3D=3D 2) {
> +			int c;
> +
> +			*sib0 =3D pair[0];
> +			*sib1 =3D pair[1];
> +			for (c =3D 0; c < CPU_SETSIZE; c++) {
> +				if (CPU_ISSET(c, allowed) &&
> +				    c !=3D pair[0] && c !=3D pair[1]) {
> +					*ctrl_cpu =3D c;
> +					return 0;
> +				}
> +			}
> +			*ctrl_cpu =3D pair[0];
> +			return 0;
> +		}

[Severity: Medium]
Does find_smt_pair() pick a sibling on the same physical core as ctrl_cpu
on SMT-4 or SMT-8 systems?

The parser stops once found =3D=3D 2, so the ctrl_cpu search only excludes
pair[0] and pair[1] instead of all CPUs in thread_siblings_list (and
setup() likewise only checks equality against sib0 and sib1).  On a 4-way
SMT core (for example 0-3), ctrl_cpu becomes CPU 2 on the same core, so
the untagged controller's polling wakeups perturb rq->core and break Phase
1's occ =3D=3D 0 isolation.

Recording all CPUs from thread_siblings_list in a cpu_set_t mask and
requiring !CPU_ISSET(c, &core_siblings) when choosing ctrl_cpu would
ensure ctrl_cpu is on a separate physical core.

[ ... ]

> +	st->tid =3D gettid_sys();
> +	if (write(st->ready_pipe[1], &c, 1) !=3D 1)
> +		return NULL;
> +
> +	while (!__atomic_load_n(&st->stop, __ATOMIC_ACQUIRE)) {
> +		if (__atomic_load_n(&st->pause_flag, __ATOMIC_ACQUIRE)) {
> +			if (read(st->wake_pipe[0], &c, 1) !=3D 1)
> +				break;
> +			continue;
> +		}
> +		__asm__ volatile("" ::: "memory");
> +	}

[Severity: Medium]
Can busy_st set busy_started before Phase 2 and let run() advance to
PHASE_2_VOLUNTARY_BUSY while sib1 is still idle?

worker_fn() writes to ready_pipe before blocking in read(wake_pipe[0]).
Because parked_st is already spinning on sib0 with a conflicting cookie,
busy_st can still be runnable on sib1 when run() attaches
core_forceidle_ops, and core_forceidle_running() sets busy_started =3D 1
without checking phase =3D=3D PHASE_2_WAIT_BUSY:

ctrl_cpu                          sib1 (busy_st)
--------                          --------------
                                  write(ready_pipe[1], ...)
start_worker() returns
skel->bss->busy_started =3D 0
attach core_forceidle_ops
                                  core_forceidle_running()
                                    busy_started =3D 1
                                  read(wake_pipe[0], ...)  [blocks]
phase =3D PHASE_2_WAIT_BUSY
write(wake_pipe[1], ...)
wait_u32_nonzero(&busy_started)   <-- returns immediately on stale 1
phase =3D PHASE_2_VOLUNTARY_BUSY

This lets Phase 2 run before busy_st has actually woken on sib1 (risking a
false pass with occ =3D=3D 0), and can also leave busy_st running on sib1
during Phase 1.  Gating busy_started =3D 1 on phase =3D=3D PHASE_2_WAIT_BUS=
Y in
core_forceidle_running() (or clearing busy_started right before waking
busy_st) avoids the premature Phase 2 transition.

[ ... ]

> +	ctx->orig_schedstats =3D read_schedstats();
> +	if (ctx->orig_schedstats =3D=3D 0)
> +		write_schedstats(1);
> +
> +	ctx->skel =3D SCX_OPS_OPEN(core_forceidle_ops, core_forceidle);
> +	if (!ctx->skel) {
> +		write_schedstats(ctx->orig_schedstats);
> +		sched_setaffinity(0, sizeof(ctx->orig_mask), &ctx->orig_mask);
> +		free(ctx);
> +		SCX_FAIL("Failed to open core_forceidle skel");
> +	}
> +
> +	SCX_OPS_LOAD(ctx->skel, core_forceidle_ops, core_forceidle, uei);

[Severity: Low]
Does calling write_schedstats(1) before SCX_OPS_OPEN() and SCX_OPS_LOAD()
leak the host-wide sched_schedstats change on open or load failure?

Both SCX_OPS_OPEN() and SCX_OPS_LOAD() call SCX_BUG_ON() ->
exit(EXIT_FAILURE) on error, so the if (!ctx->skel) cleanup block is
unreachable and a failure exits the runner process without restoring
/proc/sys/kernel/sched_schedstats or running remaining tests.  Deferring
write_schedstats(1) until after skeleton load succeeds (or using
core_forceidle__open() and core_forceidle__load() directly) avoids leaking
the sysctl state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209184735.6873=
5-1-jpiecuch@google.com?part=3D2
