Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119690;
	b=UuU+7KuLFyuqmhUJ13WGfnus1nRtakjBhefRXFwFzD9PRan2/5Ry/Z3kdVvXJJ8N5L6j
	 7bdkQ7Px03qZ0Y/37jFiLbjZHV7WZamfJFnGFlZlRjQWq1d8qBej+1kN/eNKdWxLaee43
	 rncOS8kww9Gekik7vq74jhmv4LcZx2O70QR7KSakib0BvLw/dz3rf1mSSD5rEXlrpFXjE
	 L5eRA0YadL5FXbLK/i81S1o5gSfMFSRiiLu5UaP1l5xqeqIOOI4s5RN2GLWTjzMTNo2Tn
	 81LxP31N3GnTo8f2JP+zBqxDE/SpFWwYDKQ6TPLJKqmTe/KSCEqo7EWL5vlok3cHo5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=skIw02cxn1ZGBMbM2CQEN1KwPpUezLjlaB70ATYsn9U=;
	b=bZ2Plf8hBqkqS93wvrxdGXychKz5lRsOmSkbo5CAg/FXSrKLsOhKIpzOoyCslhr4pAI8
	 d3p4hOvLOopAceHGeGPs8D01m06l41LLoxWie2FT35LeATjX/ZZDviSN1yHu3MT/OgUwc
	 cK8q55imUHDHTLVUHaW4Tx3y5GTNC8BRz3n31msVRgljmieg6oerP45KDqgezzITcYcKd
	 VLt/TzWrJKBk0LHoOhiMaD8n82eLZsUwK0ySfpy//FjpRABKzjLDEfxU9zNyTUPhMx30C
	 yEWA39DbslrVz/4lQfv4YKFupercDBugpzPcg338wKgCLnaK08r3rpkYeFXHcpGM47g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HGsfnNUB;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B763606A32D
	for <sched-ext@lists.linux.dev>; Tue,  1 Dec 2026 10:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B763606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HGsfnNUB
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso89409625e9.3
        for <sched-ext@lists.linux.dev>; Tue, 01 Dec 2026 02:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796119688; x=1796724488; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skIw02cxn1ZGBMbM2CQEN1KwPpUezLjlaB70ATYsn9U=;
        b=HGsfnNUBnrGpvXWnpSeoAjLUSsGsNb1dZqz40JpIZQ18L2kuDM2di34JN+sz5s/pWC
         3eJGJj5NodAnVXANmty+RMYOs3kJzemuiHnzMDTFiL3We+aGgnTKZ36CUuZDCU849ix/
         qI2OkVa8f2ZHg9I0xMxKdTU88b//P9QBPovhGwNubO6myAU/XNB/kL3gatMAAyYPxt1P
         8oJLL4Rflcl74Zz2YWVWHVr1VwkyK99wR+gu4klRy8P4Wza5E2fDw0zGf4KZ5mzhcNlB
         OPKg+xf7JoI8GpGPiQ4O99nNLjiyWGmBVgCgQLLRO3vqiR4kxYwOVYWAJQDyMTByACBm
         1b1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119688; x=1796724488;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skIw02cxn1ZGBMbM2CQEN1KwPpUezLjlaB70ATYsn9U=;
        b=VIzwVncV35U1kaVkCiizKve7+w/40SY+E3o4Ohzu1BWwc5mZhWopw15+PNKnl/9Qpg
         FuLvKulP8+RNEDl8dgh0wETgOS+NHkI642FYhETyzoczAUXTbbWg6if4FOobv+s85rNm
         Jo0ix8xkA1NS7w8FETaM5RmXNKKMne4hB0AadJqCJsAxnv6gs5sqJWCcXVwLiW+Mheda
         GAaKoAa9xC9SQE4JFysusUYXXpkuUELFBcF1PuupchWDGoBu85IwTipdg+HDtAmUgtPp
         aJYUTc2TpnMYLz/0kF6CGWh0+Bo0EVzWgJ9lwG3/zVcyTD0FxXfWp6wR1/IN3U57mNDH
         wciA==
X-Forwarded-Encrypted: i=1; AL+hErEYI1q6SR9n9XbovQjFaN2xsMtaAWabJkx6i90NSNjiCu4UY0+/VZsblpJKcC40xm0zAeDvkrQDSSY=@lists.linux.dev
X-Gm-Message-State: APuU4Z/6IZB+anBTF3gWUrgohHhSWnbfxcoCGpzQcgvV1vbnKeTZ/xwa
	F9ysAm6NKLRxaGKHje64ddBOI5R0uJ9JoYhd9czbhU2drrvaKjDYZAK9EqI4+Wb2aP/bGbXq4ew
	+GSBMCM8Fl2suWA==
X-Received: from wmlc12.prod.google.com ([2002:a7b:c84c:0:b0:4bb:b1a5:d091])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr762975405e9.31.1796119688208;
 Tue, 01 Dec 2026 02:08:08 -0800 (PST)
Date: Tue,  1 Dec 2026 10:08:07 +0000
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
Message-ID: <20261201100626.3602852-1-jpiecuch@google.com>
Subject: [PATCH 6.18.y] sched_ext: Enable tick for finite slices on nohz_full
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Andrea Righi <arighi@nvidia.com>, Tejun Heo <tj@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kuba Piecuch <jpiecuch@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Andrea Righi <arighi@nvidia.com>

[ Upstream commit 4ec10f38ff901dc10503d57cbdcf941248419ac1 ]

