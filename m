Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998299;
	b=XZhOQ/YcvVq2Zt8TNqTyhWCsia5rbqHDskP+PSMdCUUp8THOWGGjgMK6uOQOXtCEZ649
	 jmnjQQkBt7iJ4W1AA+hQ0P3ClGpVALYQgSBgcKkdAAFcyFsTaeAiqNAoWNnZckxdlqJpj
	 12SBgm6G8ltJESgYx/0bc3F2GyUKwdpMA+/SJ2du6zAnXjkRHRXusrHR64eFMuyA7V+0e
	 ADVcNTxb3ZtY5BtGONeCKHwTcb/NHwE7fDtkO1BlOVpW5NOGgFzdmVAK/wK/9bXBO5b7x
	 OXy7kWIuXAyXRFplav+iEDOWqMDNkje1Y9DvCULYU16CTbixne93Y5k+ZEeW4FOpcFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+fYfB+rU+BXg1CY9BvaoJ7g0S1lgfWkMDH3SApdavZc=;
	b=UdKmPj6rE4Jgc0pIx1CwJlSTvxXKZvAZlBCejdZIVM87gQybNlzxq35EnS9rjSsG002y
	 u3aOVIBTO+tnJ4RPvUy+t3hBb6tjijrXatBOGGYoF0qGt7TzzxTWq0uzVpGhhkK04dmuS
	 QyXUEhTJcNiklbI21kP4XE7RA6MV600WnuIbp879EtVx04wNhoSnPeLKYBiuCdLPLOOJb
	 7GTAumbm9honkVLNPtPi0Hm279WrJal9uHqFjF7Nl7sehO2b3R0uBSSAglh0ZikSIbLi2
	 DwemkOLUE7l9bZFZGM9596zc28wOBk5sj65588kmIdI85A5O4FcMpaFxOVgk+ofJDjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fo90725V;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B101860A3818
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B101860A3818
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fo90725V
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so6843835e9.1
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998297; x=1797603097; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fYfB+rU+BXg1CY9BvaoJ7g0S1lgfWkMDH3SApdavZc=;
        b=fo90725VziIxJloJ9mEccizxs/1vgDLeIePzmYMsDA74alIfi2doULmprHD1YWDFMg
         SEv3bCmHoU+4Kxx4ssM4wnPUgWKbEa7p24O7aDlOUMXXaeM8s8RsKHt1JDwMvxpP2+Pj
         XI0C843ner9gVLvWZ99TcaE0IrkkPvVqCR7wso+NTAf9pgWO+Q5jgdQ7hSKqO9umwsG4
         1fSltTzJ90+KEaLedzwDukeMjh5jauLcTHMM1N6s6J1pKvYVmugD0MGEK8FZ274mFa1Y
         zFEO6ylHr4pgn3LU+/Ld5AwXIjMovaMtY3r9phnSCzKWD+uDs8rSztXuxICJSIlTzWq+
         yVKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998297; x=1797603097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+fYfB+rU+BXg1CY9BvaoJ7g0S1lgfWkMDH3SApdavZc=;
        b=owWBRadukaC5p+xqzTAJpkfMCdPBKXH40RLNh4QT6jon27yEBqQFitwTbuJNOyQJlx
         W6kLuabqkwI2E5lnU7m6yQxT5R8u6IDnE0Q8nnUXsq1Hezlm5GaUycuVaXVpDPGVrNKJ
         cMYyAIyQDSoV+qhYlOZiq1wwgm++qeTwCnm4oGvT9HVj16XL8Kt63zFKYKj6Rm8gLpan
         WOeMdLBdRLCBQLM1CItsuNu20gGT7JcwUDrOkD0gcfudqk9mGWphXDtVL5oeBd/khQmj
         HSyBdkhekRlVZfsOTw9HoChn2dOmDaZ6T47QQ/XwOXbHG9PQCAy6i92soz54hepVrFxe
         p/rg==
X-Forwarded-Encrypted: i=1; AL+hErFCJ3P3dweFMPG3p3wO3b9nWqZk2Jd3WlUheCkpZeVDvSWL4OoGJe10+G04VfQwSMBDr4c8vO7WrHo=@lists.linux.dev
X-Gm-Message-State: APuU4Z+qS6r5I7hUU9Z06nXTittHKPmELnIdVgpulGmXmozriSWZC1yT
	FP6TPif3eJMeVA4wr7xyPk8Ez+jIj3bSe2FhoUHdDqdpI3oxS+JUsRQSy1oGfZK9mpe06xNLMyz
	+w8qD
