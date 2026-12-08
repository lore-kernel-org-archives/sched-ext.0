Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731994;
	b=p9w8Cu4zUV3M3ackPKK5NwhiXlkX0czqoDMWoVbvk8NrhLDbdYX8yRsDMywYvQs3h7a6
	 knUv8HPpERLhwSJ16a2cBsgUhbx92DD8UIMq0H0dyfCHtevePnfPlVBqhSWswy+8reWUf
	 2Ml8Cvbypi911EOJ+aT2IioqHXIdkQjoGxDnvXXQXtuGcyF7/6dNhZFb/2OMdYkWdPI5w
	 ZyjATrGkz+uUcQfYJWy6JgV6dkXYIKIT17F6umZSMr8MD9dZhBbGVVnuDazglTCOgt2fL
	 MsFesz8BYPsTSTGlsmCIZmOfrEslSsYJP8AEb93phY55JFHaaufAzMGpbOu/LwiBZbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=omwxxLdebMxI/R2PlkQadVXDe4hBTGVSOA17F+K5Mjs=;
	b=kQWiKF7Jjimpg6vTUtqN1lSBavm1wue2EzHgoQJVCOnKpVpr42O98JaggaKFuqdnFgOl
	 6+tajh99MFm1FqO7s7ELKABaQ8fK8eKXyH0tjn+ZKwW1o/ctow6cTkZ/kmfEzSgmasnXX
	 G08p2gYZrMI5YXZO4w2qqvkEJDrKIrZEXT/LAkM88u2LEWu5S2Tm2DaYvlwig1rl14rQj
	 STc6+IrBw/w5NcFq2tHI2IVtD+J0lG7gzkn0Zx+zPHHhfbWTqpeLnkX1g5OScRglY1jt+
	 rsjxNX38jKlWbC3+V6MmUl7QwozSbP0bnSR0Wyu2a6oEL+RHbq+Jkm/ttCPbBLgGMDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="mspTaS/c";
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6258C606A32D
	for <sched-ext@lists.linux.dev>; Tue,  8 Dec 2026 12:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6258C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mspTaS/c
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c556c467cd2so194372166b.3
        for <sched-ext@lists.linux.dev>; Tue, 08 Dec 2026 04:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796731991; x=1797336791; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=omwxxLdebMxI/R2PlkQadVXDe4hBTGVSOA17F+K5Mjs=;
        b=mspTaS/cwat5M9Xix4ew4I01ovSlJ3NEzwOyv3gBIOx/QuxogJhB9GgDBHz02CxvT9
         lhJwEazc53LFLCjtpkOFNKFGfVVrppC6v0ObMcL18uEbTfO69jraObCoWkPlmu3dLU2X
         Jy6X0lwTYibeNqGSTPZ0eDwHbhefRcZ8W6NXpQSiqgsA3pMh7pjb6rFmxJa2+fh9s85n
         XzjSV1aaIQG/dYXser73fcv3XYqawnFViij/GyKO//2P3slOLMVQ5PU3VRWelunNdfw0
         HY1qsB2u/Ht/UEkVdytLwvyDwPtSvEX0LvK1Ql45HoeUsHx0p27hO6zK37iLUWkrAv5h
         rEjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731991; x=1797336791;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=omwxxLdebMxI/R2PlkQadVXDe4hBTGVSOA17F+K5Mjs=;
        b=DTHhNEieqbyzmySNgUMH4HAJzIVMizG65VrHwYj0BnLp+ev6R+d18EX1BnBFG6IUxa
         B85wq+7dgzBcl/wd/BWnfQBaX/Ca6ukJsJIS45gVlIXAyux83c2PSsKQ9WX7p+Buiy6p
         Vqr9Wzzst9eFsVAkwrYpfv4MEIeF4J2XQQjCyQXXygyucmbwiKBlRJvw55JI7EXgx2wM
         COvcVIBNksTom2lQmFB/Hecg8TqGMLpytCxAZ22LogIUQXHo088pm0XQvLstoC3pGe0M
         doY92bzhz92BKIOwubk2Mh4lihEA9JnA1wDmhqeWCqltCn8W8fwjL/K4CBP59AkfYDw9
         GqLw==
