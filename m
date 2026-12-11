Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998290;
	b=B8+z80/MQcO92Ta6K4e6r92JV9MP4GwYS1TCeZ8Nh6NzBNnQJcbS1tg9oaEZNmSuX1fD
	 rrBjGmefJPTBrC2mAQl5gjUq0K/yaTOZLxR4jEzJBjw63lYsRe6DU5VPUGcsVtlG2svVf
	 nyDFnveV3m3idlBXMCl/1YZC8ghZeRRVbZiUz6SWFlhR5mV3CkKIT0BGuJZ2tS9OPAmnC
	 ssmhRJpPbFEg+SxZBVQUO1W+XTflQNMmfyiodyL+VZHrdUbJ2no/XkV7PBstbj3FIMjQe
	 5k9cPvK2xLO2jWADi1VTtwLeE38ANdHlvkaOzPNiOgHhaD4NVaCU7imLTXVfbavNYnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EJ3T7zwG6Hmi8jbjauCkQPWB2ES8CAvyt+4FqEg6FOY=;
	b=fTF8bHIRC4LngUGEQbtBO26+vX5nLsHo67hvrOvFYwqjb6yBba8Kcp7qE2HnhOaZwhdw
	 5F1wzQ/HwGvD6H0nsfOKDWt2GJvViTujfZtmES6oH+yjQ77guPbaOKp6Bv83N/IGOrLBJ
	 CJoO4CWIpP/mcUAvvRPSlhdlLW+rh3WKno0Ww8Dxf8vIkMg1Enxny/dTMiGcwk7ngxNwE
	 3w3PCFUFZyyBxeXJWMPt9sVTgZoyjLV5zAejq5LtNKYyyHrtRPJDuXWNfxrcX2gakylSl
	 l1G9D0kOAyWh4hK2zu77lrpgH363+MG8EekK2q4vXMptEIJ9co61K1/REZj48Kz/OjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IzPmUlNq;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFFA606A32D
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IzPmUlNq
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso306223f8f.2
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998288; x=1797603088; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EJ3T7zwG6Hmi8jbjauCkQPWB2ES8CAvyt+4FqEg6FOY=;
        b=IzPmUlNqYwLEbNgSYLxq1Z2NLey7jy3B3wLGj5LcGJYm03IXDXVpW8bzcQptRf7HIH
         SR9c++U2R2Q/ufmRC/W4BXJl3pBCtzC6pmUPc1W+UxVttHBCrb/60zWs1VqOGuSc5tMO
         oHX3aKKe8XeayOhc6ZUKEyITGQTbsb7+ckb66X2JS59WxHaWK3C1ZvyOVIPzt7oJ6zju
         JGUSYK8cQtggYWVU7MKy9trTq5r6+V1wNVcQMgG+b2xoCgtcth8YWOtSqR31gu3gmJzS
         N7AtusOTTyzQKj1U6jvm+sJRqs9EDRzVmwQ/4vyfhIZGy3bxZJTG9vWOd9D9yjQsgqS3
         82kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998288; x=1797603088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EJ3T7zwG6Hmi8jbjauCkQPWB2ES8CAvyt+4FqEg6FOY=;
        b=UN8D1P2N3qvOtK5QjePFOT6YW8hw0skpmdMubq/iiHnSNj+m2LDANxIqf8iPKqGVxH
         78LVYU2s+/304Zs6wykj0xG7U6DkUB7ItZQkxTVo+KbwboVCzkHYU7RjUR1/3MCDiU3H
         IHjmxrVJ46Ax7S3XAbAmIUzroGxBlG0JhQ/uQLdVWmzf32R9LA+mjiYAdEW/iX7nDX7S
         JLETCpNqLbBJuAmpo99gCC2QCTSglbq+Mts/1L+zeY7S1i1sa8d682wc572ojbCyv5Hp
         prjlKY3+M3HrsMpT4gmUem05T6TKPX4pdH4EZPUqb+P+kzGe0Ww8edlFdRxjOK3OTN57
         lO9Q==
X-Forwarded-Encrypted: i=1; AL+hErGcs6AB6iuAJKkd/+2iyQRwtC1X29OSvlItj+2PEn1sXtXUVCG+PHwZr4l6jhbCvHhpXpZauj1axtI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFef5jRIjHAIzrfFVJoQvfRvLul2DIk0G3GFmbyC9bbWU9oH7Bi
	MluQujZLERlgVsK8Scxt1nHm8UgtNQQNs0Ef1+yCuxo6cgf5rF6fQH+Plmj6GYaskBc=
X-Gm-Gg: AZFdTZcWNzVkdzRi0QaCZxB5H1aR4t7Qpssh+aKAGIF+dCX9074UpnG9NNADzK9C7N1
	gp0NccfrVoWloeLpD1KL7+34oMXgtcRKwEJ+ThIXq8Uiojr8QMs2yUsYuY2JRLFszMMeRJZOAZ8
	WgAEmREQwK0AtdFr9JcpLfGQpVjnzXiGlNQNEJFIGTH+uUBH7ghmBOAps7uobWKxiX4utcjdRbV
	P/5WNzIohe3QQQeXsGCJL3rgPiBXJf+VLCv3UBoor8tkJj6MUCbluO+fhDWpD3eyRFbrcPDFpCd
	cQsPNM8zbcsUkCDIEHF/JXrSy1y6XtuZ2vM5s65NwjlvNwbglNQtjyYvmCcb1D/fK5HTLUBNrES
	48pafyXd0xcC9+XIYshv/mxObh8fDRjV/aX/FmP//+PkDpOxywBImlRKgX5ljrVo2PsdZ1OCI7g
	buLequaAzfTxeltTPb793YeSqc1vL2L1eEpAGbterjsB+YD97B9Q1/qU2tQrDb4gtk8cRoCjFy2
	9eEbWpU+Df7Ms0fbaBNM8SwDoxlhB9GdyjwUGmp3jJWMhUzR/F+jUtXd+QfALc0QbYJJiniqGls
	r1JeAI5zFhHCFjKpFbfrOm+49buZrn1kCniX4bJVlq/KzcI=
