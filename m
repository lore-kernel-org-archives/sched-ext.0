Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347685;
	b=rZlv6+7xoTGz1ECCbRGaJA+Qou+mjgS8UrV9m5clIWczidrhnKmNjHv//zFVEkfLzaeC
	 ERMqyB0Ze62XH/nErB6lR6AgERn5MSjAZv2G2tD2up7+eLlGozutIb9WUe/Yb7i+6CN2v
	 5S1yM7nn9f7dKDsx/VZOVNNJAX+AQ3wqg/VLMfyjToEZFi2ZNM4BNKz3RqsJCz6wf4mdr
	 J4/t2jOoWFolLu6MXLQxrS6UyVW1Z4DpgUSs8DuDwcVYAcm6micmqILBtFWxqbUccG941
	 h4aVqi7HBYrx6tCvyH1ipTrdHUM+d7YFfuhq9HLae7k91E3sUyhb0teHR6Ozxcmz3wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JFEItSMEWM1JaAOXSwMajAjUaeQxHB8RHxtj42fIyQ4=;
	b=Nf7LJMNelryM4dMV/p2h9YeIVH1qJddxYuSm1cAZkjyTJ9o0mCF+Fl3x7FAxoasx6bC1
	 A4/1QQB/Fexyl3vQI2/YkcTfA1khv2WW4lKZXpFzCB4DW5cvl4f7RQK3TM+KCuDqarRpL
	 geEwS+BITdV4CEDaLA8G76dGmWRhN8QcAF7xhHBWwOu2fmM3ZW0PUqrNt9Rn1kprvA1jm
	 8fjePoVeP+Yxg2DaAM6vkZXmF1jfPRSMa3xdk2ZlLdeCvStn4HRRJzJD8A3OGsFY6aKNd
	 +jIpLFhIsSDTV9izLo86wlMzJhzNoJGq4J2L3Y8uOQJ33hWzXoXZ27sN+BNi4WWJpfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CI+B2PI/";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18F8606A322
	for <sched-ext@lists.linux.dev>; Fri,  4 Dec 2026 01:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CI+B2PI/
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c336eab8so1971844eec.0
        for <sched-ext@lists.linux.dev>; Thu, 03 Dec 2026 17:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796347684; x=1796952484; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFEItSMEWM1JaAOXSwMajAjUaeQxHB8RHxtj42fIyQ4=;
        b=CI+B2PI/CO0OmM2xt8garCelXrDRz0lwjw4JT0WJ0aG+1hmrgIdt1FyWnu5J8LVIDW
         PbYxcl9/Bs3Uvfr7veGGoYikk8sb17Ab/Uh3M4AFcA0V1VbV/76ULWdge574ZP1pmjb7
         hNBU1qnChgPh4gK0meTOXx+66r5lkBW9V4cnBUfudP25o6fURfNM+ji6+InqTaXlXlxE
         9WksI31K9XPTPx3IesQU+wdSF5yyjJmoZsTcDlN3Bpp+ErrHVlpeomzpygOfpWw2hDrW
         ogD5NVtkC7ZyyRjmO70GzmTT+28hZqDqsqC1MvCKdmhswh8Ur76MlVaqBd9uzhz88sev
         Svwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347684; x=1796952484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFEItSMEWM1JaAOXSwMajAjUaeQxHB8RHxtj42fIyQ4=;
        b=Jtxueoup9xt0e3U08OjsmLnglcHJkfx8xyzHUz/k6mSylBFeTv77GLIKf7NPgdBN5T
         3AKUXmOQcD0+hMX54pPvNd4wzG8kSrW/pk7cH835fjwaE0xhMrbA+gFivHYj78ue/J5L
         mA6f+94W1qtTT/v/oUUg8fyZrsdUVB7A7Pcm7qbbhbA9pnXR4BLpts264kYgdDImyx5d
         AcEcPcU2dFN4HK48BiIkPXHLpaaGHWv1tXldUDtk6SQnn4sO1Em9tKfwNtPhZpIk03lG
         qE6UqY3oD62DA1SUi54laZfj2aTGxVo7+LFiCNW0d7YIoX3/Apdf3jjMuRwerDrSeSfJ
         vx+w==
X-Forwarded-Encrypted: i=1; AL+hErFidd/57fccDEgU1UDiyDiXdeKeOn16CmUDMgMTJVgXtZwddECXv0uYvzUvq1bwIeVwDUkyFnYW14o=@lists.linux.dev
X-Gm-Message-State: APuU4Z+huDsN7Io0SXL2pfUKvoPsHzUjQNEx3lc18wO6XXCWvSveqVBk
	Gayq+0aY8EFFsv9772XJp9xJXfe3/1wvTV2thEEqLtLglxwh3CLx1XlQ
