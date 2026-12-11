Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998298;
	b=lxftd3L2TXIDMSowNc+CsqY3f9lBKO091ie+eYLUu7tbreh6Sz4p9/wNu45nggz34S8c
	 4hiVGM0Lku8b+EYa008idysORfvaFx87rrU9deQzIVkeBV/sdT5jE+7Ka2KgbsmDXGGcE
	 cC6JhYqc6ZB6xtihcwf6ybAPoXw8XWQPsxhiVrILwwa8C6jeNfDvD+HXUOAwH4AY/l+1h
	 dwyeNrz5MRF1dN3Qh9PfmzXPAJ8q6YVwHJIwgB+JX0C+GItdvtUdtMDkJE9z873IApPoW
	 JpsCEL/I3B7J1FkWE4/fSmTDy6FXid7w9WbTMSLmdeNfyCHIhe6a163Q73JWd47iSqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lVpX7txGL7j/vz9WaZzhiUzkZXBp1eQcfNhte5kDo6o=;
	b=g1BR3Vvb0MfKtVE9bulrh3x6o8kuoKh8jmHMwBDcVEkzdsfgO2ImnoSZaAeIdrQXrt6j
	 PG7Ah4LyybaurGBlVoMSn5b/qrxYhteImPDget1UDY6jVhEkAByhhoQIOFSssvuSlCQQT
	 dqMbmkRXBSwmcDDMmb7p5NZmqMHUBqhvk7dV0xdqcJgWeXDLxi1fCo7hTk9bqcz5JUx+c
	 n7dN0oK9h1bK2I9PNxrY/JJcZC+iZPashc8e0jKYjj1/aMzezH4EGa+yhW+VGEoX7fV86
	 36QZPggPLHV1K5rnHcmBmaGouke5G+/5DPXbH+MQp/DMfyg6dy7KYy1JHKRZlGammdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KvHxBqOR;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B93606A6A3
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B93606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KvHxBqOR
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491846221ffso560548f8f.3
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998296; x=1797603096; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVpX7txGL7j/vz9WaZzhiUzkZXBp1eQcfNhte5kDo6o=;
        b=KvHxBqOR8H6hNuJs+La9fIj0zDvjMVsWwh7rqESNxPWy9GVVydHGR4iugvjo+qTdqU
         k+Vl3y7tRRvTJqsRLC7EWnCwxAZq3WI3+0TvXAsMuAH17+DFp1qTASDeZqkmqLBzdZHY
         VkhjDFvh0n1qfb5/xAQaoiz4kod8Z/RDhoPv/iWXHhYZKgl00//z7svzhBFAoDQ7HIqH
         P+KZdDcHAWibgIRILCDQueY5pJXnSuqa4qO8DmPHsUphuu9eqwLcH4xkamyICRFGSssO
         HH82c4cClVNiz2h2cuA+IULhvSnEUwc77OKaph2k/VtP/XrLaZEoj0hnc4s86Etel1LB
         dn3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998296; x=1797603096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lVpX7txGL7j/vz9WaZzhiUzkZXBp1eQcfNhte5kDo6o=;
        b=ZUygLNTg0lyIK0w9Ft1plmpF5lHcN2RALSPZOQht7SN2EQPlD2NC4sm3OYd0Z1YbSU
         o73oLrHGc27VE0Yl0nUhJu2pZQxpSxrYv/Oa0p67hn2dgp5x74x9mXDY1fppILV7khkL
         1+ESlfmm2r/kQWNUahi7PFW1pvqJwAcj3CmrZhU+qNkAst+hTqoG+6QIz3oQdPwMB53n
         Jtvs8Aji0dLAyypj+HRverySihdgadpngVXoL/X5gjIubL0nInjtLLTTxq0TwqdQg57x
         OfaAux7abrChxleVOY5lNPDniYQ+Nvf35H+yW/QyYv31KP/H5MYzQ2/fbVYCUuVOhhr/
         FJIw==
X-Forwarded-Encrypted: i=1; AL+hErFMcwlxQC6Vq5UWAuTsP39pCMyZM0YgoX77BHJlQk1rwhuBk2GrUOzjCn2BmgWsoZYqjFrLKC6BggI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFG+J1swbccsFtf9hECFw6ajm8Vxk6DJB36F3QC/E6ogT+JCKgz
	gC55d0VggnbbgsVCO3qGK+FwvRM0IkEsKTui4A5Ig+g0tg2BWFtsNCVVCmg9dSaRCQs=
