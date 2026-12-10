Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907348;
	b=q3p3tJer1Yi7a0bJthCnnNQhknCMISlfVECspn1QKuhDVUkekUig99ULka3597IvYFcV
	 ZdLgxYSPtaLnLxg/dJuc298p5yMFEfM9HVKNRb7nN0JtqD31YmGuZb/tPhoa/BXHiilMO
	 DLNoIij/jDK7X9XV2b4yByXfVsNhXj/y7s6obDxqcbBiOU4IivPtS+P7L3tLMO9ZZOTDd
	 b6yjCifHv7rfWt6bS9L9k0ragLDzyXboLj41nEzT4Dkdk4hPNqDMsdjrKOyd/R0zMxqbb
	 +ez0QRcOeRTkks4xowP0Il3VOTuTLBxEykDuONJ4OAhsFEcVnQT0WywyNL0wDwTVNbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907348;
	h=DMARC-Filter:DKIM-Signature:Message-Id:Mime-Version:X-Original-From:
	 Content-Transfer-Encoding:Cc:Date:X-Lms-Return-Path:Subject:From:
	 X-Mailer:Content-Type:To;
	bh=AUgH4bbzQqLnnGBMS+0nCjrkl1CNMEsoH5Q5Lq61IIs=;
	b=M5IoEE9hR/BdCg2IYYOQUYaqvW7XlYJ2bt/y8R40hg/hm+lbmKoD6YSn8HNx0ow4Segx
	 OO4FVsuBYgiKk5IThmKr8CGKmCboU2pQAlm8bYoSw8fqT0knJLNuEm0TRAnrqSJbEUm5J
	 SqUn8LDp2nyUflxa/M7rgUVacgqXDof0o1tDmDqyGNdVl9OXEuezrq0rZrOdb2xEenRwH
	 OggerfoZxe3QPoUmSWjwUo83LScWgThXsdnAlCPxCNNdApRUlwlMbAaNNB0AT4FLg1gAz
	 laFVDuE5E19GVRBV8o3gLZmSw50vWkGRqAbjCS5eHDcY6mrFwcXkLGF9rblHQda18Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DvkGsC6q;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D272606A31D
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 12:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D272606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DvkGsC6q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796907342; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=AUgH4bbzQqLnnGBMS+0nCjrkl1CNMEsoH5Q5Lq61IIs=;
 b=DvkGsC6q16WhCtjQTFEVpswfCX/I2tkK6xkQFugUlQjMDTdLQgJVnMYaQfzxkI7izeTPSC
 hGfwtAtvqMVY2lpukRX0JftLJRBoAQcfraG5abIp5pgXuU283I/hPVNuEMYqoneOBPLZBq
 ROiR9ne+htaZ9CtjRiMalHIJu0wYgdQ1NCtxv3sqiKPYP2FY6kJFZ4g63KPK8HfxaFfqaz
 LqVrOvwIxKPzXNb+DyiSvGdR5z3wbI1DYEs88LlnZwCwvYYiDIK3ggqWV3n/T60eB0xs3n
 4gSE4kfRpMzsiloBCWtDgelZknKOFJ9YxM/LujWqPGgEzK4ohDM8VIa8njrcPA==
Message-Id: <20261210125529.3102359-1-fengzhimin@bytedance.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Original-From: Feng Zhimin <fengzhimin@bytedance.com>
Content-Transfer-Encoding: 7bit
Cc: "Feng Zhimin" <fengzhimin@bytedance.com>, <stable@vger.kernel.org>, 
	"Tejun Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, 
	"Andrea Righi" <arighi@nvidia.com>, "Changwoo Min" <changwoo@igalia.com>
Date: Thu, 10 Dec 2026 20:55:29 +0800
X-Lms-Return-Path: <lba+26b1aa14c+df4481+lists.linux.dev+fengzhimin@bytedance.com>
Subject: [PATCH] sched_ext: Don't kill scheduler on cpuset/affinity race
From: "Feng Zhimin" <fengzhimin@bytedance.com>
X-Mailer: git-send-email 2.39.5
Content-Type: text/plain; charset=UTF-8
To: <sched-ext@lists.linux.dev>

BPF schedulers pick a target CPU for SCX_DSQ_LOCAL[_ON] in ops.enqueue()
while holding p->pi_lock, so no cpuset or affinity change can interpose at
that point.  When the chosen CPU lives on a remote rq, however,
direct_dispatch() defers the enqueue via ddsp_deferred_locals and releases
both src_rq lock and p->pi_lock before schedule_deferred_locked().

deferred_irq_workfn later dispatches the task through
dispatch_to_local_dsq(), which calls release_dispatching_and_lock_task_rq().
Between that helper clearing DISPATCHING and switching src_rq lock,
__set_cpus_allowed_ptr() can race in, update p->cpus_ptr, and remove the
CPU that the BPF scheduler committed to earlier.

task_can_run_on_remote_rq() then consults the fresh p->cpus_ptr and, when
enforce is true, calls scx_error() and kills the scheduler with
exit_kind=1024.  This is overly aggressive: the callers (dispatch_to_
local_dsq() and move_task_between_dsqs()) already carry
SCX_ENQ_GDSQ_FALLBACK paths for exactly this class of races, and the same
helper already degrades to a plain false return for the offline-rq branch
and the migration-disabled race branch (see f3f08c3acfb8).  Treat the
cpuset/affinity change race the same way - let the caller fall back to the
global DSQ instead of aborting.

Fixes: 26176116d931 ("sched_ext: Count SCX_EV_DISPATCH_LOCAL_DSQ_OFFLINE in the right spot")
Cc: <stable@vger.kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Changwoo Min <changwoo@igalia.com>
Signed-off-by: Feng Zhimin <fengzhimin@bytedance.com>
---
 kernel/sched/ext/ext.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 2fed78e6928e..f7fbe57a095e 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -2857,13 +2857,14 @@ static bool task_can_run_on_remote_rq(struct scx_sched *sch,
 	/*
 	 * We don't require the BPF scheduler to avoid dispatching to offline
 	 * CPUs mostly for convenience but also because CPUs can go offline
-	 * between scx_bpf_dsq_insert() calls and here. Trigger error iff the
-	 * picked CPU is outside the allowed mask.
+	 * between scx_bpf_dsq_insert() calls and here. Treat the cpuset/
+	 * affinity change race analogously - the cpuset manager can shrink
+	 * p->cpus_ptr between when the BPF scheduler picks @cpu inside
+	 * ops.enqueue() and when deferred_irq_workfn dispatches from
+	 * ddsp_deferred_locals.  Fall through to the caller's GDSQ fallback
+	 * path rather than aborting the scheduler.
 	 */
 	if (!task_allowed_on_cpu(p, cpu)) {
-		if (enforce)
-			scx_error(sch, "SCX_DSQ_LOCAL[_ON] target CPU %d not allowed for %s[%d]",
-				  cpu, p->comm, p->pid);
 		return false;
 	}
 
-- 
2.39.5
