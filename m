Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848979;
	b=pQ0vwAzlxAQ39mSUWJVCk8kyZQdTlQjlfdhx6tDRKfeLjWIqc9ArhDAs+0kwZCNxcE48
	 Sr3I04be7xu0Z/0FHl6cCeMfTKJ64R2g2GfZ5RtZEWI0oqc4r/O/dWjgvlbHxu11NJXMs
	 mfcms9NmZAf9jN7WojsVcmGytOaWXLitnGFBasjYY2kkU11N2VICFu55wTJsbW+AWaltc
	 K8P1RGE4msJXb0AKtk+T31My2lzKSNJMlRBjbatOTqzXESlOTmA9kFZzq5dkgkXjk0TFz
	 97yQkkfsj3ATjmnTIJ70iQJHbmnda4mpimsMd9rkxXTyDqnLzhhyT5M34HMtPTriySQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848979;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=jPsYnUstJirt6exwwAHGOtDSCogI5akLb/AUaLTrI4g=;
	b=sUqgAqxfvCjVKLw7+I4BcuzqkfvKSHDLy8i9TJtMmaOQX9EtUpp66WIdkUdPx87LFPk0
	 qhec7MCSDCYOMOkipVbe0BrnYiRoKytW4/ohzLG0PwpDk/zqvjrwelBjGqvLgF+gV/Vcs
	 o2daf5MAaZWCIZfUecG1ILeXXeOC5O9eq6btd1ge+IdoDSEACjrb5Y2RueN+wdHOJuKZs
	 mRKiaQ47nkq2r/ozx/DZyDsU4W+iPtDx9bJ+kjZv76vlM/PZlZy6Mp9lIVWsskLd9tFSL
	 ySg5YfBwCLc3LxNtHb6ifocMtne3sphYqFcx2NOx+lJurZfJwN1wRvuAHPEkaFiDd5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ma8bcQo6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45166606A31A;
	Mon, 21 Dec 2026 10:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ma8bcQo6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848978;
	b=C7BH45CBp3G8G6pYFOwwxDkq52SI5LZyQGuwuCzTAuNrHuIjNwnf9JH4mqfwpHJVyzab
	 VNhwg979XBWv1M0JDU+Z1rEGiMGLKYw/n0bc5YFJPK7QVF47py1Mg/voqOqQCWpccEgeE
	 D7qn7eTcvs14lCn5xkgjSIRXEbn8BJf+ntUxoBq4a1AqXEPchpwxt4QyJySBreBnvQwIi
	 5j8YTVFU9CotXdQphZL7Ef2rGtKTuw+qt8sf8wrtEUq3tUskEnDe8AGvBLMi5o7WXiMbi
	 x8X2JBnLIq55/2JAhRFdyH4VnmBlzLHur3LAhi3icE0dtLaJYQ7bm8ivD+cNucYJ0nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848978;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jPsYnUstJirt6exwwAHGOtDSCogI5akLb/AUaLTrI4g=;
	b=Uz65puxsFlp57cseV0Lyjy8Hx2hsxaElo6/0L39nHFrowVmseGLb/pHESBE+7a/JBefs
	 IBSo0ZpFU62nSyuJTCBA+xnjyKEGd4zXa82sms+7r8LUCPP7Fy8Jufltg9e6G6OIfX7bv
	 44tU4BUd3yGqfQAatMRGZPsY7+nDp4Z1k/OybXV+xl+z/WxEgOJy/0A4snwt03EGnTHxD
	 nwVv4awmCGX71Ou1BqESTtC729pmpQJoaXRJGApxQMzDbp3sMS7VHPhKtK8b3FwvuPbru
	 +U8MZ/vkt9AL9glNa/lJXe+sQq02tbOs9w5U/RX+ifIuupJBp0n85/AzIxx5rsJMmCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3914A1F000D9;
	Mon, 21 Dec 2026 10:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848978;
	bh=jPsYnUstJirt6exwwAHGOtDSCogI5akLb/AUaLTrI4g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ma8bcQo65DThTSDI3hg1I1Lh3oSoeoYZEyaKq0qpqqDp5eZL0N4UpHamXID14ZR08
	 d5c3TyA9IocaPPbbuRPGWeGPTvJ7LK7Zt4g/k3w4KpIye/yY42T+ARnKtJxhUZxk8P
	 VyP6sktCr8XnivylJk2WKIlfkSMsHARxCptSS+lmaLftofuW8TIkCrdA5WHLr11SH0
	 AN5th7CFZOOXaeY1e7xPX47ySuG2TS7/DF1qCR0DhxM+zf/1oY1VXXEHmNChKIhGT8
	 yvvXm/ODyr/nlEGujPMmK1gG5epuhqR1j+nKPWafd97yNBcRwEF2f0iX+7hEVzvdv1
	 UOXzDKljMAhzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BC0F56190;
	Mon, 21 Dec 2026 10:29:37 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Subject: [PATCH 0/2] sched_ext: Fix two lockdep-invisible fork/hotplug
 deadlocks
