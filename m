Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765291;
	b=PMCmVh5glL47PjfZvbaEqRdTFWdBQ4fTz48qk/+GuT585EMbffnVMSAz9Zybkd/xpIrx
	 qfMS401kFyqBSVqQZw9yLH2Z5m+KXK7cXRpK2GsNpEKtc1//8mPefT9IEuxcmsXvsqAMI
	 RbET7F/r0vEB549Mh1l81ZXvdDmmMvhwptIwSWG96q+o+I2aD84sZhYWCrpVYvnzYZsmy
	 +GhMxyidEmbTKhbpxsG1OHuvDkJ4s4wsJhI+sV9dlfesfw5UVCnaFMx606kSQLWYlFzNC
	 kjKG5ylkM8WY3/3/6NrQy0oChqSPUbRJzCUFkSUfVqxtq6g4Fw2CY4qlEA0BKaxds/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765291;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=7rslHSPU8HRSR1W3Ac+vKRcqvpCELSztC5v5YqtaSEg=;
	b=N7dXSeQSASeGAmvb89NPru1xdBBJZm5TAPXtHZB6+NF7tZN5AnQy8r9aBqoVfq2eRMg/
	 btymflFxoWhlllAGVHfW9XbYpOeEY1qvqZ11SdkK+IfFED9oaP4mt8fl8QwUuhYdkSrBb
	 Nj9TxxvYG963mg3EhHvbr4WS7cenCWDRKQCCvVSTUuvfx1aozJmeVLI7zHfo0Oasag8Ow
	 hsEBOku/SSv4ZBCYRSldoibCu9PtJ7ZPG5yUwsC6zxjG1gBvAHvinHKYDqT0hKrLHygD+
	 WVFdD+eBM7K0M67gDkUnKgzFusR3UoDq0u9oKUbhTasMOUXu83PDOtvZbtbs2rxxAoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NksND1cb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80C8606A32D
	for <sched-ext@lists.linux.dev>; Tue,  8 Dec 2026 21:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NksND1cb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20FBA1F0092B;
	Tue,  8 Dec 2026 21:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765291;
	bh=7rslHSPU8HRSR1W3Ac+vKRcqvpCELSztC5v5YqtaSEg=;
	h=Date:From:To:Cc:Subject;
	b=NksND1cb8Iyf5oueJuS+hubB9HadeHIUGRFoCQpUcpepviDVXyeJ0M9clOZSxFa7E
	 QCBnrcaX3dHUzeHUDXr1OY/kCZyrtdWpJeKZh26Myf3VSa0QvGuQ8+VnmiFk4a5mCf
	 VCn6zfDRjdmYlZX4V719ort8WcZ3CJUjFz9+58dIorD4mDa4ASNq28o8JdvGv4wqdM
	 J43NcKGNxa5FSA7QYDpFWOz1PE2hzlZXJedRqAar29ZiSE0UrKA0RKDMJE/G/RCHbd
	 a7avIfLXDuduTeXvx8WqBfxyc4FpQN2yQNG+j/R0J9kBviYJELws2/Rp0JCGAshYxq
	 L8bGAUVO7npbw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 7E036780043;
	Tue,  8 Dec 2026 16:28:10 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:10 -0500
X-ME-Sender: <xms:anYYaz4Tc_dGgJFrDfCeWqb-dzCi9MBc4-x-akBddf7ex_UqJY222Q>
    <xme:anYYazu5_xv3Km53NsB_BE1Qq8UAWdBqFkgm0d-_26_8XPLcPjRkOOWPTCTUToxX1
    JJy8OeXT-qWgATbYQyIX8KdHRMTyU6Sfr3zi_p246WXJgCZySv9aOc>
X-ME-Proxy-Cause: dmFkZTGzurEzPZ4zrXfwtSWlCVXoQSJ+TVty/3+natl1dUkxhYIbIT/EurMTgzePAynTKA
    /LB+DXn/i53t7WBHzrx5JSbNaSRV7GFOyat9NftqGkjfsw8rvzIKal3+VN8qkX2x3pvilB
    KV/28hAeAfxYRoVxnfnEiACPQBqjy7KhiA0DoNaA1xL5ODOJi8MUbMQhPQdRmXQBl60LYi
    vWtQddfwOSv3JcvQU9KUXcOu6xz3OESyTBQvznSRmLjoZdNyI9240e+U5pH4Pln5kzl1BB
    xOxAwDfUytBizF5EtD18I+QJdtX4CGblH/wybN6OFW1KgxRRdeYKgtIBr7siebVImAaYJM
    f2KfKdx6JYGActcIVjDVwUKsd2wNiI7QBuLQ8JAppQBFWdxZIFFEE13nl0OkOCyc0kMJjd
    OrWuC4QDDi6Bd6VjCZkpfFkjvOkEjslletpOvH1fevTDEbXDzIQhRVNpyXu37g+zIny0m7
    HCCeyiswOVdMwUI0mjrHE/JSJR6JMehzCSwLV+bbhFFATTm4zeaM5/1WnOnhXpZXoYP8si
    iiMyoMN8Yg+Fqvw6F/M1AkNOMUVuwMsB2rlQewIf85P6tm2hA5aZ662lgjEZ+kdDxbIcMI
    xEPjalBLgMPbSLNcbiW37Fc/wZgmVgThmujA3jvaoreXb99/XyEmFNC0jBxA
