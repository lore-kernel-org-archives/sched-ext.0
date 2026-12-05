Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439888;
	b=rfW8eQzaEJ0wVGXYxp5931INbLV9daFAQSqZC10UJFqJcAOxNTqNY4Paet9tTgVY3tDm
	 6NbxtMVp2khuqFZ4YfaGl0GuAA7od6ehWC/E5DYPs6ilB4+w/QrjiFUUENMAGblnJvU/E
	 GxoBkTF5oaaO/h0ZfPkUS+ZZOS1aQewll9ZkiIteyBkCeLcS3N2SdDPKNVSELHApNEBio
	 J/sUBXMOR+vCyHLGpdvwhAzd/vRBCaSGuCId2mYASlZWWmBMogb4ZXoGvtsKxtRrd8dVJ
	 CFRbpG4WiqSUKVS/5x4HNbhEK/XPfj63mYgqQasNYINvWn22qJf1qNu9ZGjNXipl+pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aV+GIy/2/EuLqg/HY9+Opc0o7cwu1zkiSlnclDzfmd0=;
	b=FSOd/odEw0+xw+qi8iM1A2q6l0OmWyWJJuDyGoesF/GuoX2Ejgki639lV8auYJTsX6rQ
	 bSIBt+iTdmWNBl1NR3yRlQ3iq804zgbA1NgmmyYpeZAoMg1WiqZ1svTy3qrpzDOVxIKP7
	 5MvkVZzM8mcInVDqrpY6ennCJCiPe8ytCEnPXV2v8rVCob6/OjDU1VRpayPHppUUlMSJP
	 8dkHF0bQqKgFVfZj6m37dNSrsjzEAzeORAeikhzrZVOOY75XAvTllha0ci2nqR9CyfVVU
	 LhP6U5nkyZMafrgAU6x5t1xz1JrTnpbtxFid6RjRuc2BTxnSK5bQDKJyfKHSnl9icUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AX2lDB5M;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8500A606A32F
	for <sched-ext@lists.linux.dev>; Sat,  5 Dec 2026 03:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8500A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AX2lDB5M
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so2112738c88.0
        for <sched-ext@lists.linux.dev>; Fri, 04 Dec 2026 19:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796439886; x=1797044686; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aV+GIy/2/EuLqg/HY9+Opc0o7cwu1zkiSlnclDzfmd0=;
        b=AX2lDB5MMZhC0wpG32TdmNsPqXzWFZbLzG5v6wBFplJXlxZxAbM06FYuXawWZJVtLA
         xyPdOmFRCW1TAhN9UwCA4rULxnmRIJ/GkmBIU1PSOY1wy1uSIspWQJm+pYAPaHxXVAn1
         Lx17h9NbKPTHKLlJ2Bnr5tfhpnHD7JT4uIH8mGuUTdYkv7k74zXdQPpYCMwJ7PMzq77x
         zKCNMqUbnIWkk4zVfDfbUrezg9ToZSx3L1At/P6C1nbP3jXPZXXrpLKCcbzOzJcx6kQK
         bz5NHt4Ug/+Jcpe0GkImwhixf5qcQYVdMvpxdqHFfyB/FPMIQttsdzwz1hgNfCk9ZbFg
         +zvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796439886; x=1797044686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aV+GIy/2/EuLqg/HY9+Opc0o7cwu1zkiSlnclDzfmd0=;
        b=IUIUH60klyhUiM+DJ/5mVwkRisFaZ7u0+i+IPOGw5+SPxVKG8OeVmW5KvDqKJChNUb
         LbBn4zRvs0+Ya+Kem8ctImGIcN6C+S0OWvqOAGYlnCMn9RJoW0ONll3B6o4YPjsIFFRV
         VZjfiI7sKittXjoXiyqsyjgBV2Lg41TtqNZlUlSCVtlku68McEH62SwUaWozpLzLXZKf
         xbtTn8RiY178XuQofCC5NOx2JJ9Wdem2cpyF/SxLB446qYSmkbHC4yog5GwNBDl8WrNN
         8DJGkW5Q2XLEm1TQyvhspiof1c49zEDxEiz44tCkAYv02cbLBoxZVyE6U1hsmKJrNndf
         nTnQ==
X-Forwarded-Encrypted: i=1; AL+hErGhHW0Dc42fiUavDk3u4V5mCv1ikR9A0zldvua9fE3DvLpyMxCkqfp1HSBBhSzsNPbmB9aMSngR1Ls=@lists.linux.dev
X-Gm-Message-State: APuU4Z8brLT47YTIEyiMR/j6H9zKNdal4YMKmv8ywMOnA6GdiNwlDucW
	FzHI81iqb8MkWn6p370ZpQgOckM3+n/qCY8p4Xv4lrG1646sJyTdN7/n