Date: Mon, 21 Dec 2026 18:29:32 +0800
Message-Id: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQ7CIBCF4as0s3YSGQ0mXsW4oMO0IA0QoKZJ0
 7uLuvwW7/07VCleKtyHHYq8ffUpdqjTAOxMnAW97QY6k1ZECrNp7HDyGwYp8YqVN5xSCehSy8s
 6oxVjl8QBrVL6RprVhQz0v1ykz36tx/Pvuo4v4fYNwHF8APYGlcyNAAAA
X-Change-ID: 20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-d116726c132a
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
 Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Cheng-Yang Chou <yphbchou0911@gmail.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, 
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, linux-mm@kvack.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848976; l=3493;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=4sklmT1tTo6BvpTcrkYhaFl2JZTjUmwFCMmt9Wqqykg=;
 b=2ZP5VJgIm9xOdqUJZ68O7xG4r69sacapah/yCNZdS8X1V6t5sSuHjUP4r4Pi+xMKT6RtqxqIL
 pYZo0mQPct6Cow7V0ouuAz15At14e0/LNNKRha2PRY/e28k4eaVmm0R
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com

This 2-patch series fixes two lockdep-invisible deadlocks in sched_ext
between scx_fork_rwsem, CPU hotplug (kthreadd creation via completion),
and cgroup_mutex:

1. Patch 1 moves static_branch_enable(&__scx_tid_to_task_enabled) out of
   the scx_fork_rwsem write section in scx_root_enable_workfn() so
   static_branch_enable() -> cpus_read_lock() cannot deadlock against
   _cpu_up() -> kthread_create_on_cpu() -> kthreadd -> scx_pre_fork().
   Keeping the static key avoids adding any acquire load to fork, exit,
   or scx_bpf_tid_to_task(), while tolerating -EEXIST in the initial
   enable task walk handles concurrent scx_post_fork() inserts cleanly.

2. Patch 2 defers scx_pre_fork() from sched_fork() to
   sched_cgroup_fork() (re-evaluating p->sched_class under
   CONFIG_SCHED_CLASS_EXT, scx_fork_rwsem, and p->pi_lock) and reorders
   all four sched_ext writer paths (root/sub enable and disable) to take
   scx_cgroup_lock() before percpu_down_write(&scx_fork_rwsem). This
   eliminates the 4-thread deadlock involving scx_fork_rwsem,
   cgroup_mutex, cpus_read_lock(), and kthreadd, and also closes the
   window where scx_root_disable() called scx_cgroup_exit() before
   excluding forks.

Based on tj/sched_ext.git for-next (31f4eeaf9b7b); verified clean
against current for-next (b9029d4fb8e6) with no overlapping changes.

An AI coding assistant helped audit the locking paths, prepare the
patches and commit messages, and run the container build and QEMU
verification.

Verification (Debian 12 arm64 container, gcc 12.2.0, clang 14.0.6,
pahole v1.24, qemu-system-aarch64):
- W=1 build matrix (0 warnings in touched files):
  - full (CONFIG_SCHED_CLASS_EXT=y, EXT_GROUP_SCHED=y, EXT_SUB_SCHED=y)
  - CONFIG_SCHED_CLASS_EXT=n
  - CONFIG_CGROUPS=n with CONFIG_SCHED_CLASS_EXT=y
  - CONFIG_EXT_GROUP_SCHED=n with CONFIG_EXT_SUB_SCHED=y
- Object inspection of kernel/sched/build_policy.o: confirmed
  __scx_tid_to_task_enabled remains in __jump_table and scx_post_fork()
  and sched_ext_dead() emit a single jump-label branch with no acquire
  load.
- arm64 QEMU runtime stress test (4 CPUs, CONFIG_PROVE_LOCKING=y,
  CONFIG_LOCKDEP=y, CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_DETECT_HUNG_TASK=y,
  CONFIG_JUMP_LABEL=y): loaded and attached/detached a sched_ext BPF
  scheduler with SCX_OPS_TID_TO_TASK, init_task, cgroup_init, and
  cgroup_exit 20 times while concurrently running 87 CPU offline/online
  cycles, 311 forks, 313 clone3(CLONE_INTO_CGROUP) calls, and 314
  cgroup.procs migrations: 0 deadlocks, 0 lockdep warnings, 0 hung
  tasks, /proc/sys/kernel/tainted == 0.
- Scope limitation: CONFIG_EXT_SUB_SCHED sub-scheduler paths were
  compile-tested and lock-order audited, but not attached at runtime
  because arm64 BPF JIT does not yet support private stacks.

---
Pavee Zheng (2):
      sched_ext: Enable __scx_tid_to_task_enabled outside scx_fork_rwsem
      sched_ext: Order scx_cgroup_lock() before scx_fork_rwsem

 kernel/fork.c          | 14 +++++++----
 kernel/sched/core.c    | 27 ++++++++++++++--------
 kernel/sched/ext/ext.c | 63 ++++++++++++++++++++++++++++++--------------------
 kernel/sched/ext/sub.c | 10 ++++----
 kernel/sched/ext/sub.h |  2 +-
 5 files changed, 70 insertions(+), 46 deletions(-)
---
base-commit: 31f4eeaf9b7bc78f210475a551e7d61840514c03
change-id: 20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-d116726c132a

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