X-Gm-Gg: AZFdTZdnMvYeU6BrPzHjlP4Moy3tzfMtyXigrmkYyYB+y2ZSSvfbczXuwSjJPiXaBIg
	0d9qB+AQ33QRap7+o8cphUNDYr/4+bBTapv4sXVlDVJhAETiYqHFDVC4RQrM2GZ0g7w8dH7m+yD
	sDeSKeHF4JzQeoSD3gotAhoORCAHOmu/fIxWTDx6JhH6lxmHT7cKxR0ceWJjov/fRqRWxUdirfR
	CCrdvjZLudSi2/9BP8zOM3/HhUpnG6GDPxhElNGuOyyeSuQOTdJNKZugWmoGk+CttwljXAqC6vv
	SVYFlciUd3lVmDsswtoQi8wbfUQ5Z5EPWQQG58P3xSGYe01O2p4A0f43I7NfNTKyuqolJClBD++
	786Vndzs+dY0lTC3OAGbkOOO6mT8XA0kT0NnwM7XZoBurrIEm4NrbglDCsBsvMFMkrJKey0Pkj+
	BiXiDlI60hKjuRAM2vmC5Sgy7FkWQNGqmXd/1Hwet+u5/unWd48+q05glQWpVNiC59FIsg4B24w
	DlgE41fhCV02GI6CQ2VtC4nejOYZpwcWht1tNpFA6dOShiPmpRBXJZ4B6UuLQvu1TRNotNLW/w6
	vJPmr9EqTMWpyncTl8WvZ97K021I48XFuLy71NwyGUYTgjVM/nUZXcouiKxMJp8QMrU=
X-Received: by 2002:a5d:5f50:0:b0:4e4:3cc1:d565 with SMTP id ffacd0b85a97d-4e43cc1d5f9mr1263708f8f.15.1796998295933;
        Fri, 11 Dec 2026 06:11:35 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:35 -0800 (PST)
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
Subject: [PATCH 08/20 v4] sched/fair: Prepare select_task_rq_fair() to be called for new cases
Date: Fri, 11 Dec 2026 15:11:06 +0100
Message-ID: <20261211141119.1442608-9-vincent.guittot@linaro.org>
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

Update select_task_rq_fair() to be called outside of the 3 current cases:
- wake up
- exec
- fork

We want to select a rq in some new cases like pushing a runnable task on a
better CPU than the local one. In such case, it's not a wakeup , nor an
exec nor a fork. We ensure to not disturb these cases but still go through
EAS and fast-path.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 75 +++++++++++++++++++++++++++++----------------
 1 file changed, 48 insertions(+), 27 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 4021ff44a1be..3d34a708a22c 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -6212,6 +6212,18 @@ static void sync_entity_load_avg(struct sched_entity *se)
 	__update_load_avg_blocked_se(last_update_time, se);
 }
 
+/*
+ * Synchronize task load avg of dequeued entity without locking
+ * the previous rq.
+ */
+static void sync_task_load_avg(struct task_struct *p)
+{
+	if (task_on_rq_queued(p))
+		return;
+
+	sync_entity_load_avg(&p->se);
+}
+
 /*
  * Task first catches up with cfs_rq, and then subtract
  * itself from the cfs_rq (task must be off the queue now).
@@ -8854,7 +8866,7 @@ static inline int sched_balance_find_dst_cpu(struct sched_domain *sd, struct tas
 	 * prev_cpu's last_update_time.
 	 */
 	if (!(sd_flag & SD_BALANCE_FORK))
