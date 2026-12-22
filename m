Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921540;
	b=TZF6Fuo/MIQZglPop7nrza1ZnuaUdxXjAhWTN26dPPIkaH1VcjctwkNHgOiSs3U1fpIO
	 fln89km/8MTGKahzF2n/gj544x5uJGoIlDKBnZGa+fwk89dMIeT4ZLmdH05G58vq/o+Ul
	 9D7/mzrcmV4aLrvOXFMFyvkBRt+/IEVqN8ByDyuU2wC79CHt1j39YO4YWzUZ1cLvkGubO
	 KPQxjOWLo+4oXLb8I2TxiEhd3zPrpAZuG+8m7veHpUSTPcRkBKrik+9Cn5KorE1zBEU3t
	 HKB1ogzrCEZvnJ5AJD7bM4iCP8z8Xl2xQg+6fNViS6bdGbwQqS91I81QpnZV3EcRfBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921540;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=an9rt5dRTrWD6EvGLLI0F8hZ4At97IOj8+WNrNEm02o=;
	b=iSurFRXcIJfMQT3e10d1ukIiE/lu16Tu5uDJdd0/MVaC5VJ44g1KZKvstcUMxUh/I8jU
	 YsJnmBU14ZxFMp8PbFNOyy6D3Wc32nhRjLZUwAYxLcUJxNn+1v2DFDh/bKWk59qbnRnJQ
	 /Sh6q3zWDFRoW6qkSuko+TNR0PDfE/s4jZgNw4bZEOtCqgrGR6eHYVh6sdl5mnccejRbA
	 biM8ksa41iG4Nk6kn5+Z0GIfNkrJ6j1SONo+RDw3tU84jKEOkh3fg0yoYhwBx/sDMc5Ni
	 7qJxHiiCUkgGhsI1iZuhCiC7URRhgA7HopuGXwphClsGc9Bq4U7w2Xq4XX4lo7mBCSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=bCVzjP7Q;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8E2606A333
	for <sched-ext@lists.linux.dev>; Tue, 22 Dec 2026 06:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8E2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=bCVzjP7Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=an9rt5dRTrWD6EvGLLI0F8hZ4At97IOj8+WNrNEm02o=;
  b=bCVzjP7QTc2x+0r8lfN0O73sL4twdTNziu5pvP86R4t6mpbEyjOCO2Zu
   FB3Nv76/4OmpKKsW8Fzisiy9/oVOF+Q8wy3QtQIT1XWRlrh1YHCzV0swn
   m2r720SsvVwDo4ZzZ6KwfAMuNFvnC5Y1fr+FSVdg8+14sV6qqPvX9P/EV
   A=;
X-CSE-ConnectionGUID: EGwwV045QpazFsdUoXJoJA==
X-CSE-MsgGUID: P0oWEB9jSp+DAdnniQkMNw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="166292165"
Received: from nr-lil-536.grid5000.fr (HELO grappe-3.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:38:49 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Barret Rhoden <brho@google.com>,
	David Vernet <dvernet@meta.com>,
	Josh Don <joshdon@google.com>,
	Hao Luo <haoluo@google.com>
Cc: sched-ext@lists.linux.dev,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] sched_ext: Sync cgroup weight when disabling cpu.idle
Date: Tue, 22 Dec 2026 07:36:42 +0100
Message-Id: <20261222063641.340607-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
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

Writing to cpu.weight updates both tg->shares and tg->scx.weight to keep
the cgroup weights of CFS and sched_ext in sync. However, disabling
cpu.idle resets tg->shares to NICE_0_LOAD without updating
tg->scx.weight, leaving sched_ext with the weight from before the cgroup
became idle.

Call scx_group_set_weight() to update tg->scx.weight when disabling
cpu.idle, so that it matches tg->shares.

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: 819513666966 ("sched_ext: Add cgroup support")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 kernel/sched/core.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4d6353082339..5d6664d526ff 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -10328,14 +10328,22 @@ static s64 cpu_idle_read_s64(struct cgroup_subsys_state *css,
 static int cpu_idle_write_s64(struct cgroup_subsys_state *css,
 				struct cftype *cft, s64 idle)
 {
+	struct task_group *tg = css_tg(css);
 	int ret;
 
 	guard(mutex)(&cpu_weight_mutex);
 
-	ret = sched_group_set_idle(css_tg(css), idle);
-	if (!ret)
-		scx_group_set_idle(css_tg(css), idle);
-	return ret;
+	ret = sched_group_set_idle(tg, idle);
+	if (ret)
+		return ret;
+
+	scx_group_set_idle(tg, idle);
+
+	/* Leaving idle resets the fair group weight to the default. */
+	if (!idle)
+		scx_group_set_weight(tg, sched_weight_to_cgroup(tg_weight(tg)));
+
+	return 0;
 }
 #endif /* CONFIG_GROUP_SCHED_WEIGHT */
 
-- 
2.34.1

