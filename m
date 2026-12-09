Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831103;
	b=tXM84Z27ge30/unt0WLwVEs2gWrAGf+x2nyNVlzdnEX6vdwg9QaaxDd1O4swO6wed8jC
	 ZAZYOK/TFD4NEFwux/wnuTZLUqwXC8/7SlMUmMClSP/W4W8TtshWTGIdlkhcD0knFBPmg
	 NX1i/Dp9/4Q7CLycxIuRtwBp2lUiUwIl+LPEAI+l/pPpCb861as3Lw6MiRwwPWcHPTHtK
	 3yfssggqEuuZyb/vSp23c/eSxBpYNjo3ThgI8EKewLto4+hUsBP7vBoersh5jPdzjqv4c
	 /MYRukwzNK/aqb9mbe2naT5Ca+SzeCD4SGGnPTehcjSSPjpl4lJDBEfKrKig04sPEzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831103;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=H8JRPBnCrh1FiBLgsniYqDd1gHNYxdBoPS6HdR0fN1A=;
	b=pHsJsd0AHe3N2Qkp4LFHCKA1z/BoEv+laend9aOUrbc9+n/CngfKQW9/ngWtzeS7O6hl
	 //G+Xwem3R3T/rrqbCoaQUBydtloHTMy7Mme1MIIr3w4O3SPS2bz4l/a6eZbDs+LIh+M8
	 OYnHrLCWjt1oolFdZWeIafUpJhIlqX0SwqAjXqdYC5t++gYHdRaIOqygXJrzZ+T9yqO9u
	 KF5KI7z0Ua56whSoNydwDPSl0BB1Q8maSEVZF4aLd9BhHs15If1SM5AMffcgaOIQ7rXdR
	 i4evEAXpAzVmSp5dRMOLrgl1sTFke2sSyBKvUTY2hlNr6UUIdmFAAsR0dS5SFo6I44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Jc787REI;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED377606A33A
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 15:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED377606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Jc787REI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=H8JRPBnCrh1FiBLgsniYqDd1gHNYxdBoPS6HdR0fN1A=;
	t=1796831101; x=2112191101; b=Jc787REI+GFxBvXp13lZIWxkUANlAe50YTqkjix1D9Zxq2Z
	S4W1zbJZN6+fPgnClJr4TJqxSZPERFwGs2Bp3ECMsQ2N0zWcLb/WzrDFgNYu+BqWamL8KyW+0H6Bf
	ajsnguPyNKp6f0BVa9Fjk/pdjHvv2Y0H7TC7a82IViyeWBDCglAo1TT9nm9xtp6qinMyNlQZq7R0o
	6YthSv4bK2NlYOckKcpiH7x7TfYJYUs2N85BRIQzJzpgRLwXWlwBf4WoO6QK3az+sqCuRjmWj3mrJ
	/hsEWTLf7Y+FgCfIB+5H3Qt2Kpo6/PTV4X3C36H/Ok9bjAbw/Y2+3t5C/sJZTd6g==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJqj-00000003zNl-0LHC;
	Wed, 09 Dec 2026 16:44:57 +0100
From: Changwoo Min <changwoo@igalia.com>
To: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com
Cc: david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>,
	kernel-dev@igalia.com,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/7] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
Date: Thu, 10 Dec 2026 00:44:43 +0900
Message-ID: <20261209154450.1281432-1-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

BPF schedulers keep their per-task context in task local storage, or in
an arena allocation reached through it, and look it up in nearly every
callback. Each lookup is a bpf_task_storage_get() call.

This series adds p->scx.bpf_priv, an opaque u64 that the task's scheduler
sets with scx_bpf_task_set_priv(), typically to an arena pointer to its
task context. Any BPF program, tracing programs included, reads it with a
plain load. The value belongs to the scheduler that owns the task. Its
ops.init_task() can already set it: the value is staged and installed
when the task switches to the scheduler, and the switch away clears it.
The kfunc pins the task with the lock of an op called for it, or with
its pi_lock when no lock is held.