X-Forwarded-Encrypted: i=1; AL+hErEqQQtCVfpqO47DQ1eT9t23ZPN8AU6YF1P3nXOms/rafdH2EDW+/+1Ai+jVedL/q8iN0eEWeXSiLOA=@lists.linux.dev
X-Gm-Message-State: APuU4Z8gjO6hN7NZQDdOQK1H5dNkzQ59B1P5gCN+yfmvJ4SBw2Pt/yY9
	MIRFvUvXhsBRMjyN3rez5xax3fLvDLJ/NHDbxRKivQi9Ut9BT6UWI9RGo8alSqQOoOi2PJTQ7yQ
	GhF6cvp8h0mwF8g==
X-Received: from ejb3.prod.google.com ([2002:a17:906:2083:b0:c50:614c:5225])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:3e1a:b0:c43:ae92:9ad with SMTP id a640c23a62f3a-c52621ca5ccmr802294766b.17.1796731990552;
 Tue, 08 Dec 2026 04:13:10 -0800 (PST)
Date: Tue,  8 Dec 2026 12:13:06 +0000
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
Message-ID: <20261208120928.224840-1-jpiecuch@google.com>
Subject: [PATCH 6.18.y v2 0/3] sched_ext: Fix this_rq() assumptions in
 dispatch kfuncs
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Kuba Piecuch <jpiecuch@google.com>, Tejun Heo <tj@kernel.org>, Andrea Righi <arighi@nvidia.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Under core scheduling, balance_scx() runs balance_one(srq, sprev) for each
SMT sibling rq after balance_one(this_rq(), prev) clears SCX_RQ_IN_BALANCE
on this_rq(), so ops.dispatch() can execute on a CPU different from the
dispatched rq's. On 6.18.y this causes three bugs:

- scx_dsq_move() tests this_rq()->scx.flags & SCX_RQ_IN_BALANCE, sees
  false on a sibling dispatch, takes the unlocked branch, and acquires
  raw_spin_rq_lock(src_rq) while already holding the core rq lock
  (self-deadlock on the same core, or nested double-rq-lock otherwise),
  while also passing this_rq to find_dsq_for_dispatch().
- finish_dispatch() passes this_rq() instead of rq to
  find_dsq_for_dispatch(), routing SCX_DSQ_LOCAL dispatches to the calling
  CPU instead of the dispatched sibling.
- scx_bpf_dsq_nr_queued(SCX_DSQ_LOCAL) reads this_rq()->scx.local_dsq.nr
  instead of the locked rq's count.

