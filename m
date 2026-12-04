Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404312;
	b=hr7oR6kAqZPzh38trqvy6WlJc+gUw5QpsCtY8D3mqudJyiEadUFYTlxjQYPx1YXCRB5V
	 O9B6JeEkI6Fkqc1DbFBv1tcbZCfwSkO8yWX2UMIyZAmTN7zEhKwNNDGJM1fCsw7iNxSM0
	 SZH6jkp+Ila5k7GpdHQqw8dh2eJWv1I7zr/U57AK/xSP1L8ClXkdIoF7ns3BMs3qGDE3F
	 cKBPAJpSVcNFTlsXwkJ9rsiLsmM7iuTyhEYxEGS6zoS4HxUN3wN72qppoM2ylS5e4rfrE
	 7P3m1mgZVcuIEaCo0p/GyEQlqXGOZ/Fh8H6c4KhjaoboGDYaIvhguBKGbzhW05iAt/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404312;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject;
	bh=bZ5tI55q9kPqdjSIlI8JVx1SULu63zSD5JFwXF6U+IM=;
	b=uOqvOXb+9QjFudwvAzI7m3Bqq4fmUjioLNyYzusqourZJmxIKDcGFZ9iG1LnlC51izCj
	 8BfZph4m6O3NlySiXpANfn/Q2Fu3BfCeZ2nY2xETMRM/7d1/XsA3sCqTihR5H0tCwftbK
	 xZM+U85qwKxSZj0S2B8I/KhsQ5mlvu4HbejFmHhKAgiGS2EnTxupUo5HrlTnwqiR9XYUM
	 63d0/VaHP8qhqZXmKseInmzNNSl66PTXW3oOESQoe9gvZG/AYwvDpIRvicAjzF3OxGokr
	 AsEcDtuyQ9aQm0iPEEEDvdaz3Mjp4/KstFHciLMiR3u3CtXMCUDvEby2JMWPdeIm2qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohvx07qo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AAE606A322;
	Fri,  4 Dec 2026 17:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohvx07qo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60321F00A14;
	Fri,  4 Dec 2026 17:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404312;
	bh=bZ5tI55q9kPqdjSIlI8JVx1SULu63zSD5JFwXF6U+IM=;
	h=Date:From:To:Cc:Subject;
	b=ohvx07qoWUIEcwdtVHO8oCB7RRaC2eJ09NE4YlPE9Og5QVaem4t7AelaaS9fspN2+
	 FTz6WvLyg0RRnpVoU/8SfstEojY91llFCp9+ZCT0Rci2DJuYLiwuEj92thLf9mwGgC
	 Qu2ryO1NqrRu9gVZfwwFlYTPX/JrBunczsxTO170ybl1Yb/2DJJUpS7hhtLFO7qriQ
	 TUEMpjS1Q0mXpRbi/PR6XxBcDYXKyMyI0Cfga6iFe4FjJCxrz0wEn6KVoLkCmqlfDW
	 b/NCszq2zkGIL3uBSYu9Ei3DUajXTS2DpOthse+QPtpSnbHEoFNZhIO1hBSV/HYC1H
	 xisszomQTiqTw==
Date: Fri, 04 Dec 2026 07:11:50 -1000
Message-ID: <6d3898fd23bd2d67f573f5dc5018094c@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
 Changwoo Min <changwoo@igalia.com>, Emil Tsalapatis <emil@etsalapatis.com>,
 David Dai <david.dai@linux.dev>, sched-ext@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: [GIT PULL] sched_ext: Fixes for v7.4-rc5
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list

Hello,

The following changes since commit 97e1c7d467d07734f8f5c8c64730e1f7c415bd46:

  sched_ext: Attach fair_server before tasks fall back to fair on disable (2026-11-24 22:48:52 -1000)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tj/sched_ext.git tags/sched_ext-for-7.4-rc5-fixes

for you to fetch changes up to 82cd5232be43ff25236c47d7c9126b3f0777359d:

  sched_ext: Reset task fields after ops.exit_task() (2026-12-04 07:00:38 -1000)

----------------------------------------------------------------
sched_ext: Fixes for v7.4-rc5

- The kfuncs that print messages for BPF schedulers read the format string
  with no length limit and could see it change between validation and use.

- An exiting task could keep pointing at a scheduler that was later freed.

- A task dispatched to a shared queue could be taken off it by another CPU
  before the dispatch finished and then never run again.

- With core scheduling, a sub-scheduler's task could run on a CPU that the
  sub-scheduler isn't allowed to use.

- Smaller fixes: kfuncs that depend on the caller's locking context are now
  rejected from the sub-scheduler capability callback, and a task's exit
  callback could leave stale scheduling state for its next scheduler.

----------------------------------------------------------------
Andrea Righi (1):
      sched_ext: Fix unbounded format string reads in the bstr kfuncs

Changwoo Min (1):
      sched_ext: Reset task fields after ops.exit_task()

Chris Mason (1):
      sched_ext: Don't skip NONE tasks in sched_ext_dead()

Kuba Piecuch (8):
      sched_ext: Factor out release_dispatching_and_lock_task_rq()
      sched_ext: Fix ops_state and ops.dequeue() locking races in dispatch
      sched_ext: Remove scx_wait_dispatching()
      selftests/sched_ext: Test that ops.dequeue() runs with the task's rq locked
      sched_ext: Enforce SCX_CAP_BASE in core-sched task selection
      selftests/sched_ext: Add sub_core_caps test for core-sched SCX_CAP_BASE
      sched_ext: Reject rq-lock-sensitive kfuncs from ops.sub_caps_updated()
      selftests/sched_ext: Add sub_caps_kfunc test

 kernel/sched/ext/ext.c                             | 427 +++++++++-----
 kernel/sched/ext/internal.h                        |   5 +-
 kernel/sched/ext/types.h                           |   1 +
 tools/testing/selftests/sched_ext/Makefile         |   2 +
 .../selftests/sched_ext/dequeue_remote.bpf.c       |  34 +-
 tools/testing/selftests/sched_ext/dequeue_remote.c |  37 +-
 .../selftests/sched_ext/sub_caps_kfunc.bpf.c       |  66 +++
 tools/testing/selftests/sched_ext/sub_caps_kfunc.c | 107 ++++
 .../selftests/sched_ext/sub_caps_kfunc_fail.bpf.c  | 109 ++++
 tools/testing/selftests/sched_ext/sub_core_caps.c  | 616 +++++++++++++++++++++
 .../selftests/sched_ext/sub_core_caps_root.bpf.c   |  78 +++
 .../selftests/sched_ext/sub_core_caps_sub.bpf.c    |  84 +++
 12 files changed, 1407 insertions(+), 159 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/sub_caps_kfunc.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_caps_kfunc.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_caps_kfunc_fail.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_core_caps.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_core_caps_root.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/sub_core_caps_sub.bpf.c

-- 
tejun