-		sync_entity_load_avg(&p->se);
+		sync_task_load_avg(p);
 
 	while (sd) {
 		struct sched_group *group;
@@ -9367,7 +9379,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
 	 * that the task fits with CPU's capacity.
 	 */
 	if (sched_asym_cpucap_active()) {
-		sync_entity_load_avg(&p->se);
+		sync_task_load_avg(p);
 		task_util = task_util_est(p);
 		util_min = uclamp_eff_value(p, UCLAMP_MIN);
 		util_max = uclamp_eff_value(p, UCLAMP_MAX);
@@ -9961,7 +9973,7 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 
 	target = prev_cpu;
 
-	sync_entity_load_avg(&p->se);
+	sync_task_load_avg(p);
 	if (!task_util_est(p) && p_util_min == 0)
 		return target;
 
@@ -10109,46 +10121,55 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 }
 
 /*
- * select_task_rq_fair: Select target runqueue for the waking task in domains
- * that have the relevant SD flag set. In practice, this is SD_BALANCE_WAKE,
- * SD_BALANCE_FORK, or SD_BALANCE_EXEC.
+ * select_task_rq_fair: Select a target runqueue for the task.
+ * There are 2 ways to select the target runqueue:
+ * - The fast path which only looks for an idle CPU in the LLC or the smallest
+ *   asymmetric domain (i.e. the lowest domain with all compute capacities).
+ * - The slow path which looks for the idlest CPU in the highest domain with
+ *   the relevant SD flag set.
  *
- * Balances load by selecting the idlest CPU in the idlest group, or under
- * certain conditions an idle sibling CPU if the domain has SD_WAKE_AFFINE set.
+ * In practice, WF_EXEC and WF_FORK uses the slow path whereas WF_TTWU and no
+ * flag (Push) uses the fast path.
  *
- * Returns the target CPU number.
  */
 static int
-select_task_rq_fair(struct task_struct *p, int prev_cpu, int wake_flags)
+select_task_rq_fair(struct task_struct *p, int prev_cpu, int select_flags)
 {
-	int sync = (wake_flags & WF_SYNC) && !(current->flags & PF_EXITING);
+	int sync = (select_flags & WF_SYNC) && !(current->flags & PF_EXITING);
+	int want_sibling = !(select_flags & (WF_EXEC | WF_FORK));
+	int new_cpu, cpu = smp_processor_id();
 	struct sched_domain *tmp, *sd = NULL;
-	int cpu = smp_processor_id();
-	int new_cpu = prev_cpu;
-	int want_affine = 0;
 	/* SD_flags and WF_flags share the first nibble */
-	int sd_flag = wake_flags & 0xF;
+	int sd_flag = select_flags & 0xF;
+	int want_affine = 0;
 
 	/*
-	 * required for stable ->cpus_allowed
+	 * Required for stable ->cpus_allowed
 	 */
 	lockdep_assert_held(&p->pi_lock);
-	if (wake_flags & WF_TTWU) {
+
+	if (select_flags & WF_TTWU) {
 		record_wakee(p);
 
-		if ((wake_flags & WF_CURRENT_CPU) &&
+		if ((select_flags & WF_CURRENT_CPU) &&
 		    cpumask_test_cpu(cpu, p->cpus_ptr))
 			return cpu;
+	}
 
-		if (!is_rd_overutilized(rcu_dereference_root_domain(this_rq()->rd))) {
-			new_cpu = find_energy_efficient_cpu(p, prev_cpu);
-			if (new_cpu >= 0)
-				return new_cpu;
-			new_cpu = prev_cpu;
-		}
+	/*
+	 * We don't want EAS to be called for exec or fork but it should be
+	 * called for any other case such as wake up or push callback.
+	 */
+	if (!is_rd_overutilized(rcu_dereference_root_domain(this_rq()->rd)) && want_sibling) {
+		new_cpu = find_energy_efficient_cpu(p, prev_cpu);
+		if (new_cpu >= 0)
+			return new_cpu;
+	}
 
+	if (select_flags & WF_TTWU)
 		want_affine = !wake_wide(p) && cpumask_test_cpu(cpu, p->cpus_ptr);
-	}
+
+	new_cpu = prev_cpu;
 
 	for_each_domain(cpu, tmp) {
 		/*
@@ -10182,8 +10203,8 @@ select_task_rq_fair(struct task_struct *p, int prev_cpu, int wake_flags)
 	}
 
 	/* Fast path */
-	if (wake_flags & WF_TTWU)
-		return select_idle_sibling(p, prev_cpu, new_cpu);
+	if (want_sibling)
+		new_cpu = select_idle_sibling(p, prev_cpu, new_cpu);
 
 	return new_cpu;
 }
-- 
2.53.0