X-Gm-Gg: AZFdTZcWsmkz5sBsdhPLQGphCtOzZ/Yayuaase5SxXOrcy+cIN8RuZxLXZhVBa2BcjA
	nGf2mW6xVzIeM2WoRi/PHF89wiodgdaWCIGSHCxLdTZ4TDYO2gwsErJ+cmLormIzUstV45N88Xl
	dkxtzHxUpJLW+chUpy5xsHNcqPw1oAsMKGtU7eBgkO8aMWpmVGWCfzyE/wZWRS23kdxfrIWLfay
	vV22KQs3tD9i/kt70YJGC8B3dI5iKLo80Jcc+Y5wE0n1xoMAmoCvPETGvdZB07Jvg0srxcFRwqK
	NQ7DDP2jOASkTHduwFiU5AxsJRuMWku5BU1tpoH1ld7CNDxeheH2fvX0EW8FUMryfNtveDfsvDK
	XCx2oEPaABjH+Jmj36nWLarGpeEjqAWtjkFocnDj6dNT0rUrx45AhUHBXyOmX7qPHdheD9UxcUK
	Zhr7jG+MIkkOETzkMEloH1J6Nxt2wsy75pT3dz7xDKqAqXCyV+Q7XpePeWA7utRzuQp8mfMCgGr
	cNxD2vw5Nupfbeo/mWvdqr5xj20xehQ1LPaAYECx9cVUtecpq8Wl1UGNTV+fr7HxPt3qi9yq4Dd
	gDJB/lkmxe32KryCRq/6vUkx6kLyOXYXHum8a5TEP8jjSg==
X-Received: by 2002:a05:600c:4292:b0:4bc:5bc:a123 with SMTP id 5b1f17b1804b1-4bc2bff8deemr22665845e9.1.1796998297063;
        Fri, 11 Dec 2026 06:11:37 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:36 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 09/20 v4] sched/fair: Support not wakeup case in select_idle_sibling
Date: Fri, 11 Dec 2026 15:11:07 +0100
Message-ID: <20261211141119.1442608-10-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

With push callback mechanism, select_task_rq_fair() can be called for a
task that is already enqueued. Take into account this case when choosing
an idle CPU.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 43 +++++++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3d34a708a22c..018e8103a157 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8223,10 +8223,32 @@ static int choose_sched_idle_rq(struct rq *rq, struct task_struct *p)
 	return sched_idle_rq(rq) && !task_has_idle_policy(p);
 }
 
+static inline unsigned int cfs_h_nr_delayed(struct rq *rq)
+{
+	return (rq->cfs.h_nr_queued - rq->cfs.h_nr_runnable);
+}
+
+static int idle_rq_without(struct rq *rq, struct task_struct *p);
+static unsigned int task_running_on_cpu(int cpu, struct task_struct *p);
+
+static int choose_idle_rq_without(struct rq *rq, struct task_struct *p)
+{
+	if ((rq->nr_running - cfs_h_nr_delayed(rq)) != 1)
+		return 0;
+
+	if (!task_running_on_cpu(cpu_of(rq), p))
+		return 0;
+
+	return idle_rq_without(rq, p);
+}
+
 static int choose_idle_cpu(int cpu, struct task_struct *p)
 {
+	struct rq *rq = cpu_rq(cpu);
+
 	return available_idle_cpu(cpu) ||
-	       choose_sched_idle_rq(cpu_rq(cpu), p);
+	       choose_sched_idle_rq(rq, p) ||
+	       choose_idle_rq_without(rq, p);
 }
 
 static void
@@ -8559,11 +8581,6 @@ static bool dequeue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	return true;
 }
 
-static inline unsigned int cfs_h_nr_delayed(struct rq *rq)
-{
-	return (rq->cfs.h_nr_queued - rq->cfs.h_nr_runnable);
-}
-
 /* Working cpumask for: sched_balance_rq(), sched_balance_newidle(). */
 static DEFINE_PER_CPU(cpumask_var_t, load_balance_mask);
 static DEFINE_PER_CPU(cpumask_var_t, select_rq_mask);
@@ -12775,23 +12792,21 @@ static unsigned int task_running_on_cpu(int cpu, struct task_struct *p)
 }
 
 /**
- * idle_cpu_without - would a given CPU be idle without p ?
- * @cpu: the processor on which idleness is tested.
+ * idle_rq_without - would a given CPU be idle without p ?
+ * @rq: the runqueue on which idleness is tested.
  * @p: task which should be ignored.
  *
  * Return: 1 if the CPU would be idle. 0 otherwise.
  */
-static int idle_cpu_without(int cpu, struct task_struct *p)
+static int idle_rq_without(struct rq *rq, struct task_struct *p)
 {
-	struct rq *rq = cpu_rq(cpu);
-
 	if (rq->curr != rq->idle && rq->curr != p)
 		return 0;
 
 	/*
 	 * rq->nr_running can't be used but an updated version without the
 	 * impact of p on cpu must be used instead. The updated nr_running
-	 * be computed and tested before calling idle_cpu_without().
+	 * be computed and tested before calling idle_rq_without().
 	 */
 
 	if (rq->ttwu_pending)
@@ -12834,9 +12849,9 @@ static inline void update_sg_wakeup_stats(struct sched_domain *sd,
 		sgs->sum_nr_running += nr_running;
 
 		/*
-		 * No need to call idle_cpu_without() if nr_running is not 0
+		 * No need to call idle_rq_without() if nr_running is not 0
 		 */
-		if (!nr_running && idle_cpu_without(i, p))
+		if (!nr_running && idle_rq_without(rq, p))
 			sgs->idle_cpus++;
 
 		/* Check if task fits in the CPU */
-- 
2.53.0

