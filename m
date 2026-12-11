Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998296;
	b=EL5opXyhSm+DG+Vx7vRM5bx0EjjKmxP/DkRaB8WE9MBi2tmdRrQhOZOSS0fqPUcIiUUA
	 Zl0epANtmMh115Fq+GHX2O4WTpUJv7VGq77ttqb625mM8cguN3o8nLopJukqnb7R1fkW+
	 qoFA+9I5wqkO+UlKvenh67gnCsoQTJrwab9Lgf7RvppQvcB1K0IBtCS0Mmfr1EQ/pi5TD
	 UwOJIUjJ2g6zYM92P4qU0Mm41iza6iURvo5VtTT5pvhQMxRDjJs3ij8HFx6vLb78oxng0
	 PyiWYqYbOe1jD9IlwpxSoFPnDza37yQHmvUSFzCIienxzVFghgn7M2JIhdWLjW4I9ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Ob9tiNblT84qfFD4TaxFNsFzy0mFLJ6kUP8ZlW8I2Q=;
	b=E8LjW5vdQ9qA4HeS5mOHLArXYqIrt9Cs2MidsGVN0JQ25XPkH6XNr0csCyev40OId/+F
	 xEEmbr6esoakFeSmBvubOK319ZS9/FkLim/4KHP9aagGRea+uXqXB6RLPSlYSaV6qikMf
	 K+jRmyjVQUZpKRzDZTi/vPJ6EFn98UY/08DaRWjtCMiNPoapGZ7O1pYLwbRvzbZ3Do35o
	 oO4/sqI7gjBvUiL4okrxm4BHIOA/fJSTtzQTeaJIXZ79UUZOt37oD1v39/8VI9p5i1bq7
	 Co5Y6KcRxWDWoE1/PwAefB8IhaOozyUmW4183N7dtDqw2j1DjmhQYTx+kRysNX+rDgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WQpicCx9;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C90760A2603
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C90760A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WQpicCx9
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a9be758734so457623f8f.1
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998294; x=1797603094; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Ob9tiNblT84qfFD4TaxFNsFzy0mFLJ6kUP8ZlW8I2Q=;
        b=WQpicCx9TU8IyB1g2iNqGA+ikaDH1leynAoJKYooIkNt+IfeEXXk/FPOstqhwWc9/+
         lCpzEDNk6W8AGGwy17w+FOJeGl+Rlwc8bX+JqS29N8MAmZ9fN3QkHmiYPpVf8DPs+oqO
         SpMTw4Td3VR4T8EIngurrl7j9KAOuEbvs6UEoAAdD0k9Pfb5F3CutClagBnM+yIaNG3o
         h6PTfI/05hWnKGXBQBfwaZ/oDxTmYgaFatR+D+pNzKZtgtKTvVCrskGOT3WXzvpaZpqy
         qW1vmov2lbmP546rxAkbxYKO/raUl2QY+2SAhir2jVMrGxXksyjiU+c1mHhVYJIugoA6
         TbuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998294; x=1797603094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Ob9tiNblT84qfFD4TaxFNsFzy0mFLJ6kUP8ZlW8I2Q=;
        b=LQxCprfALt7BQsf4X22yNMUFhocjiWM3e1POq5aspkVw6zLT1sbeNDsMl/0tSopT1r
         sYS6ouLk2dHiJLv/GObyfzZkMERqIEbSY8giFwxSo41XsI3INvZPNl3BJsYQFSAt93OK
         cmlLWObW8CZuG5r+ElZMVp7ODFarR/sU/5nwcLO2vKBW3xZP28RUM+NdvxffC66RSq1W
         BVFGDbKGCwQCSwAXFIuoeqkoUmoe2aT4aGbDu+X5aP4v70Ktj0hUTP7icl7uYF0sdlS1
         umMJV2KPUgQzHvWXbnPy4n8/QsFUyFD2FyzskpdA/4nhUzTfubJZ7YEUlH58QGJttKHr
         6YOA==
X-Forwarded-Encrypted: i=1; AL+hErF76Z2tlsYYPnouj0VTp8pZVraX6m31PYzI21BS5iJ17a3GvIho0vwpx9qS9PTuQOT1FEBbBy6eLLc=@lists.linux.dev
X-Gm-Message-State: AB4q+uF0kHzY006HggS9uNHRdxiteW14ntNToMT47gkUgDIyHsNgEzdD
	IrJzMFhWZhRa4KqGWdNwooHMPqdX8fAToR/USuOtOvJgqDsPqy2kM2hNYyn2WWlVD9c=
