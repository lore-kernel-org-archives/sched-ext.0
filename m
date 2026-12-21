Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872291;
	b=vG7eAZfSSpqkdmPF/zO/Np3JO0lWgVDaxDqGcLry7r+Dt7m70pkMgXJFFyy7B7mS3eyO
	 cQgWc+1+umXFwHTXIQH2cUcKqvPg/ud87hbmLAdREBPW4bNaRiQkYQcASefucvdB66gjd
	 k9hMoLg7fFGGAXggokDdCaolllVzU0+Sg8W+jBYJL3DkHsePeHHPt0aIEnzWO61KfNJVn
	 coX9xj0XF8yOkBEUIKRWmWDgy/fOulcKDSO11F7DwERgtABTBoHmOQPbOt76szIrq5cah
	 rALdQRQpCqDqSXP5M32FqMI/UAVztzN+MtA/hRNDidpUudZ092xdy0Vy8W6Ny3sRIlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872291;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject;
	bh=x4eBY32kTYJ5xvJV4OyUI4tJ9tiVjkV3PPZ9LnoymtU=;
	b=NrM8xaqqQpQctL8kbYf5afEj249c1YuqC0zJ5N+1E7EVJcBV50nEGUTG2MU2kXYDG1wx
	 jIrb2JySApu5l9BTIntpAIrZiy3v5oFu/wbt349cV/kjInao2e12EnBs4GcZRVThiT/qV
	 q6JX3ov6kxLFZNmXmu7D/X23bNcyHQnN6g67GEWT4cxbW7FL51eAL+S02nvnZ7g4Iovss
	 uU0L8mPdCm2SOgEtOR98Ta77DfCx0RAIo+cYhR7TxqPkzJnwJGmkDWphN52a1glgJ5jvT
	 tQwXMGL5Vz+1Xq4UG032yfNa3aSShP0O6eZgdmVd/+FIQjSlVcjz7Q2rzaOYSxcfoWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmy0wc9f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BD6606A31A;
	Mon, 21 Dec 2026 16:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmy0wc9f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0B7F1F000DC;
	Mon, 21 Dec 2026 16:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872291;
	bh=x4eBY32kTYJ5xvJV4OyUI4tJ9tiVjkV3PPZ9LnoymtU=;
	h=Date:From:To:Cc:Subject;
	b=lmy0wc9fP2FHWFCwvzt576e95jZe1yyY9N4r9Cql/ctV0E9MQFuqjs615+uT7poR6
	 rS5z9GdIQw0z9g9PBFnbJWpofAG+lvUwsXV+jmkk2YSAxGMuSKRf0DJGcPgHp8fuQ9
	 m4J/+EUlcoc7xNChCmquC+2xpbq+WPELKYROGCOXYebzzoMPXZcpm9t94JPC1iRfve
	 tscwR67YypG5KV2lq8nxoXtIeiujoxoYm9UEgmpuJTpYRYqC5rzTxnuI6dI5zK40Jf
	 kEcPdJkqpHcBtHQBe3eU30v9D+NYs0vDIjVFNEGf4PXiOLqLixi8hsbnr1D3aV6DoX
	 KoFc8lMFcZtLw==
Date: Mon, 21 Dec 2026 06:58:10 -1000
Message-ID: <40ebb1d471935cf59d60a0ea567f22e1@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
 Changwoo Min <changwoo@igalia.com>, Emil Tsalapatis <emil@etsalapatis.com>,
 David Dai <david.dai@linux.dev>, sched-ext@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: [GIT PULL] sched_ext: Changes for v7.5
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list

Hello,

The following changes since commit b116ac6087541d3d98031e786adbe9c733cd6df3:

  selftests/bpf: Time tc_edt from its first packet with data (2026-10-21 17:50:51 +0000)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tj/sched_ext.git tags/sched_ext-for-7.5

for you to fetch changes up to afaeb6719b9a33b248254f1fa849dc2b87529f2f:

  sched_ext: Expose WF_CURRENT_CPU as SCX_WAKE_CURRENT_CPU (2026-12-18 07:48:59 -1000)

----------------------------------------------------------------
sched_ext: Changes for v7.5

A relatively quiet cycle.

The branch merged bpf-next's v7.4 pull for a dependency during the v7.4
merge window. All of that is in mainline since v7.4-rc1, so this pull has no
bpf changes and no ordering requirement.

The first two items are fixes that landed too late in the v7.4 cycle and are
routed through here. Both are marked for stable.

- Stale fair load could stall the PELT clock after every task switched to
  sched_ext. Touches sched/fair.

- Queued wakeups told BPF schedulers that CPU selection was skipped when it
  wasn't. In sched/core, with a wake flag renumbering on top.

- An oversized exit dump length is rejected at load. The idle CPU search
  skips NUMA nodes without CPUs.

- Example scheduler fixes: starvation in scx_qmap, restart failures in
  scx_pair, scx_flatcg and scx_qmap, and a dispatch buffer overflow in
  scx_userland.

- Header syncs with the scx repo, new selftests and selftest fixes, and
  comment and documentation updates.

