Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998291;
	b=Lnpa/6Zv+bxE07urbYe10FIwBM2gvtJrNDKUm8KAM2Pni6AuyBBOapfVuD8SIaJqV3Up
	 aJTAvDQBpOliMs38CrazwA5R+xc8BdmB+oQ2j5L3Jnm1ibNFHZg2OzZWJGnXat19mkXH1
	 kXBm/b1X3SXWsdzT1mXgKGcatTIBipc2+MsUWHchy0tbGAd3vaui7JSAwc/1kN8p10bgF
	 nrvIdhgrPTKqLZXHHJ3l8FXJouDWXmoUv/JHX645RN8avJhV0sduLgcOJ+7QF1uTSzD3g
	 uOsng9azf3cOpPShOnl0kRWVAuHnhOvaJ8jsoZeUB+7cP5eYuGqRQL+pE1bUqJm1reA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UzfTB6b6HTtpEFDnraFkGc6/vWDttXOOY33gXnk8ab8=;
	b=Szi5jBys4cq+/TeJRMS9aKDvLPc9AI9pCXdPeQVwf+3AMl0aK38dyyeAaAz/llZCExsr
	 p2hln5yUSjVlvY1Q270rlPman0DOr8vi+WFTil5ZE1s/wB27BJ4qSZbOj8W8LzLs5jw97
	 LV2dkqISncRTfSL4rqOIJfOp/c44cZLiKgmE9Dd+RSjKOApY5sWjjhMI3ydzUpebwSKGE
	 9xMp+5ozqEZxBmNPLRDH3nGZgk5zfdXYYIZaIZ1Mf9IcUJ+hlwvb3dz/vRgtCIkAEIYbz
	 W+fdfT5XISBi4Ef/4GeWJjaL5HgTgEsscSa5R4lx5sBFQSVB7prcsLfEYnmIdYqjoow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zKPIXFNI;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEFE606A685
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEFE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zKPIXFNI
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so8353045e9.2
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998289; x=1797603089; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UzfTB6b6HTtpEFDnraFkGc6/vWDttXOOY33gXnk8ab8=;
        b=zKPIXFNIApYDU8tWUbHtJU3Osby0hBXlM1dOVE/ZGHDGpARCrEIPTtr3OFrKKF09ht
         xlKEUpXRBMYqAPW3Oqq16XFxeSELESmTHheeFRRGGUWD5tHe5j5j4BlQ2Lfl51QI12oZ
         8ZztNObp/6dOq7nawn4hFZzMhka8OeVX2uYv/pCLM5YwwBg6ZlBshx3VChbJXIupUEuH
         BXZkqOXDDi99HNpW77bred1sIxM1n0VPkaFkrajE5tyr37BSAWwQPAGFQ47gmU94Yjfr
         sWFzPJgPLbEdPY6qsEeWx0HJ8Fwu0IRhu6DJ9hOmpQ2l1abBFLV60LHsemjmy9pRXBFi
         UUfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998289; x=1797603089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UzfTB6b6HTtpEFDnraFkGc6/vWDttXOOY33gXnk8ab8=;
        b=YOBcuHAmaYRj53A40oqd/DuHioA96GCr75zOHEWcMnwbX3gB7QnytV3BtqowSaMiRh
         awms4uqFAfP2R35xqcXZ4hlBD/UIMRZPFvWGAE08ZuITuCSLS4VHZGeuWL5loZGy9tg1
         BgelygTUgKvHxZNLjDvND2/6+8a3tAJ72+OuMSaGP1Jrhf9rZUg1eBH8MbGDDoRS/gIb
         zctVYyXNUZL5vuuy6qvWa+66boldWN3LBkqSTv6imiP5Wl9avJsf6J6MQbj+gDjRlL66
         G/xqBT0kcY7VAgAAkCS72fOxkjBy2tfD2ZGICVcA757fh4QKm+uLGf3GZ3RDvpopeIxK
         bCBw==
X-Forwarded-Encrypted: i=1; AL+hErH/Pe/UWgfq/23JGjTH4Vb3xiwb7MgA0wHwZttdcfQkChL81UTCOLpQhL/uvqVqLqfghnhdFF1WHVU=@lists.linux.dev
X-Gm-Message-State: APuU4Z/cvIR/973MlhXTkGiyn7CctTlekDONNqNwIv/bQU0HlQa5S7n2
	mn3+fGX1XFqvp1OIHgzMe+JafdQBwcfwcF2TC+zHl6WYdwf8OdlmA+6G0Euvgyk0GOY=
X-Gm-Gg: AZFdTZcza7ZOg3idZHATyN3XD2ruLznFU4hFrlTGb3Xb8wSVnAZQn3e8+fwAlMTHjFD
	hLDghMARAC7/Z+WHOimnAzE9ki9e9BVHgHWXFKd9XNr6eFzPMGmb9NIkq6mophgo9niRZ9gR+J7
	WUc3I4UgydK9bTaBgJnx8EnWnujleW8xr5ieFwx1sBVA/StqSd21JlCsb7Hp94TX/UyC0IbPjvL
	Z4h/ubqPWj6rr1JlSCtKD2tVql7K3+Oq66Fa8vkCfeT6nmnj0PDd+MkWTyUs9I/ho03GfLdRhAo
	qyCElTWkA1eBgmakxFJCDgY9peVj5ADzKpfwve9nH+CRePRQzZA5DMef3D99nxs54Rq4/7GTJpw
	Q80EXbWSPech/vsnFg5wqjGHMydXyiflM7V7CBxgV/pxKnoG8ehCgJjj0tW9go6WXbwuHywbmda
	AN8NjRCe/2/wL037nLumhYkY6dZeSr/gQRdn5LDLSDQ4xNSl6ZBtXti0O2NE7eJeHfl+e+GxihO
	hYRhBa11RuxBUtsBGkYs3gbT07KFURSjKkLTJykt5gbwz9jIvwsL+Kgd5c1pLW9Ugw7o0m5mW4t
	QcWGie9zCDM9dmBgoSAagFLuzdGQFypKEabIsmY32X9Rkg==