X-Received: by 2002:a05:6000:2b89:b0:492:ea10:b073 with SMTP id ffacd0b85a97d-4e33c9af3fdmr2950015f8f.18.1796998287823;
        Fri, 11 Dec 2026 06:11:27 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:26 -0800 (PST)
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
Subject: [PATCH 02/20 v4] sched/fair: Cleanup task accounting
Date: Fri, 11 Dec 2026 15:11:00 +0100
Message-ID: <20261211141119.1442608-3-vincent.guittot@linaro.org>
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

Split account_entity_en/dequeue and move the task accounting part in
en/dequeue_task_fair instead of the en/dequeue_hierarchy

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 42 +++++++++++++++++-------------------------
 1 file changed, 17 insertions(+), 25 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index f36aa3f31ddf..77f0e1ba141b 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1929,7 +1929,7 @@ void account_mm_sched(struct rq *rq, struct task_struct *p, s64 delta_exec)
 
 	mm_sched_llc = get_pref_llc(p, grp);
 
-	/* task not on rq accounted later in account_entity_enqueue() */
+	/* task not on rq accounted later in account_task_enqueue() */
 	if (task_running_on_cpu(rq->cpu, p) &&
 	    READ_ONCE(p->preferred_llc) != mm_sched_llc) {
 		account_llc_dequeue(rq, p);
@@ -4702,35 +4702,23 @@ static inline void update_scan_period(struct task_struct *p, int new_cpu)
 #endif /* !CONFIG_NUMA_BALANCING */
 
 static void
-account_entity_enqueue(struct cfs_rq *cfs_rq, struct sched_entity *se)
+account_task_enqueue(struct rq *rq, struct task_struct *p)
 {
-	WARN_ON_ONCE(cfs_rq != cfs_rq_of(se));
-	update_load_add(&cfs_rq->load, se->load.weight);
-	if (entity_is_task(se)) {
-		struct task_struct *p = task_of(se);
-		struct rq *rq = rq_of(cfs_rq);
+	struct sched_entity *se = &p->se;
 
-		account_numa_enqueue(rq, p);
-		account_llc_enqueue(rq, p);
-		list_add(&se->group_node, &rq->cfs_tasks);
-	}
-	cfs_rq->nr_queued++;
+	account_numa_enqueue(rq, p);
+	account_llc_enqueue(rq, p);
+	list_add(&se->group_node, &rq->cfs_tasks);
 }
 
 static void
-account_entity_dequeue(struct cfs_rq *cfs_rq, struct sched_entity *se)
+account_task_dequeue(struct rq *rq, struct task_struct *p)
 {
-	WARN_ON_ONCE(cfs_rq != cfs_rq_of(se));
-	update_load_sub(&cfs_rq->load, se->load.weight);
-	if (entity_is_task(se)) {
-		struct task_struct *p = task_of(se);
-		struct rq *rq = rq_of(cfs_rq);
+	struct sched_entity *se = &p->se;
 
-		account_numa_dequeue(rq, p);
-		account_llc_dequeue(rq, p);
-		list_del_init(&se->group_node);
-	}
-	cfs_rq->nr_queued--;
+	account_numa_dequeue(rq, p);
+	account_llc_dequeue(rq, p);
+	list_del_init(&se->group_node);
 }
 
 /*
@@ -6587,7 +6575,8 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
 	 */
 	update_cfs_group(se);
 
-	account_entity_enqueue(cfs_rq, se);
+	update_load_add(&cfs_rq->load, se->load.weight);
+	cfs_rq->nr_queued++;
 
 	check_schedstat_required();
 	update_stats_enqueue_fair(cfs_rq, se, flags);
@@ -6696,7 +6685,8 @@ dequeue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
 	update_stats_dequeue_fair(cfs_rq, se, flags);
 
 	se->on_rq = 0;
-	account_entity_dequeue(cfs_rq, se);
+	update_load_sub(&cfs_rq->load, se->load.weight);
+	cfs_rq->nr_queued--;
 
 	/* return excess runtime on last dequeue */
 	return_cfs_rq_runtime(cfs_rq);
@@ -8288,6 +8278,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 		place_entity(cfs_rq, se, flags);
 
 	weight = enqueue_hierarchy(p, flags);
+	account_task_enqueue(rq, p);
 
 	if (!curr) {
 		reweight_eevdf(cfs_rq, se, weight, false);
@@ -8410,6 +8401,7 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
 	}
 
 	dequeue_hierarchy(p, flags);
+	account_task_dequeue(rq, p);
 
 	if (sched_feat(PLACE_REL_DEADLINE) && !task_sleep) {
 		se->deadline -= se->vruntime;
-- 
2.53.0

