Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846526;
	b=i66VwFDjJNRTfaPc6aQZf9Aze3YHoFCq2ggEmuW1Ycbpc8oApe9ts9Ulat+ptVodHaEM
	 ksfgSbSsyZF7+EnS2XOzcCfPMmBTvXtkiWfM+POg4gn3FYDPgZtnG2n8tipyTkbWTB+Tf
	 gyPAuVJa2XPSNzCo5cv1fBC93N1rjvHRI1TI8v3yjfvcwv+wqlAA9I8Ohnsqrd85AhKfN
	 UHLCfRzj6IMV1aQV45HbEbwRz/u6cJg4M7Mg/CWVTdIE6/cJP/VWFTwfBM0z59BPVTwi0
	 CLl+15HQoduleeF4HhErbC/rTDE1RqcYOhyEFmXGr6+d8e32djvpf4FIFk5e5hiZgAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846526;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W040OtWPDbEgzZCJvD1i+kfWjohGx4oBObs0/x7O8Cg=;
	b=iHi0/YctHgFROSRl0xaWYHJ7P8sr0DvDB2H/xwvF2kR5dmn63ZWeZ+G3qSYcDH9eXD1O
	 O8WKfqlQpnxR6du3X0aVN4IaM7+8Bjrwbb85H8FLJ8r2SoqPU7zZoeg7ZKnubW+N4XX9/
	 3fkjISxcASTk+GQyWZJfebx03dXEWT7VH116f8N7nVwIg0XfAdHxeELJHum1MuG1cqx6v
	 acfEdLG6j4ba8hJXu/Ye9KenfFk9NOTPIQT3IwoQtXq4dtmu6u8hSqeB92UpCbLwzFUZj
	 FspvuTuF3toE/JGJLaurpZwNovvaICpNol5UjAV55y+Gv62eBTSm49l7Ql+j5UAdMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTzHM6tk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78B2606A31A;
	Wed,  9 Dec 2026 20:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTzHM6tk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999131F0092B;
	Wed,  9 Dec 2026 20:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846525;
	bh=W040OtWPDbEgzZCJvD1i+kfWjohGx4oBObs0/x7O8Cg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YTzHM6tkr/QQdZakH4YAgHfZlEEzfnvZx8xis+/MvL/3hZPR5AvxxZoZ7Ft/MMB6z
	 xRVaJ0ybcHCTlzKyNEY0i3W32JTYE/i5pyY/9N1Shp0BjM3JBkA5J6oSnUobN1bdyE
	 AM677ZlURoUpj8fp753r5tQFnd6HCyTiGUUj879TBb52n80UMA8/9ybTRUf+an2cqr
	 lC387tiQACvsb2ABGlCLgcbSFLA/j9vYFIyMk05dSRdRIoMyiEp2j9PLqXsEMFwKjG
	 Tuvp2fPNwTYz3Yh/JqldwXJy5iOiL5mXRvW2Z1KrsRXDs7Dgc7+53PV7m5nXeFxYtV
	 hpWJTF4CGy77g==
Date: Wed, 09 Dec 2026 10:02:04 -1000
Message-ID: <5e97c1884d63d5a7336cb1c2c3ef4a46@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Changwoo Min <changwoo@igalia.com>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev, Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/7] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
In-Reply-To: <20261209154450.1281432-1-changwoo@igalia.com>
References: <20261209154450.1281432-1-changwoo@igalia.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hello, Changwoo.

The following is a Claude-generated review. It's fully AI-generated and I
haven't vetted the points.

- 4/7: The staging branch of scx_bpf_task_set_priv() tests
  current->scx.kf_init_task == p && in_task() but not which scheduler is
  calling. ops.init_task() can be preempted, and the ops of the scheduler
  @p is still on then run in the same task context. With a task which
  moves itself into a sub-scheduler's cgroup:

  1. scx_cgroup_task_migrating() calls the sub-scheduler's
     ops.init_task() with current == @p, which stages a value.
  2. @p is preempted inside ops.init_task(), and the root's
     ops.stopping() calls scx_bpf_task_set_priv() on @p.
  3. The value goes to p->scx.bpf_priv_oob, and the kfunc returns true
     without changing p->scx.bpf_priv.
  4. scx_rehome_task() installs the root's value, and the
     sub-scheduler's ops.enable() sees it instead of the one its
     ops.init_task() staged.

  This was reproduced with a root scheduler which sets the value from
  ops.stopping(), a sub-scheduler whose ops.init_task() spins for 300ms
  and another SCHED_EXT task on the same CPU. It stops triggering with
  !scx_locked_rq() added to the test. Remembering which scheduler's
  ops.init_task() is running and comparing against it could be another
  way.

  When another task does the move, the root's ops.running() for @p may
  be able to do the same with current being the mover. This one is from
  reading the code.

- 6/7: task_bpf_priv fails if the runner itself is on SCHED_EXT, as
  ops.enable() then replaces the staged value before step 0 reads it:

    $ python3 -c 'import os; os.sched_setscheduler(0, 7, os.sched_param(0)); os.execv("./runner", ["./runner", "-t", "task_bpf_priv"])'
    ERR: task_bpf_priv.c:49
    Expected skel->bss->probe_priv == INIT_MAGIC (6664667330766546848 == 6664511711216474647)
    not ok 1 task_bpf_priv #

- 7/7: scx_test_wait_pid_sleeping() reads /proc/<pid>/stat with a pid of
  the test's own namespace, so sub_handoff fails in a PID namespace
  whose /proc is the parent's:

    $ unshare -p -f sh -c 'i=0; while [ $i -lt 5000 ]; do /bin/true; i=$((i+1)); done; exec ./runner -t sub_handoff'
    ERR: sub_handoff.c:262
    Target didn't go to sleep
    not ok 1 sub_handoff #

- 1/7: dup_task_struct() copies the parent's p->scx.sched, and
  p->scx.bpf_priv from 4/7 on, and the copies stay until sched_fork()
  reaches init_scx_entity(). A tracing program which sees the child in
  between, e.g. in copy_creds(), gets the parent's id from
  scx_task_sched_id(). This one is from reading the code and hasn't been
  reproduced.

Thanks.

--
tejun
