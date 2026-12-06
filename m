Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535460;
	b=BAdio0jgLi4L9GU2upwu+P6A2cHZwYop1phIlQNUrrzus402WfyqQ1OPHPeqxCXzZJwb
	 +D59AwHyZMiwA8NkSPUKR9MOKGUzYMczPDWTOlZGqixPzDNuC/huBaGwHoWqF8gt8OMqK
	 9Ntxd1OMe8OlBYUsxHB2qfjdiyTdLuY477ujs9vKzO1uP1vb9Gzr1io7Idjy3gofBsJzY
	 QxFOAzAI3PYsl7PBpctbeL7p5i+7HFH+ZmTnsnu/vHcYCabDmd15WeCfr0pFidRNH+14g
	 ALzon2J2fQJcHMYgMfCUhRyLAeQZsyy+9DuuOP2MRZJ0Wu86CCuWXYvC6BSvl2JYKoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535460;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qzR3obJSMdKL3RjtRzZyIvoNHSOh0rZ4YpGkAhl0L1Y=;
	b=gKFvAXKUg3zHlMLBqb3yky1h4R+lak/iqVt330LvJNA2hxqSvByxJhJ2qbSAgC2/Wjlk
	 5zIzhIMrrDrTN94bsVh3Wcamzl5iM8q47FT2zV1htHHaK6QW9NrW9M1nAgR0Kblk7V/hh
	 eNkjxp0XAUHl3Z2HO+xjH+QvBCGEn0vR+MjRe9H3nf/1P5TkeRf6Eol+UaBriBGmV3zNv
	 kAmDXepM4lKOUnB7AHiGYmmJ/aIdidJb2fTyn3as80YNHCK0KKKj4dlzlOHHi1A92DRCb
	 UD6zAU6UyNvbAYfuoOpm+u1n1KfEW86zIVVwjzkiJK4SCk7nwIxWqDc0iz+PeSqw/HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=IUf6qEUc;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F023606A31F
	for <sched-ext@lists.linux.dev>; Sun,  6 Dec 2026 05:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F023606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=IUf6qEUc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=qzR3obJSMdKL3RjtRzZyIvoNHSOh0rZ4YpGkAhl0L1Y=;
	t=1796535458; x=2111895458; b=IUf6qEUcZWMDO68hhDlUugVBxfjYVT+jnNyzZfGmpTQ4TZ8
	NaZZTSwaOeTL8uM3ZQ6x7D5YrXXs1wZdpfKk9j5jkcYpSAMwY2n+SnZSFfzDjEZBcqxwRbjSYm1FE
	iddCQL20nH1XP0StAIe5bBHrF+baHHacyG7jV1hhuxzisL7xHJTtbu3A8NfgFCfCYJwi4BAIhppNs
	53wQj6v5stafEFiNlYazdCcyRnVRUEDUlUT7XBlZV7u3Wc/2E8qxOJpiWpmGSfITr/rn1rYbTCYJ+
	JgwfJauInXfsxReobtaLHtnOP7cCLl08T0KU4iqaf6pHNDR3P+bD3AFdcISiyKcQ==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xa4wI-00000002dMl-2ppg;
	Sun, 06 Dec 2026 06:37:35 +0100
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
Subject: [PATCH v3 0/6] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
Date: Sun,  6 Dec 2026 14:37:22 +0900
Message-ID: <20261206053728.2026272-1-changwoo@igalia.com>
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
plain load. The value belongs to the scheduler that owns the task, from
after ops.init_task() until ops.exit_task(), and the kernel clears it
after ops.exit_task(). The kfunc checks the ownership under the task's
locks. Like scx_bpf_cpuperf_set(), it can be called from an op called
for the task or with no lock held.

With sub-schedulers, a task that a scheduler reaches may belong to
another scheduler. scx_bpf_sched_id() returns the calling scheduler's
id, which is never reused, and scx_task_sched_id() in compat.bpf.h the
id of the task's owner. A reader holding the task's locks compares the
two, and a lockless one tags the value with its id.

- Patch 1 adds scx_bpf_sched_id() and scx_task_sched_id().
- Patch 3 adds p->scx.bpf_priv and scx_bpf_task_set_priv().
- Patch 4 converts scx_qmap as an example.
- Patches 2, 5 and 6 add selftests.

The scx side uses the field in its shared task data library and in
scx_lavd:

  https://github.com/multics69/scx/tree/changwoo/taskc-caching

scx_lavd without and with that branch was compared on a 2-socket AMD
EPYC 9R45 machine with 192 CPUs (SMT off), running 7.4-rc4. Under
sysbench OLTP against MariaDB, at a fixed request rate of 60% of the
saturation throughput, bpf_stats shows ops.select_cpu() 9% and
ops.running() 12% cheaper per call. The BPF programs of scx_lavd use
6% less of the total CPU time.

The other workloads were MariaDB at a fixed rate of 80% and with one
closed-loop connection per CPU, memcached under memtier, schbench,
stress-ng futex, fork and exec, kernel builds and rt-app. None got
worse. stress-ng futex throughput improved by 10% and the memtier p99
latency by 12%.

The series is based on sched_ext/for-next (31f4eeaf9b7b).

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

Changwoo Min (6):
  sched_ext: Add scx_bpf_sched_id() and scx_task_sched_id()
  selftests/sched_ext: Test scx_bpf_sched_id() and scx_task_sched_id()
  sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
  sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
  selftests/sched_ext: Test p->scx.bpf_priv across class changes
  selftests/sched_ext: Test task field reset across sub-scheduler
    handoffs

 include/linux/sched/ext.h                     |  11 +
 kernel/sched/ext/ext.c                        | 111 +++++-
 tools/sched_ext/include/scx/compat.bpf.h      |  85 +++++
 tools/sched_ext/scx_qmap.bpf.c                |  69 +++-
 tools/testing/selftests/sched_ext/Makefile    |   3 +
 .../selftests/sched_ext/sched_id.bpf.c        |  43 +++
 tools/testing/selftests/sched_ext/sched_id.c  | 129 +++++++
 .../selftests/sched_ext/sub_handoff.bpf.c     | 166 +++++++++
 .../testing/selftests/sched_ext/sub_handoff.c | 341 ++++++++++++++++++
 .../selftests/sched_ext/task_bpf_priv.bpf.c   | 129 +++++++
 .../selftests/sched_ext/task_bpf_priv.c       | 195 ++++++++++
 11 files changed, 1276 insertions(+), 6 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/sched_id.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sched_id.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.c
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.c


base-commit: 31f4eeaf9b7bc78f210475a551e7d61840514c03
-- 
2.56.1