X-ME-Proxy: <xmx:anYYa6FWK0zQ0LwVn69SrYXke2i524X2SBUX4KYBVQo9iZ2eHL1LQg>
    <xmx:anYYa8GRJxoWtzvH8pCxB2kGoK5uzbsf3S6qtEM8avpMxm0cqxO7mQ>
    <xmx:anYYa9CkfZnFdTD1oAVNKXWTepVjj4VaY5GhQ7POqgnPImQq7XZswg>
    <xmx:anYYa7-i8NGYK4R9VvZd7zVc-RQutbZOy7Vndfdb_49lqLLP7-VapA>
    <xmx:anYYa_cnkxoZsAzX9fjKx6jNUvba-J57xqUd7KmW1y8sgr1B8vcDtgVU>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 1614BF60088; Tue,  8 Dec 2026 16:28:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A62GmMU3vmcs
Date: Tue, 08 Dec 2026 16:27:49 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 "Rik van Riel" <riel@surriel.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
Message-Id: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 0/7] bpf, fork: fix use-after-frees on task pointers
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi everyone,

This is v4 of the AI generated fixes for stale pointers in task_struct.

Once a task has been released, its pointers to other tasks can be stale, and so
can some of them while it's still being forked.  Patches 1-5 fix the kernel code
that trips over that, and patch 6 gives BPF programs a safe way to get a task's
parent.

The short version is that I'm giving up on fully fixing this, I'll let the bpf crowd
work on the other changes Alexei mentioned were already in flight.

- Patch 1: BPF thread walks.
- Patch 2: idle tasks, which never get a new parent.
- Patches 3-5: taskstats, amdkfd and kdb.  Patch 4 isn't tested on hardware.
- Patch 6: bpf_task_real_parent().  For idle tasks, it needs patch 2.
- Patch 7: a selftest for patch 6.

Changes since v3:

- Patch 1: refuse tasks that have been reaped or are still being forked, and leave
  fork.c alone.
- Patch 5: use rcu_dereference() (Doug).
- Patch 6: add bpf_task_real_parent() in place of bpf_task_from_pid_rcu(), and
  drop untrusted_task_ptrs (Alexei).  pid_alive() is also true while a task is
  being forked, so the kfunc checks rcu_users as well.
- real_parent and group_leader stay in BTF_TYPE_SAFE_RCU for now, so programs that
  read them can still get a freed task.  Taking them out would swap that for another
  use-after-free until legacy pointers are gone, because helpers accept those even
  after the RCU section has ended.  And with clang, real_parent would stay trusted
  because of its __rcu tag.
- Patch 7: test the new kfunc.
- Patches 2-4: no code changes.

v3: https://lore.kernel.org/all/20261207195925.14861-1-mason@kernel.org/
v2: https://lore.kernel.org/all/20261204233428.14861-1-mason@kernel.org/
v1: https://lore.kernel.org/all/20261203200612.26376-1-mason@kernel.org/

This is on top of bpf-next.

Chris Mason (7):
  bpf: don't let the task iterator reach freed tasks
  fork: make init_task the parent of idle tasks
  tsacct: don't read the leader of a reaped thread
  drm/amdkfd: fix exit races in kfd_create_process()
  kdb: don't read the parent of a reaped task
  bpf: add bpf_task_real_parent()
  selftests/bpf: test bpf_task_real_parent()

 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      |  2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h         |  3 +-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c      | 33 ++++++++++++-------
 kernel/bpf/helpers.c                          | 18 ++++++++++
 kernel/bpf/task_iter.c                        |  3 ++
 kernel/debug/kdb/kdb_main.c                   |  3 +-
 kernel/fork.c                                 |  6 +++-
 kernel/tsacct.c                               |  6 ++--
 .../selftests/bpf/prog_tests/task_kfunc.c     |  1 +
 .../selftests/bpf/progs/task_kfunc_common.h   |  1 +
 .../selftests/bpf/progs/task_kfunc_success.c  | 23 +++++++++++++
 11 files changed, 81 insertions(+), 18 deletions(-)


base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