X-Gm-Gg: AZFdTZcSohu1DNMG7aJuPhD44/CBtM2cZsJaHVLXUT5cO7FcYMvrpO301QI99pX778L
	nyCMJB2FJevsFbSFuW2FiwyX46Go77iO/sitxM/h8wJUKh+9Bxn6N8LuC7ByWZRacc1zDvTVG/S
	o93h0MATU2tdatkF5acd3qerPqjzT0lSCxkMOWcDVraJWT1vcvnkiZ8Zk8uSBqbwSIBbnvbK/if
	uJTqMBM7n5SB22F4mYWglKwGbqcdHce69JEW+aGP6M7aDIuFMYzYcULmOkxXWfIdPHQGFYy2bCY
	X4Wusp52aB2AlGseOWcPITPV0VfsW+211zdRERgVQpZ3cgH9lcoQUgnjJeOEqBbjw/piqqG+fn2
	dMSsORMGXOOGkA9L9zGgnEg7HNQLGspwmolz9DZJufeyn7GmDJ3bFIWUOIh90UlJHMmAfkdT9U6
	Of5zxzEzFv+nzztIb0u60kSpFK4bsB96nJWzu6mfesQWSETUoFZjSVsOiUgzOFOjNAwPSnwkfWN
	MbSYaIQ0HpMmQVjsmJQkPQrxilo5SIIU8Yin2UGyA98698Ec07oIP1jDhTkDSy8Xc0Mq76VJ5Kb
	IsaIFhPCEha4ef5vARen/TUjX5ILyWDXOadHJHSq28SOE457T7yrFo3nP2lin3KDVA==
X-Received: by 2002:a05:7300:dc10:b0:384:a3c5:35b8 with SMTP id 5a478bee46e88-38742cf7d1amr4960445eec.8.1796347683661;
        Thu, 03 Dec 2026 17:28:03 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm2376547c88.8.2026.12.03.17.27.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 17:28:03 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Cheng-Yang Chou <yphbchou0911@gmail.com>,
	Barret Rhoden <brho@google.com>,
	Josh Don <joshdon@google.com>,
	Hao Luo <haoluo@google.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH sched_ext/for-7.4-fixes 2/2] sched_ext: Don't enable a task twice when it migrates during fork
Date: Fri,  4 Dec 2026 01:27:44 +0000
Message-ID: <20261204012744.195571-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204012744.195571-1-hang.zhengyang1010@gmail.com>
References: <20261204012744.195571-1-hang.zhengyang1010@gmail.com>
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

A cgroup.procs write can migrate a new task between cgroup_post_fork()
and scx_post_fork(), while it is still in SCX_TASK_INIT. If the new
cgroup belongs to another scheduler, scx_rehome_task() sets the task
READY there and, on the ext class, enables it. scx_post_fork() then does
the same again, so ops.enable() runs twice, or the state check warns
about READY -> READY.

Leave such a task at INIT in scx_rehome_task() and let scx_post_fork()
finish it under the rq lock, as the previous patch made it do.

Fixes: bf9dee58ab56 ("sched_ext: Re-home tasks on cgroup migration")
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 kernel/sched/ext/ext.c |  2 +-
 kernel/sched/ext/sub.c | 26 +++++++++++++++++++-------
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 95149321b18f..ce05a0a10585 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4962,7 +4962,7 @@ void scx_post_fork(struct task_struct *p)
 		struct rq_flags rf;
 		struct rq *rq;
 
-		/* synchronize against switching_to_scx() and switched_from_scx() */
+		/* synchronize against the class switches and scx_rehome_task() */
 		rq = task_rq_lock(p, &rf);
 		scx_set_task_state(p, SCX_TASK_READY);
 
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 7c069a289766..83e76acd0add 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -1638,16 +1638,26 @@ void drain_descendants(struct scx_sched *sch)
  * @to: sched taking over @p, @p's init on it already complete
  * @p: task to re-home
  *
- * Exit @p from its current sched and switch it over to @to, overriding the
- * state to %SCX_TASK_READY to account for the already completed init. A task
- * on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root, stays
- * %READY and is enabled by switching_to_scx() if it switches over.
+ * Exit @p from its current sched and switch it over to @to. Unless @p is still
+ * being forked, override the state to %SCX_TASK_READY to account for the
+ * already completed init. A task on a non-ext class, possible under an
+ * %SCX_OPS_SWITCH_PARTIAL root, stays %READY and is enabled by
+ * switching_to_scx() if it switches over.
+ *
+ * A cgroup migration can reach @p after cgroup_post_fork() and before
+ * scx_post_fork(). Such @p is still %SCX_TASK_INIT. Leave it at %INIT on @to
+ * and let scx_post_fork() make it %READY and enable it. scx_post_fork() does
+ * that under the rq lock, which is held here too.
  */
 static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 {
+	bool forking;
+
 	lockdep_assert_held(&p->pi_lock);
 	lockdep_assert_rq_held(task_rq(p));
 
+	forking = scx_get_task_state(p) == SCX_TASK_INIT;
+
 	scx_prepare_task_sched_change(p);
 	scoped_guard (sched_change, p,
 		      DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK) {
@@ -1655,9 +1665,11 @@ static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 		scx_set_task_state(p, SCX_TASK_INIT_BEGIN);
 		scx_set_task_state(p, SCX_TASK_INIT);
 		scx_set_task_sched(p, to);
-		scx_set_task_state(p, SCX_TASK_READY);
-		if (p->sched_class == &ext_sched_class)
-			scx_enable_task(to, p);
+		if (!forking) {
+			scx_set_task_state(p, SCX_TASK_READY);
+			if (p->sched_class == &ext_sched_class)
+				scx_enable_task(to, p);
+		}
 	}
 }
 
-- 
2.53.0

