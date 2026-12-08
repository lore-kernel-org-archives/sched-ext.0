Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731994;
	b=JpObhGdAxc7UBah0ElIrOYJHRNPaN8yt4pvvTvCVibKPypGTClxq8CWdTQJtZ7ZE8jOj
	 AJRImATm++9Lr4TCXOX6dxBeyA9DwGRgt49CDVWpagc6uH6FWgi0fOqF8/jxsLiaSGRZZ
	 ewmrublZH0yL+8qaFRZnd6lf8w223srTnPGeydrILsQMj+OGA+YqjqyrmUaH2TjPZlOf0
	 /QkNEMIVDUrp6eZq+Eqhoy+eTsp3VV/iiIP1Wh6vfsoo9OdG/SNwsVK9IHOtP+iBELlxr
	 LS2QgYn99Pac+zPqaqqzOBJ/If1dIsjQdVNxNM/VZeJnmep+a9xh+hPE940HMWq/7FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CRWqo5orVPcAdQk7kMywnIPrrgoQgVKKz5cxxogwyKM=;
	b=Urz6H6UCBy8um6wLzHh62ZaXNZgMqvBp2pHEmB2WFg4DynaiSUp2FyQJQDjBGRETXfeu
	 gQc+2gRwbNQaLRD/UJeTuHWJRe/fUMuZmSKhY7B4ABhfqrpxSb1xOih9Wpi5VlaCL6XJb
	 LUEaf8gamfyMSChhi7Pl6JybfmgKv1uKpTVruZLBU5LjhSWhPAMZEdOEUM3ngJkBqObte
	 1oOW/lTaMZJl9FZEn8rM5AaarCydv7bjUUrc7rR/7xUDesx/RxTscU8c842SE17CcJJUZ
	 CTtP3zqgupsrHl/JWCcriqKAoS+VuoPg0chh1tKFv/hGBzGNj+Y1TA/Rk0F+YxgS8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YSYvk8aL;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34A8606A684
	for <sched-ext@lists.linux.dev>; Tue,  8 Dec 2026 12:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34A8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YSYvk8aL
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso3224816f8f.0
        for <sched-ext@lists.linux.dev>; Tue, 08 Dec 2026 04:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796731992; x=1797336792; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CRWqo5orVPcAdQk7kMywnIPrrgoQgVKKz5cxxogwyKM=;
        b=YSYvk8aLfYvLFgOQ8J3W0fd2FSPpxS6N63F8+9ZIElfcQBsTV0yDtLF4VL3mxOYWXH
         U1xNeh/R2Y3jqju2M3Mk6vQ9yeIhElVsc2Cqs8GTZOy/OLlveQMRCrbqGRG7W+4VhYpH
         QUT3+VmUiZDbtTtmUCqbk3mYl+ttit8yqF9YxwhB7o5ek1QBnoD1oRQYIZCaMFzbUkHI
         Qln21jTUKlLZulGipFkgLywqTZZNHjy+20Tz8zJvZ/w5xe7VEyMOjxvhTwBa/HSXqFJm
         fUHoNP6JFE2nnienEyY/Rqw7dfsq6gOfbLqbS0E4HKcbE8Gbpa7AhhwioZN5Uv6xeyaV
         IRJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731992; x=1797336792;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CRWqo5orVPcAdQk7kMywnIPrrgoQgVKKz5cxxogwyKM=;
        b=XTzNMdHVCBynxLbHvK8+1omAq6u99mdToC383qohKZPMbMgEf1LaOjRiIdOWGiek1j
         4OVKivI29RffUOgNXur3dA+tCSur6vLad7yj2rNo5YWPYzYlAYe8D/Vn5sc0rF5JIQJX
         X2hGQ+eruo+WdUg81qYw7NW9h0H2w4NybJFndznOZa9iAGVuW54xE31gM0f5y9tSn3CC
         DSyxqpH9WVMF7NPAQ4uFKvaplrG0iPs7YWUG7GEt+cSEgWVIm1cQrlc2gFV2M30GOWJf
         MPSqf5pjIen6Lzwggh9ZsGEZXqBeymf9ozzfCokZJ5KmfBjhPBQXmyGHkipbl1ZVz+9H
         /pDQ==
X-Forwarded-Encrypted: i=1; AL+hErEzqBch2LAWEHK0kDmg9RYl3aFMtAVLaKC61vRQeAWSAJnHxFpWvZR5sjVvGyIvK08WSVb0XtD/pqw=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Xxdp9qOGdQ2vO8hxs53sAuj1sWxloE4UDNKMEmsT5kTNYHk/X
	pcOdgiM1eWXX/9hO3US0RWhLifaFI/WX4gKHW0hDOhEVAoLL1q5/98O5YWudiQnBVNFIrKl8EGu
	QSdZw5UUYf6AQeA==
X-Received: from wmbhi25.prod.google.com ([2002:a05:600c:5359:b0:4bc:74e:7c55])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bbeb879de4mr270328865e9.5.1796731992226;
 Tue, 08 Dec 2026 04:13:12 -0800 (PST)
Date: Tue,  8 Dec 2026 12:13:08 +0000
In-Reply-To: <20261208120928.224840-1-jpiecuch@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208120928.224840-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208120928.224840-3-jpiecuch@google.com>
Subject: [PATCH 6.18.y v2 2/3] sched_ext: Preserve rq tracking across local
 DSQ dispatch
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Andrea Righi <arighi@nvidia.com>, Tejun Heo <tj@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kuba Piecuch <jpiecuch@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Andrea Righi <arighi@nvidia.com>