X-Gm-Gg: AZFdTZebJxVIUAjb6bE/dgOs2KS98lRK4q5l7Bso/JyaQfhSH0rxDb48/2EhpHJm8W+
	ajy+tOFnbAN4eBRrsiI9viqg35cCwYPAy0lbkWZ22wewPnWltfvQY7THKkyNhFbBb8fdOv1h//z
	qfN0wijLzrzIvG8JPL1taBPn2v2oQYIpz+zXrkM7paH7cKeKVdAxJYHtqQIY6/hKwDmxhqNBva/
	iM4a+i4APEB98UCy0kaKXXI0vIQPBzzcRc39Ppd19ly5Sv1nqIa+xlNo0rwWMlk0B3sU4y8UzQ5
	sQOhlrPrepQOtpXcCvYIeNULaC3+D5TsJOsg0lrgKPtraOBdBoAsN5R06aw5dydlWlGGnSl1MyW
	6MrBmBXcOtnsts45i2fzpuF/JC8MIcs2/+2FUtBgRzcItXwl+GbaQDXlyW2y761tfkO0yWXUOIm
	VIqzyZbXm+2DBWuHEichi0YY22DdOycFab+43INaACKPdp/N7WQB2SmdDcN64dJwfYP6XWy+GbJ
	zUwPAkugWKY8ozSjhHWvkjdOIt0xBauvPJBg0LApYXuMPNDmAzC/kx6kl+SpX6fXyvqpmiyOd/A
	tEiEQ76liaX0x3fXH+pnf46BEOVgjn5HecMgPmbeeoNqDX1a4ezVBs8vr8cdlIdFZA==
X-Received: by 2002:a05:7022:fc0a:b0:1b5:dc3:209b with SMTP id a92af1059eb24-1b5d70ed353mr2893208c88.22.1796439886372;
        Fri, 04 Dec 2026 19:04:46 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm11495765c88.7.2026.12.04.19.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:04:45 -0800 (PST)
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
Subject: [PATCH sched_ext/for-7.4-fixes v2 2/2] sched_ext: Don't enable a task twice when it migrates during fork
Date: Sat,  5 Dec 2026 03:04:27 +0000
Message-ID: <20261205030427.933980-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205030427.933980-1-hang.zhengyang1010@gmail.com>
References: <20261205030427.933980-1-hang.zhengyang1010@gmail.com>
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
 kernel/sched/ext/ext.c |  8 ++++----
 kernel/sched/ext/sub.c | 27 ++++++++++++++++++++-------
 2 files changed, 24 insertions(+), 11 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 4750b73c2e59..2fed78e6928e 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4970,10 +4970,10 @@ void scx_post_fork(struct task_struct *p)
 		 * Enable @p now if it is on the ext class. Otherwise,
 		 * switching_to_scx() enables it if it ever switches over.
 		 *
-		 * A class switch before this point leaves enabling @p to us.
-		 * Set %READY and test the class under the rq lock it holds, so
-		 * that it can't run between the two and enable @p twice or not
-		 * at all.
+		 * Only we move @p from %INIT to %READY. Until then, a class
+		 * switch or a re-home leaves enabling @p to us. Set %READY and
+		 * test the class under the rq lock they hold, so that neither
+		 * can run between the two and enable @p twice or not at all.
 		 */
 		rq = task_rq_lock(p, &rf);
 		scx_set_task_state(p, SCX_TASK_READY);
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 7c069a289766..ac4743e5f610 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -1638,16 +1638,27 @@ void drain_descendants(struct scx_sched *sch)
  * @to: sched taking over @p, @p's init on it already complete
  * @p: task to re-home
  *
- * Exit @p from its current sched and switch it over to @to, overriding the
- * state to %SCX_TASK_READY to account for the already completed init. A task
- * on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root, stays
- * %READY and is enabled by switching_to_scx() if it switches over.
+ * Exit @p from its current sched and switch it over to @to, normally overriding
+ * the state to %SCX_TASK_READY to account for the already completed init. A
+ * task on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root,
+ * stays %READY and is enabled by switching_to_scx() if it switches over.
+ *
+ * The exception is a task still being forked, which a cgroup migration can
+ * reach between cgroup_post_fork() and scx_post_fork(), at %SCX_TASK_INIT.
+ * scx_post_fork() makes @p %READY on @to and enables it if it is on the ext
+ * class, so leave @p at %INIT. Making @p %READY here too would enable it twice
+ * or trigger a READY -> READY validation failure.
  */
 static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 {
+	u32 state;
+
 	lockdep_assert_held(&p->pi_lock);
 	lockdep_assert_rq_held(task_rq(p));
 
+	/* the exit and re-init below overwrite it, read it first */
+	state = scx_get_task_state(p);
+
 	scx_prepare_task_sched_change(p);
 	scoped_guard (sched_change, p,
 		      DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK) {
@@ -1655,9 +1666,11 @@ static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 		scx_set_task_state(p, SCX_TASK_INIT_BEGIN);
 		scx_set_task_state(p, SCX_TASK_INIT);
 		scx_set_task_sched(p, to);
-		scx_set_task_state(p, SCX_TASK_READY);
-		if (p->sched_class == &ext_sched_class)
-			scx_enable_task(to, p);
+		if (state != SCX_TASK_INIT) {
+			scx_set_task_state(p, SCX_TASK_READY);
+			if (p->sched_class == &ext_sched_class)
+				scx_enable_task(to, p);
+		}
 	}
 }
 
-- 
2.53.0

