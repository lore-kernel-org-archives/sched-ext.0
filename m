Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016171;
	b=KOOu+AMMuCEx47TZy9Ywc6kS7DmmCM39biHoPlH0vDI7Z0F/adsRIpfuIG0vkTiN6+fS
	 7/W3WehsiV2kmABAAkP0gSQXL085K6AA0YnicuX85sihpZ5rqXaK3QsPQX4TA4ZPu1S9D
	 LX6E2BIQZfm6K2T4+e/k1GO0xirs4AbQVoHg3r6itZRNZkTDxioCK6wNSvbZyvlkP2yHK
	 IN9CuaZ1IUGhxkv5qcznK1Rryo2KGepdq6lIZyEUwpxv39fPTzhcugh/gv/kbLuxjF36H
	 iH720ZFdk6d3bC4HzEXiJLVRtrPXIJBcfVUV8k9NwqOwUHawmJF0qDj1L59PAnl9mKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tIHkEeirtFPxVvj4jgw834vgHXNrd9qfBCqqhbXkpMc=;
	b=FXUpX1x7T5jB51SUgF4BvUxk5ewIo7mmcR8tgL/5/wecw63As6igLg5MMc8/246qS099
	 q9g2oPLfSdXl/DxlLgy3DUcfpY/NgtCQUVQ2VXD4KtO9q6dQdcU/d4fXoUg9JAjC3sSvd
	 2HzBLNcnvB0oyNqXDU9NvOkeZD0KPc+JUks9ejaworMRqLWTdEjzEUdoQwB6rGykepd1D
	 ciAS4AW0T4OqdKKk2rcTg0gy/pVG+tcTpyTN794foncZIx3EELBWw5UW9Eto79iFdaskm
	 YuO0gFxge3lTCW7jF3o1BtUoAKSbiu6XNiYLvzAKmHSVUQ+kP9kdQ6ynoTo1JAwlWdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U2HwjkwH;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E27606A31D
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 19:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U2HwjkwH
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so12122765e9.3
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 11:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016168; x=1797620968; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tIHkEeirtFPxVvj4jgw834vgHXNrd9qfBCqqhbXkpMc=;
        b=U2HwjkwHOuLFFQ85m7Szi+4SKOs5pWblMX+eukQg2JXiSLC6yRU4n26HW3HzYzgzu1
         TocmZCqSAXHpvsDMNbQejGlTmooV3EQ+7SxVw7SkEHWDi8bSkmie947H5L/VwIuEhS7z
         TuS/yKim9WhA5JITIw47nNZrb0jrH4AHq1FX1ZACEL7BSVcI/1+PnNjMZklqjdKwL0yW
         aNZCo4gZwsttoL64HikCJ8twi69bszfyw0B076JWeqkfBvgyDVY1WkjI6Kthk2Acz3jd
         fb4teq5Uu1y1q5fp1hieeq3UoKjxtYcknf1vPVHB2EtbEVQoKmCG4xRPUATQeoXjKZ4s
         Pygg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016168; x=1797620968;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tIHkEeirtFPxVvj4jgw834vgHXNrd9qfBCqqhbXkpMc=;
        b=Vcs3ISBBAnjOzya4kd9crYzioyCK/wPm4KqwiiSQL19qSVEJAUBjWgL37a3N326Ufo
         UDi4N0yokbSHmnIp6BH2idSjWK7a/zSOx8r763ddZlTjYPYa71gKKyHYRC2/OVwvSj9a
         WkegTHO7gyvYTDjY+a3lUrbNmIPrKqqvLosJADBYmRlu8VGW68Z31RGxRuRe9K/cMUkC
         vOMcIUQXjLc1dq79NlkPbGWBtq3yQ9908ldYqRRQTsVVM7MNnraOG+5QMYtORBA5GneF
         7bbixGztnAvWsHOpWje8fPN8jjl0x8DsmKEDusNo9PSunoZJW8OaMP+pj8hcgmBBFx7p
         hnQQ==
X-Forwarded-Encrypted: i=1; AL+hErEGxOGQM3/0yIphtV/y0HEDPd3CXThatjuRr1kXhyWz+sPraqqu4crjqR57pjtZBTgZJ9k0iAbDlTc=@lists.linux.dev
X-Gm-Message-State: APuU4Z/oSTguKopQuNUtYp3BS0h63pllNnRzq6WR19gsu3aOEM/mm1Vt
	t1WPpG3V+ctBPNn29ZsQg8hXJOceI1wlaVH67O+gqNBNTqyuzozr4hgkbBFdA0k/xiv2grgmnMq
	tJSu/uZEs5LHhFQ==