[ Upstream commit 18d62044cda7a2b40f59d910659c0b0d6accad37 ]

dispatch_to_local_dsq() can run from scx_bpf_dsq_move_to_local() while
ops.dispatch() has recorded the current rq. Moving a task to a local DSQ
may switch to the source or destination rq before synchronously invoking
ops.dequeue() through the following path:

  SCX_CALL_OP(dispatch, rq)
    ops.dispatch()
      scx_bpf_dsq_move_to_local()
        scx_flush_dispatch_buf()
          finish_dispatch()
            dispatch_to_local_dsq()
              scx_dispatch_enqueue()
                local_dsq_post_enq()
                  call_task_dequeue()
                    SCX_CALL_OP_TASK(dequeue, locked_rq, ...)

The nested callback saves the recorded rq and restores it on return. If
the rq tracking does not follow the lock switch, update_locked_rq() can
trigger the following lockdep assertion while restoring an rq which is
no longer held:

  WARNING: kernel/sched/sched.h:1641 at call_task_dequeue+0x160/0x170
  Call Trace:
    scx_dispatch_enqueue+0x2b0/0x460
    dispatch_to_local_dsq+0x138/0x230
    scx_flush_dispatch_buf+0x1af/0x220
    scx_bpf_dsq_move_to_local___v2+0xe2/0x1c0
    bpf__sched_ext_ops_dispatch+0x4b/0xa7
    do_pick_task_scx+0x3b6/0x910
    __pick_next_task+0x105/0x1f0
    __schedule+0x3e7/0x1980

Introduce switch_rq_lock() to update the tracking state together with
each rq lock handoff. Use it in dispatch_to_local_dsq(),
move_remote_task_to_local_dsq() and the in-balance paths of
scx_dsq_move(), ensuring that scx_locked_rq() consistently refers to the
rq whose lock is actually held throughout the lock dance.

Fixes: 7fb39e4eb4c3 ("sched_ext: Save and restore scx_locked_rq across SCX_CALL_OP")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ jpiecuch: Adapted path to kernel/sched/ext.c and placed switch_rq_lock()
  after update_locked_rq(). Needed on 6.18.y alongside commit 7fb39e4eb4c3
  ("sched_ext: Save and restore scx_locked_rq across SCX_CALL_OP") so
  restoring the saved rq on exit from nested ops.core_sched_before() does
  not trigger lockdep_assert_rq_held() after a remote SCX_DSQ_LOCAL_ON
  lock switch. ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext.c | 36 ++++++++++++++++++++----------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 116063a0a011..e22b8326a966 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -261,6 +261,18 @@ static inline void update_locked_rq(struct rq *rq)
 	__this_cpu_write(scx_locked_rq_state, rq);
 }
 
+static void switch_rq_lock(struct rq *from, struct rq *to)
+{
+	bool tracked = scx_locked_rq() == from;
+
+	if (tracked)
+		update_locked_rq(NULL);
+	raw_spin_rq_unlock(from);
+	raw_spin_rq_lock(to);
+	if (tracked)
+		update_locked_rq(to);
+}
+
 /*
  * SCX ops can nest (e.g. ops.core_sched_before() via sched_core_enqueue()
  * during ops.dispatch()) - the inner call must not clobber the outer's
@@ -1608,8 +1620,7 @@ static void move_remote_task_to_local_dsq(struct task_struct *p, u64 enq_flags,
 	set_task_cpu(p, cpu_of(dst_rq));
 	p->scx.sticky_cpu = cpu_of(dst_rq);
 
-	raw_spin_rq_unlock(src_rq);
-	raw_spin_rq_lock(dst_rq);
+	switch_rq_lock(src_rq, dst_rq);
 
 	/*
 	 * We want to pass scx-specific enq_flags but activate_task() will
@@ -1965,9 +1976,8 @@ static void dispatch_to_local_dsq(struct scx_sched *sch, struct rq *rq,
 
 	/* switch to @src_rq lock */
 	if (locked_rq != src_rq) {
-		raw_spin_rq_unlock(locked_rq);
+		switch_rq_lock(locked_rq, src_rq);
 		locked_rq = src_rq;
-		raw_spin_rq_lock(src_rq);
 	}
 
 	/* task_rq couldn't have changed if we're still the holding cpu */
@@ -1995,10 +2005,8 @@ static void dispatch_to_local_dsq(struct scx_sched *sch, struct rq *rq,
 	}
 
 	/* switch back to @rq lock */
-	if (locked_rq != rq) {
-		raw_spin_rq_unlock(locked_rq);
-		raw_spin_rq_lock(rq);
-	}
+	if (locked_rq != rq)
+		switch_rq_lock(locked_rq, rq);
 }
 
 /**
@@ -5839,10 +5847,8 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 	in_balance = this_rq->scx.flags & SCX_RQ_IN_BALANCE;
 
 	if (in_balance) {
-		if (this_rq != src_rq) {
-			raw_spin_rq_unlock(this_rq);
-			raw_spin_rq_lock(src_rq);
-		}
+		if (this_rq != src_rq)
+			switch_rq_lock(this_rq, src_rq);
 	} else {
 		raw_spin_rq_lock(src_rq);
 	}
@@ -5887,10 +5893,8 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 	dispatched = true;
 out:
 	if (in_balance) {
-		if (this_rq != locked_rq) {
-			raw_spin_rq_unlock(locked_rq);
-			raw_spin_rq_lock(this_rq);
-		}
+		if (this_rq != locked_rq)
+			switch_rq_lock(locked_rq, this_rq);
 	} else {
 		raw_spin_rq_unlock_irqrestore(locked_rq, flags);
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