X-Received: by 2002:a05:600c:19ce:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bc27a1191bmr53898775e9.18.1796998289211;
        Fri, 11 Dec 2026 06:11:29 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:28 -0800 (PST)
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
Subject: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Fri, 11 Dec 2026 15:11:01 +0100
Message-ID: <20261211141119.1442608-4-vincent.guittot@linaro.org>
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

When prev CPU entered idle while a task was sleeping, we assume that the
latter received enough running time and the lag can be cleared similarly to
what happens for a negative lag.
Track CPU's idle phase and save it when a task goes to sleep. Then check if
the local CPU entered idle while the task was sleeping when enqueuing the
waking task.
This only applies if the task didn't migrate at wakeup.

Suggested-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 include/linux/sched.h |  1 +
 kernel/sched/fair.c   | 34 +++++++++++++++++++++++++++++++---
 kernel/sched/sched.h  |  1 +
 3 files changed, 33 insertions(+), 3 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 4b592b2ad58e..db6ba89e4de8 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -593,6 +593,7 @@ struct sched_entity {
 	u64				vruntime;
 	/* Approximated virtual lag: */
 	s64				vlag;
+	u32				vlag_seq;
 	/* 'Protected' deadline, to give out minimum quantums: */
 	u64				vprot;
 	u64				slice;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 77f0e1ba141b..6a7c7f1ce772 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -909,10 +909,32 @@ bool update_entity_lag(struct cfs_rq *cfs_rq, struct sched_entity *se)
 			vlag = min(vlag, 0);
 	}
 	se->vlag = vlag;
+	se->vlag_seq = cfs_rq->idle_seq;
 
 	return avruntime - vlag != se->vruntime;
 }
 
+static __always_inline
+void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
+{
+	struct sched_entity *se = &p->se;
+
+	WARN_ON_ONCE(se->on_rq);
+
+	if (unlikely(se->vlag == 0))
+		return;
+
+	/* Lag of migrating task is handled during migration */
+	if (flags & ENQUEUE_MIGRATED)
+		return;
+
+	/* CPU has been idle in between so the lag has been removed */
+	if (se->vlag_seq != cfs_rq->idle_seq) {
+		se->vlag = 0;
+		return;
+	}
+}
+
 /*
  * Entity is eligible once it received less service than it ought to have,
  * eg. lag >= 0.
@@ -8228,7 +8250,7 @@ static void
 enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 {
 	int rq_h_nr_queued = rq->cfs.h_nr_queued;
-	int task_new = !(flags & ENQUEUE_WAKEUP);
+	int task_wake = flags & ENQUEUE_WAKEUP;
 	struct sched_entity *se = &p->se;
 	struct cfs_rq *cfs_rq = &rq->cfs;
 	unsigned long weight;
@@ -8258,7 +8280,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	}
 
 	/* Wakeup of delayed tasks must be handled above. */
-	WARN_ON_ONCE(!task_new && se->sched_delayed);
+	WARN_ON_ONCE(task_wake && se->sched_delayed);
 
 	/*
 	 * If in_iowait is set, the code below may not trigger any cpufreq
@@ -8268,6 +8290,9 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	if (p->in_iowait)
 		cpufreq_update_util(rq, SCHED_CPUFREQ_IOWAIT);
 
+	if (task_wake)
+		clear_entity_local_lag(cfs_rq, p, flags);
+
 	curr = (cfs_rq->curr == se);
 	/*
 	 * This can actually happen with CFS_BANDWIDTH, a task can be throttled
@@ -8306,7 +8331,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	 * into account, but that is not straightforward to implement,
 	 * and the following generally works well enough in practice.
 	 */
-	if (!task_new)
+	if (task_wake)
 		check_update_overutilized_status(rq);
 
 	assert_list_leaf_cfs_rq(rq);
@@ -8412,6 +8437,9 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
 
 	sub_nr_running(rq, 1);
 
+	if (!rq->nr_running)
+		WRITE_ONCE(cfs_rq->idle_seq, cfs_rq->idle_seq + 1);
+
 	/* balance early to pull high priority tasks */
 	if (unlikely(!was_sched_idle && sched_idle_rq(rq)))
 		rq->next_balance = jiffies;
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c6337416d03d..7a44f208be4d 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -696,6 +696,7 @@ struct cfs_rq {
 	u64			sum_weight;
 	u64			zero_vruntime;
 	unsigned int		sum_shift;
+	u32			idle_seq;
 
 #ifdef CONFIG_SCHED_CORE
 	unsigned int		forceidle_seq;
-- 
2.53.0

