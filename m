Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273790;
	b=SrfQxThg8dD9TTfo8eU/26hMzPW0mj19pLBRN2m94e1AYxi59DyL0FVscFZqLNDCQsks
	 Wi6LR9apwxaHnhiI17bL4ja2U3gtdkY94mpQrmoCUEORDhpx1NfO35qZltcHzlJ4UaUEP
	 0jM8hNgIPN4chG0FOQ51r9fFIrajxV8VIUVYZ3JiW1AvUcRmOvGRPrgVvbUdY/iAGyCF8
	 h46zhwgQtCb2WH5lDziffXD9yCNIfEp4NWXbUXHbUWsXDykeW8YR38x2mG+8l8O4jWzns
	 nU3lNYefMilcu8fBWBd2LGbnTHawqgsx/nkl7rouH0rL0GPDlQDHdlRWX5J3w826C7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273790;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kUZhzINzaxNLgxWGDRwDrrI7LFdGbMOEoaz2hX/OZ2I=;
	b=26zDC3A2aHHwCNz25njrEh2k9iLmKVU7mn9zQlpWjh6nEgG2+wHm+F1TyL0mu/Id59vz
	 9wGSGxzgq4RrPpACc10NEk8ciJbr9Hei84F2Tr0SlmfC/bglcqptUGZFFamE6WrmeR3sU
	 r0m91fONmaWU7r6sALq4yXT+WuqnVTdOf23Qtce/VauEuATazePZa4smpeCDLU9u8/MWO
	 JGcfr0juU61fPzUMmBWJszMCttIsU3VU0hk17CUVYROZnCZSRDDvDoc4tPQLT5okJwIoB
	 D17fVOCKW4Gj4QKWsfMWjinPREOpsR915TgHzfaZWu867sSG/QuucCzq40zdnqGZijA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=p9jdi9lX;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E44F606A322
	for <sched-ext@lists.linux.dev>; Thu,  3 Dec 2026 04:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E44F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=p9jdi9lX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=kUZhzINzaxNLgxWGDRwDrrI7LFdGbMOEoaz2hX/OZ2I=;
	t=1796273788; x=2111633788; b=p9jdi9lX7ia/LLCg8Gx+RAvLiRzDNjbrIIYEJ8D54xTONaA
	2vLh1sF0NrtvpHHD6Dvk9pVV2xTpmZjjqy72lPl6EmSj4rgGCbIKQY5+0EHKD8F+C91r/CTezomWV
	sDSfg1W2/DDNBc6vB4OmK8miAS39OL+ZlSLsTceh67vsCcFNxCkJrAE5yUYoAlsRegTwpwx7WjSdI
	vdBOZpB7K7Moxso5MOAwUZ1CLqy5kyWeFlvwAVhp5qa8+Q8J1Z8XKqzOhW6WH7Xo+iZj+jEK2EPrx
	4HfEm/HWWqK0he4Ef1bbTr7/2Sw3J8pEU0Ud3j7evsepSqlh59aZCarRoh/a4v+g==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xYyro-00000001Twi-1fdP;
	Thu, 03 Dec 2026 05:56:25 +0100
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
Subject: [PATCH v2 0/8] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
Date: Thu,  3 Dec 2026 13:56:10 +0900
Message-ID: <20261203045618.982539-1-changwoo@igalia.com>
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
plain load. The kernel clears it when the task leaves the scheduler's
control, after the last op the scheduler runs for the task.

With sub-schedulers, a task a scheduler reaches may belong to another
scheduler. scx_bpf_sched_id() and scx_bpf_task_sched_id() let a scheduler
tag the value with its own id, which is never reused, and recognize its
own values.

- Patch 1 resets the task fields after ops.exit_task(), so that a value
  ops.exit_task() writes doesn't reach the next scheduler in a
  sub-scheduler handoff. It fixes dsq_vtime today.
- Patch 2 marks a task enabled before ops.enable(), so that
  scx_bpf_task_set_priv() can accept only enabled tasks.
- Patch 3 adds scx_bpf_sched_id() and scx_bpf_task_sched_id().
- Patch 5 adds p->scx.bpf_priv and scx_bpf_task_set_priv().
- Patch 6 converts scx_qmap as an example.
- Patches 4, 7 and 8 add selftests.

The scx side uses the field in its shared task data library and in
scx_lavd:

  https://github.com/multics69/scx/tree/changwoo/taskc-caching

scx_lavd without and with that branch was compared on a 2-socket AMD
EPYC 9R45 machine with 192 CPUs (SMT off), running 7.4-rc4 with v1 of
this series. Under sysbench OLTP against MariaDB, at a fixed request
rate of 60% of the saturation throughput, bpf_stats shows
ops.select_cpu() 9% and ops.running() 12% cheaper per call. The BPF
programs of scx_lavd use 6% less of the total CPU time.

The other workloads were MariaDB at a fixed rate of 80% and with one
closed-loop connection per CPU, memcached under memtier, schbench,
stress-ng futex, fork and exec, kernel builds and rt-app. None got
worse. stress-ng futex throughput improved by 10% and the memtier p99
latency by 12%.

The series is based on sched_ext/for-next (05fb9c3599fa).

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

Changwoo Min (8):
  sched_ext: Reset task fields after ops.exit_task()
  sched_ext: Mark a task enabled before ops.enable()
  sched_ext: Add scx_bpf_sched_id() and scx_bpf_task_sched_id()
  selftests/sched_ext: Test scx_bpf_sched_id() and
    scx_bpf_task_sched_id()
  sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
  sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
  selftests/sched_ext: Test p->scx.bpf_priv across class changes
  selftests/sched_ext: Test task field reset across sub-scheduler
    handoffs

 include/linux/sched/ext.h                     |  13 +
 kernel/sched/ext/ext.c                        | 104 ++++++-
 tools/sched_ext/include/scx/compat.bpf.h      |  46 +++
 tools/sched_ext/scx_qmap.bpf.c                |  58 ++++
 tools/testing/selftests/sched_ext/Makefile    |   3 +
 .../selftests/sched_ext/sched_id.bpf.c        |  47 ++++
 tools/testing/selftests/sched_ext/sched_id.c  | 103 +++++++
 .../selftests/sched_ext/sub_handoff.bpf.c     | 102 +++++++
 .../testing/selftests/sched_ext/sub_handoff.c | 265 ++++++++++++++++++
 .../selftests/sched_ext/task_bpf_priv.bpf.c   |  64 +++++
 .../selftests/sched_ext/task_bpf_priv.c       | 147 ++++++++++
 11 files changed, 944 insertions(+), 8 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/sched_id.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sched_id.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_handoff.c
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/task_bpf_priv.c


base-commit: 05fb9c3599fafa37ff5d02519afec32d45c4a295
-- 
2.56.1