Upstream fixed this in commit 3dd52416e44a ("sched_ext: Fix this_rq()
assumptions in dispatch kfuncs"), which landed in v7.3 and was backported
to 7.2.y (6d1890d3c613), but missed 6.18.y because its tags were
Fixes: 4c95380701f5 ("sched/ext: Fold balance_scx() into pick_task_scx()")
and Cc: stable@vger.kernel.org # v6.19+. The underlying sibling balancing
has existed since commit 7b0888b7cc19 ("sched_ext: Implement core-sched
support") in v6.12.

On 6.18.y, switching scx_dsq_move() to scx_locked_rq() also requires two
prerequisite commits because ops.core_sched_before() can nest inside
ops.dispatch() when migrating a core-scheduled task to a remote local DSQ:

  balance_one(rq)
    SCX_CALL_OP(..., dispatch, rq, ...)
      ops.dispatch()
        scx_dsq_move()
          move_task_between_dsqs()
            move_remote_task_to_local_dsq()
              activate_task(dst_rq, p, 0)
                sched_core_enqueue()
                  scx_prio_less()
                    SCX_CALL_OP_2TASKS_RET(..., core_sched_before, ...)

Without patch 1, SCX_CALL_OP_RET() clears scx_locked_rq_state to NULL on
exit from ops.core_sched_before(), so a subsequent scx_dsq_move() in the
same ops.dispatch() takes the unlocked branch and deadlocks on &rq->__lock.
Without patch 2, restoring the saved outer rq on exit after a remote
SCX_DSQ_LOCAL_ON migration trips lockdep_assert_rq_held() because
scx_locked_rq_state did not follow the rq lock switch.

Patch 1 backports commit 7fb39e4eb4c3 ("sched_ext: Save and restore
scx_locked_rq across SCX_CALL_OP") to save and restore scx_locked_rq_state
across nested SCX_CALL_OP*() invocations.

Patch 2 backports commit 18d62044cda7 ("sched_ext: Preserve rq tracking
across local DSQ dispatch") to introduce switch_rq_lock() and keep
scx_locked_rq_state in sync across rq lock handoffs in
move_remote_task_to_local_dsq(), dispatch_to_local_dsq(), and
scx_dsq_move().

Patch 3 backports commit 3dd52416e44a ("sched_ext: Fix this_rq()
assumptions in dispatch kfuncs") on top of switch_rq_lock().

Tested on v6.18.67 (CONFIG_SCHED_CORE=y, CONFIG_PROVE_LOCKING=y,
CONFIG_PROVE_RCU=y, CONFIG_DEBUG_ATOMIC_SLEEP=y, SMT-2 4-CPU VM):
- Custom SMT-2 PR_SCHED_CORE BPF reproducer:
  - scx_bpf_dsq_insert(SCX_DSQ_LOCAL) in sibling ops.dispatch(): fails 5/5
    on bare base (wrong CPU), passes 5/5 with v2 (0 wrong CPU).
  - scx_bpf_dsq_nr_queued(SCX_DSQ_LOCAL) in sibling ops.dispatch(): fails
    5/5 on bare base (mismatches), passes 5/5 with v2 (0 mismatches).
  - scx_bpf_dsq_move(..., SCX_DSQ_LOCAL) in sibling ops.dispatch(): fails
    3/3 on bare base (recursive locking deadlock), passes 5/5 with v2 (0
    wrong CPU, 0 lockdep splats).
  - ops.core_sched_before() + 2x scx_bpf_dsq_move(..., SCX_DSQ_LOCAL):
    fails 3/3 on v1 (recursive locking deadlock on &rq->__lock, verified
    on v6.18.66), passes 5/5 with v2 (0 lockdep splats).
  - ops.core_sched_before() + scx_bpf_dsq_move(..., SCX_DSQ_LOCAL_ON |
    remote_core): fails 3/3 with patches 1+3 only (lockdep_assert_rq_held
    warning in scx_prio_less(), verified on v6.18.66), passes 10/10 with
    v2 (0 warnings).
- tools/testing/selftests/sched_ext/runner: 23/23 pass (after locally
  working around the unrelated select_cpu_vtime.bpf.c build break on
  v6.18.67), with no kernel warnings or lockdep splats.

The patches were written with the help of an AI coding assistant. I have
reviewed the patches and verified the tests run by the tool.

Changes in v2:
- Backport prerequisite commits 7fb39e4eb4c3 and 18d62044cda7 as patches 1
  and 2, and use switch_rq_lock() in patch 3 (Sashiko AI review).

v1: https://lore.kernel.org/all/20261201173537.1103264-1-jpiecuch@google.com/
Sashiko report: https://lore.kernel.org/all/sashiko-outbox-243916@kernel.org/

Andrea Righi (1):
  sched_ext: Preserve rq tracking across local DSQ dispatch

Tejun Heo (2):
  sched_ext: Save and restore scx_locked_rq across SCX_CALL_OP
  sched_ext: Fix this_rq() assumptions in dispatch kfuncs

 kernel/sched/ext.c | 117 +++++++++++++++++++++++++++------------------
 1 file changed, 70 insertions(+), 47 deletions(-)


base-commit: 18432203ad73e7a43af5a25973d8c8f0746a8121
-- 
2.56.1.987.g2ec0ab4260-goog

