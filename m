Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043962;
	b=dFDIEKHSZWO37LO7jTNHIsHSq0agvGYLQBtZPVc8hpb0cVEYVJsBN70CAtSySGTfFPyC
	 pI+2UwF+Yh8A1pAKy65XtkLEFNmrbZbvXtSI2J5vkI7BMPiwZ/mWFgwSM9WvJkSsvdVF/
	 f16MazM+VMVmHV3CbTBB83Upkr3IgDiwbizDSwd3Me8aomcgG57EkP/g3evvuI292kTtC
	 iVUoERq6bIl6787kQgpDBD2m+C8FPABBmhJ9Hfl/7jiI7IzyNGMY2GXtoY4IZIliQrHIq
	 oQkp6Y3XhuWokuFifxLPErow1DzpiRt1a0pOen/Dru2QP0fy9fdOCssp7k/Dl/pAVEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=g/Tz4N6HK/wYj0Rxgg5B4AW3uxojodXZzOnn6zHVMAs=;
	b=o2xeKLxM5uy9xwYUuFyxCx2s4cU0ypg/lnnrw/alQyDyxyQ+YWS1WCz15k4HO5iT0rYc
	 jwEuU6FakCmYONH41Ds4yXXlRNVNq4rbTM4z/vhnCwCx/qZKOTHZwTeZwM3GGy/VcMHxI
	 FRAVs23ToLC06NTpmOrIPk4EPCMV8MGBiuOtQ8+2qxIf5QCIStotOrzuRkvDL1ViwhECq
	 I27iHP0vj7wOsyEz7ngPkp/OewXX5e1xcLJLhUnStRMONohITJG+cZVEmrInRqkW4+k19
	 Nk07k2kSIqIlew3Di01X5YjLZS0OqmBRhjotiDMUSLtLgXUDzcZWe99hV437w4PgbUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZuOTDOkE;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9D2606A33B
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 13:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C9D2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZuOTDOkE
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c50e035a2d5so970468566b.3
        for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 05:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796043960; x=1796648760; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g/Tz4N6HK/wYj0Rxgg5B4AW3uxojodXZzOnn6zHVMAs=;
        b=ZuOTDOkEluXTzo21MnGNPcV/xsXPAZjqRM/urwpleqMjVx+g7UX1zQPi5pWKEqQ8Xy
         rgPSHmiVmAoitUownzM+6djjwHOuH04IKaKoX2F1CAlEl1lxZnQVUwPth9JSY7ikn7pa
         09xzoQWYP5AMwME9ETHwjn4BFPud59XA7TxkfjkVauZ5rsnL6Z83epP5T7eryZjCjEbZ
         eJy/dKiZ3xPz6OgH1WBNc013iTiQXJuFzbc+raj1NjcM3eTM3UnTFmnroD5MXKUUco8P
         TEmeNyWLu+ZdDm5SyHXPp9zyudnpdRpfZA1R5OpCgntt+CIEnu4LQt+2Sx2P5GJ3kfCQ
         /d7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043960; x=1796648760;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g/Tz4N6HK/wYj0Rxgg5B4AW3uxojodXZzOnn6zHVMAs=;
        b=yaz/aZH2vDe4pda0M8CNpdKKr//4ZMeemSL/p0GsapfsmErmmlosEgDAUVhgQoRojk
         RGvafCXWYjB+1cSFHQS/mr8LH9bOvp44J6v9VuUSfbUNyTr6zIFLUYp5iG2ZiGyxZFao
         s/olwkJsa3HieNOFQTjUpJrhs/T1FK0kY43CeR7weaTOavte0I21DRT9m2fur9LyxqpB
         cLjyS4acGZ987frkF5ze7A+K+nXT8Kb2oQ1cIbHCVySb6IHBzTIN+oHwxRlD5MdxPE6r
         Z+K5uB7XVbvDz9a08MUuDIClmLaQ2EaFA0/2xWd79eGZyzZT7N/mh+4kc3klXSwwiLQ+
         D/yw==
X-Forwarded-Encrypted: i=1; AL+hErEyRIGFRyuoWo1v1ZD6t5CZf9EJ4PcpZr4/CA5R6342x3rCsaEiGsZFd82ZhaQ3OblG9xxAwOkAC0k=@lists.linux.dev
X-Gm-Message-State: APuU4Z92SBisJSd1uaIgWOxaO4r0qI3QEGVVJvxmovZ5CLJsjM9QrMZe
	s8oGpSVxEM/aMMkTwMBCMRyi8CTZDwPr8IF+UceZY8Ha4lOmsAbHxULzidrn297gXbM3px+T32J
	NpMm4MVzXwvgeRw==