With sub-schedulers, a task that a scheduler reaches may belong to
another scheduler. scx_bpf_sched_id() returns the calling scheduler's
id, which is never reused, and scx_task_sched_id() in compat.bpf.h the
id of the task's owner. A reader holding the task's locks compares the
two, and a lockless one tags the value with its id.

- Patch 1 adds scx_bpf_sched_id() and scx_task_sched_id().
- Patch 2 moves common selftest helpers into util.c.
- Patch 4 adds p->scx.bpf_priv and scx_bpf_task_set_priv().
- Patch 5 converts scx_qmap as an example.
- Patches 3, 6 and 7 add selftests.

The scx side uses the field in its shared task data library and in
scx_lavd:

  https://github.com/multics69/scx/tree/changwoo/taskc-caching

scx_lavd without and with that branch was compared on a 2-socket AMD
EPYC 9R45 machine with 192 CPUs (SMT off), running 7.4-rc6 with this
series. Under sysbench OLTP against MariaDB, at a fixed request rate of
60% of the saturation throughput, bpf_stats shows ops.select_cpu() 12%
and ops.running() 18% cheaper per call. The BPF programs of scx_lavd
use 11% less of the total CPU time.

The other workloads were MariaDB at a fixed rate of 80% and with one
closed-loop connection per CPU, memcached under memtier, schbench,
stress-ng futex, fork and exec, and rt-app. None got worse.

The series is based on sched_ext/for-next (31f4eeaf9b7b).

ChangeLog v3 -> v4:
 - Maintain p->scx.sched also without CONFIG_EXT_SUB_SCHED, so that
   scx_task_sched_id() is a single load under RCU. Drop the task state
   check and the scx_set_task_state() change (Tejun, Andrea).
 - Let ops.init_task() set the value. It's staged in
   p->scx.bpf_priv_oob and installed when p->scx.sched switches, which
   also clears the old scheduler's value (Tejun).
 - scx_bpf_task_set_priv(): Check the ownership with p->scx.sched alone
   and drop the fast path (Tejun). Pin the task with the op's lock or,
   with no lock held, its pi_lock, and trigger an error elsewhere, with
   a helper shared with select_cpu_from_kfunc() (Tejun). Publish the
   value with smp_store_release() (Tejun). Provide the kfunc only on
   64-bit kernels (Tejun, Andrea, Sashiko). Reject it from
   ops.sub_caps_updated() (Tejun, Sashiko). Make scx_bpf_task_priv()
   take a const pointer (Sashiko).
 - Drop rq->scx.in_select_cpu, which nothing reads anymore.
 - scx_qmap: Cache the value from qmap_init_task() and drop
   qmap_enable(). Don't overstate what the tag guards against (Sashiko).
 - Selftests: Don't match every child of the runner (Tejun) or
   dereference p->real_parent in ops.exit_task() (Sashiko). Test staging
   from ops.init_task() when the scheduler loads, on fork and in the
   sub-scheduler handoffs. Share common helpers in util.c (new
   patch 2, Sashiko), avoid SCX_EQ() evaluating calls twice (Sashiko),
   report why a scheduler exited when a check fails, and open the
   skeletons before creating the sub cgroup.