X-Gm-Gg: AZFdTZdK5WyvC8CEWgRpSmL9d+hfdgsHeIwUEyRdGc4jWg2NL2LFdiLne4a5l8Epdi4
	W2n5BuTtm41yZ90ismTwSWZRX7uXF7j/I5DOkDGYNmyOsLBT2fkTCsuGjsI6RVoqKqF9PvRJTQ1
	btp/3kjyGdGQ9ofXuezwNidaZSy7FVwJrk9e3g3n+SyRbTHi7K/w4CTndRDJezZ8a7FQKYhruzI
	iIF54g+WtJ23BAASbwem2+vmyPmpg2T4yXM7OjxKRTAPEsdHDV4RFFNlx7otYrNOsxBA1wgiwuh
	kPF4sM/zZovzrc9OQJb1zLxQJBmqm3lBbB+s5zBvh2CiUGJj8DuelRpD+kvKKAZYDC71bhMRceS
	3gcq4ImbPmknnV6OD8qLDf732wQ1LmKZfDeFCIdfha4bV6mNXvXwe12qvaIDMX8AI69RZPushRH
	ZF6rPDwuhbD67L2bi7Ga592pzn4Z+dgRFx9y79ebDwxnKY6zplX+e0+WSNJi/QCf6rVQPoAwJGg
	xXcmNFI2WCBMGfTquMOM3bF4AowCVgqEBYPNQnm7cJRqtobWWi8XVD0mdETcNy1loHenBrjIEhd
	GJ6S1yyZVqtEcCZbN3H6IxP1847tkqGFtBQ0LPzixRpD+mc=
X-Received: by 2002:a05:6000:2212:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4e33dc028bbmr4460371f8f.45.1796998293685;
        Fri, 11 Dec 2026 06:11:33 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:33 -0800 (PST)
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
Subject: [PATCH 06/20 v4] sched/eevdf: Add per cpu cached min_slice
Date: Fri, 11 Dec 2026 15:11:04 +0100
Message-ID: <20261211141119.1442608-7-vincent.guittot@linaro.org>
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

In order to use min_slice during CPU selection, update a cached value when
needed after en/dequeuing a new task. This cached value includes current
task.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
---
 kernel/sched/core.c  |  1 +
 kernel/sched/fair.c  | 28 ++++++++++++++++++++++++++++
 kernel/sched/sched.h |  1 +
 3 files changed, 30 insertions(+)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4d6353082339..4277091f62e0 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -9115,6 +9115,7 @@ void __init sched_init(void)
 		RCU_INIT_POINTER(rq->sd, NULL);
 		RCU_INIT_POINTER(rq->rd, NULL);
 		rq->cpu_capacity = SCHED_CAPACITY_SCALE;
+		rq->min_slice = 0;
 		rq->balance_callback = &balance_push_callback;
 		rq->active_balance = 0;
 		rq->next_balance = jiffies;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index be48bca84081..37c7e3492263 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1079,6 +1079,30 @@ RB_DECLARE_CALLBACKS(static, min_vruntime_cb,
 		     RB_AUG(slice, min_slice, min),
 		     RB_AUG(slice, max_slice, max));
 
+/*
+ * Entity's slice is in the range [100us:100ms].
+ */
+static unsigned long get_rq_min_slice(struct rq *rq)
+{
+	return READ_ONCE(rq->min_slice);
+}
+
+static void __update_rq_min_slice(struct rq *rq)
+{
+	unsigned long min = cfs_rq_min_slice(&rq->cfs);
+
+	/*
+	 * When there is no task enqueued, we check idleness instead of slice.
+	 * Reset min_slice so the rq will be selected because its idlenes and
+	 * not because of slice comparison.
+	 */
+	if (min == ULONG_MAX)
+		min = 0;
+
+	if (min != get_rq_min_slice(rq))
+		WRITE_ONCE(rq->min_slice, min);
+}
+
 /*
  * Enqueue an entity into the rb-tree:
  */
@@ -8341,6 +8365,8 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 		__enqueue_entity(cfs_rq, se);
 	}
 
+	__update_rq_min_slice(rq);
+
 	if (!rq_h_nr_queued && rq->cfs.h_nr_queued)
 		dl_server_start(&rq->fair_server);
 
@@ -8465,6 +8491,8 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
 	if (se != cfs_rq->curr)
 		__dequeue_entity(cfs_rq, se);
 
+	__update_rq_min_slice(rq);
+
 	sub_nr_running(rq, 1);
 
 	if (!rq->nr_running)
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 7a44f208be4d..9258443864de 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -1212,6 +1212,7 @@ struct rq {
 #endif
 	unsigned int		ttwu_pending;
 	unsigned long		cpu_capacity;
+	unsigned long		min_slice;
 #ifdef CONFIG_SCHED_PROXY_EXEC
 	struct task_struct __rcu	*donor;  /* Scheduling context */
 	struct task_struct __rcu	*curr;   /* Execution context */
-- 
2.53.0