X-Received: from wrpy12.prod.google.com ([2002:adf:f6cc:0:b0:48e:8481:c6ad])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:870e:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bc277eef4amr80956715e9.0.1797016167853;
 Fri, 11 Dec 2026 11:09:27 -0800 (PST)
Date: Fri, 11 Dec 2026 19:09:23 +0000
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211190756.2674089-1-jpiecuch@google.com>
Subject: [PATCHSET sched_ext/for-7.4-fixes] sched_ext: Don't lose kicks
 arriving during dispatch_one()
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dispatch_one() can drop rq->lock, for example to pull a task from a remote
runqueue or process an ecaps sync. Two issues cause kicks arriving during
that lock drop to be lost:

1) In __schedule(), rq->donor still points to the outgoing @prev task
throughout pick_next_task() and dispatch_one(). If dispatch_one() drops
rq->lock while switching out a higher-class task or during
ext_server_pick_task(), kick_one_cpu() sees
sched_class_above(rq->donor->sched_class, &ext_sched_class) and drops
non-idle kicks. By contrast, idle kicks are allowed regardless of donor
class if SCX_RQ_IN_DISPATCH is set.

2) On the non-core-sched dispatch_pick() path, nothing retries dispatch
when a kick lands during a lock drop. Once pick_next_task() returns,
__schedule() clears need-resched on @prev:

  CPU A (target)                       CPU B (kicker)
  -----------------------------        -----------------------------
  do_pick_task_scx()
    dispatch_one()
      SCX_RQ_IN_DISPATCH = 1
      ops.dispatch() drops rq_A->lock
                                       enqueue(victim) -> user DSQ
                                       kick_one_cpu[_if_idle](A)
                                         resched_curr(rq_A)
      reacquires rq_A->lock
      returns SCX_DSP_NONE / PREV
  do_pick_task_scx() refills @prev
    slice (if keep-last) or returns NULL
  __schedule()
    clear_tsk_need_resched(prev)       <-- kick lost

Depending on the kick type and the dispatch outcome, losing the kick can
cause one of three failures:

- SCX_KICK_IDLE or a plain kick: if the CPU goes idle, it strands tasks
  queued on non-local DSQs.
- SCX_KICK_PREEMPT[_LAZY]: if dispatch keeps @prev, keep-last refills
  @prev's zeroed slice or scx_rescue_keep() restores a rescuee's remaining
  slice. Either path undoes the preemption.
- SCX_KICK_WAIT: if dispatch keeps @prev, put_prev_task_scx() does not run
  and the waiter stalls.

Patch 1 allows kick_one_cpu() to kick a runqueue with SCX_RQ_IN_DISPATCH
set even when rq->donor belongs to a higher class. Slice zeroing and
kick_sync waiting remain gated on cur_class == &ext_sched_class.

Patch 2 factors __dispatch_one() out of dispatch_one() so that
dispatch_one() owns the SCX_RQ_* dispatch flags and post-dispatch epilogue
in one place, with no functional change. This makes adding the new dispatch
flags in patch 3 cleaner.

Patch 3 adds SCX_RQ_DISPATCH_KICKED and SCX_RQ_DISPATCH_PREEMPTED to
record kicks arriving while SCX_RQ_IN_DISPATCH is set and restarts the
pick via SCX_DSP_RETRY instead of keeping @prev or going idle. When a
preempt kick arrives during the lock drop, it also clears any stale slice
refill on @prev so the restarted pick honors the preemption.

Patch 4 adds the dispatch_kick selftest covering SCX_KICK_IDLE,
SCX_KICK_PREEMPT (both keep-last and ops.dispatch() slice refill), and
SCX_KICK_WAIT arriving while the target CPU has dropped rq->lock inside
dispatch_one(). Without patch 3, the selftest fails with:

  ERR: dispatch_kick.c:445
  SCX_KICK_IDLE trial 0: victim stranded (enq=1)

The patches were written with the help of an AI coding assistant. I have
reviewed the patches and verified the tests run by the tool.

Kuba Piecuch (4):
  sched_ext: Allow kick_one_cpu() during dispatch_one() regardless of
    donor class
  sched_ext: Factor out __dispatch_one() from dispatch_one()
  sched_ext: Don't lose kicks arriving during dispatch_one()
  selftests/sched_ext: Add dispatch_kick test for kicks during
    dispatch_one()

 kernel/sched/ext/ext.c                        | 105 ++-
 kernel/sched/sched.h                          |   2 +
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/dispatch_kick.bpf.c   | 295 +++++++++
 .../selftests/sched_ext/dispatch_kick.c       | 601 ++++++++++++++++++
 5 files changed, 969 insertions(+), 35 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/dispatch_kick.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/dispatch_kick.c


base-commit: 0919f8bea37e7e354b342c2dff52dd8f5b958d6a
-- 
2.56.1.987.g2ec0ab4260-goog