X-Received: from edn12.prod.google.com ([2002:a05:6402:a0cc:b0:6ba:bdbd:ff11])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1941:b0:6ba:7be9:ad85 with SMTP id 4fb4d7f45d1cf-6ba7be9aff6mr20568324a12.29.1796043959904;
 Mon, 30 Nov 2026 05:05:59 -0800 (PST)
Date: Mon, 30 Nov 2026 13:05:56 +0000
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130130447.2225810-1-jpiecuch@google.com>
Subject: [PATCHSET v3 sched_ext/for-7.4-fixes] sched: Fix SCX_ENQ_CPU_SELECTED
 for queued wakeups
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, Ingo Molnar <mingo@redhat.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

SCX_ENQ_CPU_SELECTED is meant to tell ops.enqueue() whether
ops.select_cpu() ran for a wakeup. However, wakeups delivered through
the ttwu wakelist never have the flag set, because sched_ttwu_pending()
drops WF_RQ_SELECTED. Schedulers that set SCX_OPS_ALLOW_QUEUED_WAKEUP
therefore cannot tell whether ops.select_cpu() was skipped, and
SCX_EV_SELECT_CPU_FALLBACK is undercounted.

Patch 1 carries WF_RQ_SELECTED across the wakelist the same way
WF_MIGRATED already is.

Patch 2 adds the enq_cpu_selected selftest. enq_cpu_selected fails
without patch 1 because every queued wakeup reaches ops.enqueue() with
SCX_ENQ_CPU_SELECTED clear despite ops.select_cpu() having run.

Patch 1 changes kernel/sched/core.c and include/linux/sched.h, but only
sched_ext consumes ENQUEUE_RQ_SELECTED. A similar change in
kernel/sched/core.c, commit 2f7928516314 ("sched/core: Pass
ENQUEUE_RQ_SELECTED on initial enqueue"), was taken through the
sched_ext tree, so this version is rebased onto sched_ext/for-7.4-fixes.

The patches were written with the help of an AI coding assistant. I have
reviewed the patches and verified the tests run by the tool.

Changes in v3:
- Rebase onto sched_ext/for-7.4-fixes (d43078a23723) (Tejun).
- Patch 1: Add Cc: stable@vger.kernel.org # v6.15+.
- Patch 2: Destroy the BPF skeleton on load failure in setup(), and
  close open pipe fds on error paths in spawn_pair() as well as unused
  pipe ends in the forked workers (Sashiko).

Resend of v2:
- Rebase onto tip/sched/urgent (f4eb2ace3efd); no code or commit-message
  changes.

Changes in v2:
- Patch 1: Reword the description to distinguish the wakelist path
  before ->select_task_rq() from the one after it, and fix the
  ttwu_do_activate() name (Andrea). Add Acked-by from Tejun and
  Reviewed-by from Andrea.
- Patch 2: Give each ping-pong task its own two CPUs and dispatch to
  SCX_DSQ_LOCAL. The waker and the wakee then always run on different
  CPUs, so the test no longer depends on tasks spreading out on their
  own (Sashiko). Skip on systems with fewer than four CPUs.

v2 resend: https://lore.kernel.org/all/20261123171637.3859594-1-jpiecuch@google.com/
v2: https://lore.kernel.org/all/20261026114429.209588-1-jpiecuch@google.com/
v1: https://lore.kernel.org/all/20261023144811.2230393-1-jpiecuch@google.com/

Kuba Piecuch (2):
  sched/core: Preserve WF_RQ_SELECTED across queued wakeups
  selftests/sched_ext: Test SCX_ENQ_CPU_SELECTED with queued wakeups

 include/linux/sched.h                         |   6 +-
 kernel/sched/core.c                           |  10 +-
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../sched_ext/enq_cpu_selected.bpf.c          | 111 +++++++++
 .../selftests/sched_ext/enq_cpu_selected.c    | 215 ++++++++++++++++++
 5 files changed, 340 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/enq_cpu_selected.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/enq_cpu_selected.c


base-commit: d43078a237230fd8fb6bf082ff285c93d0ccd763
-- 
2.56.1.839.g22a8290db9-goog