ChangeLog v2 -> v3:
 - Address all the review comments from Tejun, Andrea and Sashiko.
 - Drop "sched_ext: Reset task fields after ops.exit_task()", applied
   as 82cd5232be43.
 - Drop "sched_ext: Mark a task enabled before ops.enable()" (Tejun).
 - The value belongs to the task's owner, from after ops.init_task()
   until ops.exit_task(), and is cleared after ops.exit_task() (Tejun).
 - scx_bpf_task_set_priv() checks the ownership under the task's locks,
   like scx_bpf_cpuperf_set(), and tracing programs can't call it
   (Tejun). Publish the value with smp_wmb() and WRITE_ONCE().
 - Replace the scx_bpf_task_sched_id() kfunc with the CO-RE helper
   scx_task_sched_id() (Andrea), which reports 0 for an unowned task
   (Tejun). Set the task state in one store, as the helper reads it.
 - Document how a reader checks the owner: compare the ids under the
   task's locks, or tag the value.
 - scx_qmap: Clear the value in qmap_exit_task(), use it in
   qmap_dump_task() (Tejun), and read it with scx_bpf_task_priv().
 - Selftests: Test the new lifetime, the locking rules and
   ops.init_task() in sub-scheduler handoffs. Count only the test's own
   tasks and work in a PID namespace (Tejun). Associate the syscall
   programs with the scheduler, use SCHED_OTHER instead of SCHED_FIFO,
   fix the skeleton leaks and SCX_EQ() double evaluations, check that
   the ops and writes the tests depend on actually ran, and skip where
   sub-schedulers aren't supported (Sashiko).

ChangeLog v1 -> v2:
 - Rename p->scx.bpf_data to p->scx.bpf_priv, scx_bpf_task_set_data() to
   scx_bpf_task_set_priv() and the compat reader scx_bpf_task_data() to
   scx_bpf_task_priv() (Andrea).
 - Reset the task fields after ops.exit_task() instead of before it
   (new patch 1). ops.exit_task() could set a value that reached the
   next scheduler in a sub-scheduler handoff (reported by Andrea).
 - Mark a task enabled before ops.enable() (new patch 2, suggested by
   Andrea). scx_bpf_task_set_priv() now accepts only enabled tasks,
   which drops v1's exception for ops.enable().
 - Add a selftest for the sub-scheduler handoffs (new patch 8).

v1: https://lore.kernel.org/r/20261201054850.780664-1-changwoo@igalia.com
v2: https://lore.kernel.org/r/20261203045618.982539-1-changwoo@igalia.com
v3: https://lore.kernel.org/r/20261206053728.2026272-1-changwoo@igalia.com

Changwoo Min (7):
  sched_ext: Add scx_bpf_sched_id() and scx_task_sched_id()
  selftests/sched_ext: Share common test helpers in util.c
  selftests/sched_ext: Test scx_bpf_sched_id() and scx_task_sched_id()
  sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
  sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
  selftests/sched_ext: Test p->scx.bpf_priv across class changes
  selftests/sched_ext: Test task field reset across sub-scheduler
    handoffs

 include/linux/sched/ext.h                     |  16 +-
 kernel/sched/ext/ext.c                        | 116 ++++++-
 kernel/sched/ext/idle.c                       |  28 +-
 kernel/sched/ext/internal.h                   |  28 +-
 kernel/sched/ext/sub.c                        |   5 -
 kernel/sched/ext/sub.h                        |  22 +-
 kernel/sched/sched.h                          |   1 -
 tools/sched_ext/include/scx/compat.bpf.h      |  68 +++++
 tools/sched_ext/scx_qmap.bpf.c                |  60 +++-
 tools/testing/selftests/sched_ext/Makefile    |   3 +
 .../selftests/sched_ext/cgroup_nr_cpus.c      |  26 +-
 .../selftests/sched_ext/sched_id.bpf.c        |  43 +++
 tools/testing/selftests/sched_ext/sched_id.c  | 119 ++++++++
 .../selftests/sched_ext/sub_core_caps.c       |  69 +----
 .../selftests/sched_ext/sub_handoff.bpf.c     | 172 +++++++++++
 .../testing/selftests/sched_ext/sub_handoff.c | 288 ++++++++++++++++++
 .../selftests/sched_ext/task_bpf_priv.bpf.c   | 163 ++++++++++
 .../selftests/sched_ext/task_bpf_priv.c       | 205 +++++++++++++
 tools/testing/selftests/sched_ext/util.c      |  82 +++++
 tools/testing/selftests/sched_ext/util.h      |   8 +
 20 files changed, 1395 insertions(+), 127 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/sched_id.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sched_id.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.c
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.c


base-commit: 31f4eeaf9b7bc78f210475a551e7d61840514c03
-- 
2.56.1

