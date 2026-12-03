Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273793;
	b=iXmvM+vcgisdFVA9uPexHY+lzEo3ybLbrRR+Ev/om5WbGIX4+VNowTS6wZvbQ6QX9qS9
	 If/6t3Qxd62iKDVy7jsbL29wb52AJaGJV+q2BBxddFd0/a7ff1rGNhH0D95fzPrQYQq1J
	 oZuq7x9ST2ZoJ9UKYVXdXbogMfIM5bPZZWF9kQYQd9Au5VRRqJhgEgFtNBKIXBSt4VFe1
	 WGUqcgcKzJieAVG0IkPyxVrl92wTIvGpxa/igXSejJ/EoQbmaWkOd/dlpGd0OFWVhhjBB
	 h6cHjhzi/wEG0VgAV8IASVV9rSMShH884LS3vHaIWG6RcUmm0bn48N/XwTcmTuhwhBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273793;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gQCHs0rdAr1sbZXIxn9GgqI1hKhe7Ibi9Ng3kRQr5Sg=;
	b=Ny7CBrxrnx48ixPRlMUE8CIL2dSqzLbVpBedk48YAjl+HA5BiqqUkOHZ+uKZwIFn7zyV
	 azrYLUYg0MDJ3WibQYNUJYEr3/yYoKbuHBqVgnWQvBUnOi/FTJm/M9a+yKKamnUVMvJUv
	 f32mTA//EqAJ3fpgo75Of36T05gve609VbLXDbhOIX9HF/ySAX62iYR0RL1wN8Ibvuhfq
	 rP769+Em7tF66i8nxrqyfmNa0B1UYumL5jXHiSYL5Y+24RYNdjnPCAzjYs81ZomjenDxm
	 D+1u/+P1zkOoqlqkA3cUKjeyXuzdvelQBVhmx/LPVrgAhqvwbPzztQHtwnqHZsTo9cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=nG10cY7+;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9722606A32D
	for <sched-ext@lists.linux.dev>; Thu,  3 Dec 2026 04:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9722606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=nG10cY7+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=gQCHs0rdAr1sbZXIxn9GgqI1hKhe7Ibi9Ng3kRQr5Sg=;
	t=1796273792; x=2111633792; b=nG10cY7+LTnU1LXeEfcAF5hqDu6XCCS2wvMWNH6qoEH2KPp
	Myw/Pu17hNSnk0tQEb2R5I3ZSlXaquf5UPNpRdl79EUvYM0xmoy0hCHVNOpIOPG6wOTboPLyiREyk
	zs5S2ND+TzD3gxMLrSdRZfkredMrGXJ0vdbhMEqwqxZi/3Oz6AtDGAtUYSQGOwO+2ErDDNMQ931j7
	2sBae2SXJpDWKxQEzxbB8045YFda/S6y0dyS2lonP5l9r7AOI/FXwuY0f9BGZoepNHGiJ7KwDiZOY
	lerrSSMvt7hJsMrMl6sl82Gub+6XLPwCq+McS7ikkumo0xUjRahqnTaNfTruwYeA==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xYyrt-00000001Twu-2NfF;
	Thu, 03 Dec 2026 05:56:30 +0100
From: Changwoo Min <changwoo@igalia.com>
To: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com
Cc: david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>,
	kernel-dev@igalia.com,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/8] sched_ext: Reset task fields after ops.exit_task()
Date: Thu,  3 Dec 2026 13:56:11 +0900
Message-ID: <20261203045618.982539-2-changwoo@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203045618.982539-1-changwoo@igalia.com>
References: <20261203045618.982539-1-changwoo@igalia.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

__scx_disable_and_exit_task() resets the task fields before
ops.exit_task(). ops.exit_task() runs while @p is still on the scheduler,
so scx_bpf_task_set_dsq_vtime() accepts its writes, and they outlive the
reset. When @p moves between a parent scheduler and a sub-scheduler, the
next scheduler's ops.enable() then finds the vtime the previous one left.

Reset after ops.exit_task() instead. ops.disable() and ops.exit_task()
still see the final values, and a cancelled init now gets the reset too.

Fixes: 5771e79e461e ("sched_ext: Reset dsq_vtime and slice when a task leaves SCX")
Reported-by: Andrea Righi <arighi@nvidia.com>
Link: https://lore.kernel.org/r/aw57uMvkiKrLBBBI@gpd4
Signed-off-by: Changwoo Min <changwoo@igalia.com>
---
 kernel/sched/ext/ext.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index a3cf580b0333..eaa68a1e9198 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4814,12 +4814,9 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
 		args.cancelled = true;
 		break;
 	case SCX_TASK_READY:
-		scx_reset_task_fields(task_rq(p), p);
 		break;
 	case SCX_TASK_ENABLED:
 		scx_disable_task(sch, p);
-		/* after ops.disable() has seen the final values */
-		scx_reset_task_fields(task_rq(p), p);
 		break;
 	default:
 		WARN_ON_ONCE(true);
@@ -4828,6 +4825,12 @@ void __scx_disable_and_exit_task(struct scx_sched *sch, struct task_struct *p)
 
 	if (SCX_HAS_OP(sch, exit_task))
 		SCX_CALL_OP_TASK(sch, exit_task, task_rq(p), p, &args);
+
+	/*
+	 * After ops.disable() and ops.exit_task() have seen the final values.
+	 * ops.exit_task() can still write them while @p is on @sch.
+	 */
+	scx_reset_task_fields(task_rq(p), p);
 }
 
 /*
-- 
2.56.1