----------------------------------------------------------------
Andrea Righi (1):
      sched_ext: Remove the foreign CPU check from the kick_sync wait

Cheng-Yang Chou (1):
      sched_ext/idle: Skip nodes without CPUs

Jonathan Bastari Thamrin (1):
      selftests/sched_ext: Reduce rt_stall measurement noise

Kuba Piecuch (4):
      sched_ext: Clarify ops.sub_caps_updated() context and intended use
      sched/core: Preserve WF_RQ_SELECTED across queued wakeups
      selftests/sched_ext: Test SCX_ENQ_CPU_SELECTED with queued wakeups
      sched/core: Renumber WF_MIGRATED and WF_RQ_SELECTED consecutively

Michal Blaszczyk (1):
      selftests/sched_ext: Add class_switch_stall test

Peng Huang (1):
      sched_ext, sched/fair: Flush removed fair load on scx_switched_all

Sechang Lim (1):
      sched_ext: reject oversized exit_dump_len

Shaojie Sun (2):
      tools/sched_ext: Add "arena" BTF type tag to the __arena qualifier
      tools/sched_ext: Document clang requirement for arena schedulers

Tao Cui (5):
      tools/sched_ext: scx_flatcg: Reset the stats baseline on restart
      tools/sched_ext: scx_pair: Reset pair_id on restart
      tools/sched_ext: scx_qmap: Add the missing options to the usage synopsis
      tools/sched_ext: scx_qmap: Reset the hier stats baseline on restart
      tools/sched_ext: scx_userland: Check dispatch buffer slots before inserting

Tejun Heo (12):
      sched_ext: scx_qmap: Drop the compat code
      sched_ext: scx_qmap: Queue re-enqueued lowpri tasks on their FIFO
      sched_ext: Regenerate tools autogen enum headers
      sched_ext: scx_qmap: Read SCX_RESCUE_DISABLE through the enum lookup tables
      sched_ext: Merge tag 'bpf-next-7.4' of git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next into for-7.5
      sched_ext: Don't sign-extend unsigned enums in __COMPAT_read_enum()
      sched_ext: Sync tools autogen enum lookup tables from the scx repo
      sched_ext: Sync common and compat headers from the scx repo
      sched_ext: Drop stale entries from the enum lookup tables
      sched_ext: Say "hosting" instead of "running" in scx_exec_sched() comments
      selftests/sched_ext: Fix enable_cmask load failure on older clangs
      sched_ext: Expose WF_CURRENT_CPU as SCX_WAKE_CURRENT_CPU

 include/linux/sched.h                              |   6 +-
 kernel/sched/core.c                                |  10 +-
 kernel/sched/ext/ext.c                             |  24 +-
 kernel/sched/ext/idle.c                            |   4 +-
 kernel/sched/ext/internal.h                        |  42 ++--
 kernel/sched/ext/sub.c                             |  14 +-
 kernel/sched/ext/sub.h                             |   2 +-
 kernel/sched/fair.c                                |   7 +-
 kernel/sched/sched.h                               |   9 +-
 tools/sched_ext/README.md                          |  29 +++
 tools/sched_ext/include/scx/bpf_arena_common.bpf.h |  27 ++-
 tools/sched_ext/include/scx/common.bpf.h           |   9 +
 tools/sched_ext/include/scx/compat.bpf.h           |  16 +-
 tools/sched_ext/include/scx/compat.h               |  10 +-
 tools/sched_ext/include/scx/enum_defs.autogen.h    |  11 +
 tools/sched_ext/include/scx/enums.autogen.bpf.h    |  21 +-
 tools/sched_ext/include/scx/enums.autogen.h        |   7 +-
 tools/sched_ext/include/scx/enums_abi.autogen.h    |  21 +-
 tools/sched_ext/scx_flatcg.bpf.c                   |   5 -
 tools/sched_ext/scx_flatcg.c                       |   1 +
 tools/sched_ext/scx_pair.c                         |   3 +-
 tools/sched_ext/scx_qmap.bpf.c                     |  40 ++--
 tools/sched_ext/scx_qmap.c                         |  19 +-
 tools/sched_ext/scx_userland.bpf.c                 |   8 +
 tools/testing/selftests/sched_ext/Makefile         |   2 +
 .../selftests/sched_ext/class_switch_stall.bpf.c   | 120 ++++++++++
 .../selftests/sched_ext/class_switch_stall.c       | 245 +++++++++++++++++++++
 .../testing/selftests/sched_ext/enable_cmask.bpf.c |   1 +
 .../selftests/sched_ext/enq_cpu_selected.bpf.c     | 111 ++++++++++
 .../testing/selftests/sched_ext/enq_cpu_selected.c | 215 ++++++++++++++++++
 tools/testing/selftests/sched_ext/rt_stall.c       |  92 ++++++--
 31 files changed, 1001 insertions(+), 130 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/class_switch_stall.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/class_switch_stall.c
 create mode 100644 tools/testing/selftests/sched_ext/enq_cpu_selected.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/enq_cpu_selected.c

-- 
tejun