set_next_task_scx() updates the tick dependency before __schedule()
updates rq->curr. When switching from a non-EXT task, such as idle, to
an EXT task with a finite slice, sched_update_tick_dependency() checks
the outgoing task and can allow the tick to remain stopped.

The dependency can also be lost without a slice-type transition. After a
finite-slice task leaves the CPU idle, the enqueue path can clear the
dependency against the idle rq->curr. SCX_RQ_CAN_STOP_TICK still records
a finite slice, so another finite task skips the transition block and
can run without the ticks needed to expire its slice.

The reverse mismatch can also happen when the last finite-slice EXT task
is dequeued: sub_nr_running() updates the dependency before rq->curr
changes, so the outgoing task state can keep the dependency set after
the CPU goes idle.

Fix this by unconditionally enabling the scheduler tick whenever a
finite-slice EXT task is selected on a nohz_full CPU. Moreover, when the
last runnable EXT task leaves, ignore the outgoing EXT slice state so
the generic scheduler can correctly re-evaluate and clear the tick
dependency.

Fixes: 22a920209ab6 ("sched_ext: Implement tickless support")
Signed-off-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ jpiecuch: Adapted path to kernel/sched/ext.c and moved scx_rq_bypassing()
  below the !rq->scx.nr_running check in scx_can_stop_tick(). ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
Tested on v6.18.65 (CONFIG_NO_HZ_FULL=y, CONFIG_SCHED_CORE=y,
CONFIG_PROVE_LOCKING=y, booted with nohz_full=1-3):
- Custom BPF reproducer exercising SCX_SLICE_INF -> idle -> finite and
  finite -> idle -> finite slice transitions on a nohz_full CPU: fails 5/5
  without the backport, passes 10/10 with it.
- tools/testing/selftests/sched_ext/runner: 23/23 pass (after locally
  working around the unrelated select_cpu_vtime.bpf.c build break on
  v6.18.65), with no kernel warnings or lockdep splats.

This backport was prepared with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

 kernel/sched/ext.c | 53 +++++++++++++++++++++++++++++++++-------------
 1 file changed, 38 insertions(+), 15 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index af5828f09304..9fb229882f8d 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -2308,24 +2308,38 @@ static void set_next_task_scx(struct rq *rq, struct task_struct *p, bool first)
 
 	/*
 	 * @p is getting newly scheduled or got kicked after someone updated its
-	 * slice. Refresh whether tick can be stopped. See scx_can_stop_tick().
+	 * slice. Update SCX_RQ_CAN_STOP_TICK to reflect whether the tick can be
+	 * stopped. See scx_can_stop_tick().
+	 *
+	 * Moreover, refresh the load_avgs just when transitioning in and out of
+	 * nohz. In the future, we might want to add a mechanism to update
+	 * load_avgs periodically on tick-stopped CPUs.
 	 */
-	if ((p->scx.slice == SCX_SLICE_INF) !=
-	    (bool)(rq->scx.flags & SCX_RQ_CAN_STOP_TICK)) {
-		if (p->scx.slice == SCX_SLICE_INF)
+	if (p->scx.slice == SCX_SLICE_INF) {
+		if (!(rq->scx.flags & SCX_RQ_CAN_STOP_TICK)) {
+			/*
+			 * Bypass mode always assigns finite slices, so @p
+			 * can't have an infinite slice while bypassing.
+			 * Therefore, sched_update_tick_dependency() can safely
+			 * evaluate the outgoing task.
+			 */
 			rq->scx.flags |= SCX_RQ_CAN_STOP_TICK;
-		else
-			rq->scx.flags &= ~SCX_RQ_CAN_STOP_TICK;
+			sched_update_tick_dependency(rq);
 
-		sched_update_tick_dependency(rq);
+			update_other_load_avgs(rq);
+		}
+	} else {
+		if (rq->scx.flags & SCX_RQ_CAN_STOP_TICK) {
+			rq->scx.flags &= ~SCX_RQ_CAN_STOP_TICK;
+			update_other_load_avgs(rq);
+		}
 
 		/*
-		 * For now, let's refresh the load_avgs just when transitioning
-		 * in and out of nohz. In the future, we might want to add a
-		 * mechanism which calls the following periodically on
-		 * tick-stopped CPUs.
+		 * @rq still references the outgoing scheduling context. A finite
+		 * slice is sufficient by itself to require the tick.
 		 */
-		update_other_load_avgs(rq);
+		if (tick_nohz_full_cpu(cpu_of(rq)))
+			tick_nohz_dep_set_cpu(cpu_of(rq), TICK_DEP_BIT_SCHED);
 	}
 }
 
@@ -3170,12 +3184,21 @@ bool scx_can_stop_tick(struct rq *rq)
 {
 	struct task_struct *p = rq->curr;
 
-	if (scx_rq_bypassing(rq))
-		return false;
-
 	if (p->sched_class != &ext_sched_class)
 		return true;
 
+	/*
+	 * @rq->curr may still reference an outgoing EXT task after it has been
+	 * dequeued. If no EXT tasks are accounted on @rq, ignore its stale
+	 * slice state. If another task is dispatched from a DSQ,
+	 * set_next_task_scx() will update the dependency for the incoming task.
+	 */
+	if (!rq->scx.nr_running)
+		return true;
+
+	if (scx_rq_bypassing(rq))
+		return false;
+
 	/*
 	 * @rq can dispatch from different DSQs, so we can't tell whether it
 	 * needs the tick or not by looking at nr_running. Allow stopping ticks
-- 
2.56.1.839.g22a8290db9-goog

