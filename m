Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998310;
	b=FlQ3lC3h0Tc0ECoK6NSljRIkMHTcf8zFft5SM+gwLVDu0q5zEkyHrWXkjiInqrUzNQXG
	 ihAR6SotaOmv2vg/1JI/ocfS31ZR2ii6iW2MfCPnvQz6412NvZtQtfUK63uqoJgSxluE4
	 24qKPTRRREFrgP3Q4bUIgI/AhuBSZeGNG+C2BllClSnqFC64RuaNdYADvJQ94Le7ItBgl
	 epCt6ZVEXxdJGVV9gkB8eEk9FnxqHntsZ20yc1a3nzgBTeCCj5e3kiDlZmshZ3Q5Tqb/d
	 xixu22lUWHIhFsTaIXlvKntpqq+1098NTRZBkFIiq87KLwLlv/2vbNRFI8ljX5dzR1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I8Rw3oYl09llm4XOblWN0V2vB3y0cCOVfWHWBH0dKO0=;
	b=WP99Xi77nUJyk1qTre5A76753SSgs3hLIsbialY3KEu8oig2RI8aylL50HInCuM31YFE
	 DW+FdJO+sD0vdTm0u9H0fPpSTltfBVokACtnBDXTfmV4vmoprHiq8YHD8cSbXCWSXRv9v
	 80nGvAvBOogNDziNYMlpbeMbr2FkGgKrh1BbNwZc6nJK0u9lCXWRWu+D6QV0G2uKC5CcJ
	 FK28Z/L1S/m2xCkeRMf06Raw/Be3vhZjZilWrqSYwo1FX1FDpX6AUhOITZwQiKWzUQ2Sm
	 jrfb+/je8I9sa8QQFu/QcFblQXT9vAjlIgEPnf9bgBqesszKTFA+YP2Y/uViRA805AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bYXIam3d;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085A8606A6B8
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 085A8606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bYXIam3d
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so512996f8f.2
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998308; x=1797603108; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8Rw3oYl09llm4XOblWN0V2vB3y0cCOVfWHWBH0dKO0=;
        b=bYXIam3dubgIE/infVlsFNqW46Sqle8WncwtqNU8pir2c47QmaeiuntYAcadiKcsRz
         yZ2DnnlilGODveRwW7iwOaalVfWbf5jMWl782FrRry6BySn5KXnfCnfLtqTJHOXg9czU
         DhsVDPW7pof7MP1xwLh8m2txQ7i1Jm67yz0caoX1crJBXI3ItrqI26dtewuTTa4NPZMm
         4J9dYr0577W3UPIAyQ7G+A/LF5B4NKIb88I88D11TXqy5PaFPqfFqnvSezBgZEqx9hAL
         XGEs8oue/OREJbEZwc9lMnDK3fOijCWND+tk0yO9cgSUhl8eQHoseWniEK3htQHK/ZsF
         mfKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998308; x=1797603108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I8Rw3oYl09llm4XOblWN0V2vB3y0cCOVfWHWBH0dKO0=;
        b=x3ItP0WOVipSKXgLXcqBfaGvDAWomRTacU1Pfc6bMzMtR7XaY2ATnJvBXAgvKmj1Cg
         6KzdQpz83SL/DTacM3CJqDPp7GbwWlfiNZWYc9xq8fM8E5AZbD7t7L+lZvb6VOH76pTr
         rvjLHL8qRLkvrcujNgIPTlhzpT1XlZaWCxtdx7lff4IhkDp5E1uTDCeCC1slA1ohL40E
         SvABHYJdOZX2w/dT1zg0/4SGZI7xoFwUoGm6bUGilkiB+HHFUFuIO8YeMCkJpmOBCKHt
         wft2tHDADOittqjXbJNSCulGxZ2a2qOPpWx3F/6odOfzZohf9aVQE7pnQbWcVm/72oT8
         78fA==
X-Forwarded-Encrypted: i=1; AL+hErFoCSnK/OnjZnIRzCic0u3xxgTjfHQ0uJpkImM4Z4McMkeREG62C94iimaveIRC5MhPrZ/oUhgUYKY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHtjQCH0NTtqwiZTACnqgPnoN0tS9Xzxrs5WbgvnX2qZkFTmgmg
	CpgagkxyjCHfDsxlJNj9oviVdaO/4iLijhBRWO7L5QH/1GDfidrzgGJ5OLNNC8jtB3pZuWhBBN8
	k/ZeX
X-Gm-Gg: AZFdTZd0CXdRHis3zGHzCCAK3n9NEz50inqm7uD3JcX7GSyO/ChHYMtLrZi0Aute0Hs
	UiBQTJPHkZUlsWpwtZvgFDSIHJCOFAjU35HuKwlKg6FpI5IyehDYlVsbSG/puOYMo03Pp2w9qg1
	ySRHbAzPqNlwRrtovUUqEdkLxLPKz271yEDYlWSgm0SZes/U8Ug5QnHAaw0uCztSYFAsgE9jMRz
	a7zw7swSxuW/NNJnZWs7NGZGt0rCRT3OfprM4jjwCHIXhlkFEy8RllzfHoMmg6DkIUwY+mYvKfy
	rlFQS04/a5tCbURSwYxIt2BdmfJBn8MYEuFyKbCOQz6OWKX+MS7N75Ba9dU5EpF0FXFro+p0gRo
	d0bOm4d4M82TNBinghL6PQWt+D3E7OIIxGfi1APZUtr1v/O2uvXIcmyb9oLWibnrmZTsVERIytT
	2CoXJe6BCzc+GkUZ4xFWlqi3Q7KSt6wphojii64mEcICUE/UgY2MpfeKCI3plG2eIQh7RwI9Jh3
	AOKvJEeEOdqfTK+By7ZT9Yzj10hIuP3OL7cZG+oHAon9REL7uKqUbQwcWpLYoTluuxafF4o4FWh
	wcng8DzMLYLU7zGDFPb8DFZmggOJ3r5egyQukAFI70Liu1OIaYtXShIy0Eg8AhRzEEA=
X-Received: by 2002:a05:6000:2b85:b0:4a7:73d5:703a with SMTP id ffacd0b85a97d-4e33d264fa3mr3642187f8f.23.1796998308447;
        Fri, 11 Dec 2026 06:11:48 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:46 -0800 (PST)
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
Subject: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for fair
Date: Fri, 11 Dec 2026 15:11:13 +0100
Message-ID: <20261211141119.1442608-16-vincent.guittot@linaro.org>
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

When a task is alone on the CPU, it stays on CPU and can't be pushed to
a better CPU. In this special case, we use the tick to check and push
the running task on a better CPU.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 77 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 75 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 312594284855..9599645b8cb5 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10284,6 +10284,77 @@ static inline void fair_queue_push_tasks(struct rq *rq)
 	queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push_tasks);
 }
 
+static int active_load_balance_cpu_stop(void *data);
+
+/*
+ * See if the alone task running on the CPU should migrate on a better than
+ * the local one.
+ */
+static inline bool tick_push_task(struct task_struct *p, struct rq *rq, struct rq_flags *rf)
+	__must_hold(__rq_lockp(rq))
+{
+	int new_cpu, cpu = cpu_of(rq);
+
+	if (!sched_feat(PUSH_FAIR))
+		return false;
+
+	if (!rf)
+		return false;
+
+	if (WARN_ON(!p))
+		return false;
+
+	if (WARN_ON(!task_current_donor(rq, p)))
+		return false;
+
+	if (p->nr_cpus_allowed <= 1)
+		return false;
+
+	if (is_migration_disabled(p))
+		return false;
+
+	/* If there are several tasks, wait for being put back */
+	if ((rq->nr_running - cfs_h_nr_delayed(rq)) != 1)
+		return false;
+
+	if (!fair_check_pushable_task(rq, p))
+		return false;
+
+	if (!raw_spin_trylock(&p->pi_lock))
+		return false;
+
+	new_cpu = select_task_rq_fair(p, cpu, 0);
+
+	raw_spin_unlock(&p->pi_lock);
+
+	if (new_cpu == cpu)
+		return false;
+
+	/*
+	 * ->active_balance synchronizes accesses to
+	 * ->active_balance_work.  Once set, it's cleared
+	 * only after active load balance is finished.
+	 */
+	if (!rq->active_balance) {
+		rq->active_balance = 1;
+		rq->push_cpu = new_cpu;
+	} else {
+		return false;
+	}
+
+	preempt_disable();
+	rq_unpin_lock(rq, rf);
+	raw_spin_rq_unlock(rq);
+	stop_one_cpu_nowait(cpu,
+			    active_load_balance_cpu_stop, rq,
+			    &rq->active_balance_work);
+	preempt_enable();
+	raw_spin_rq_lock(rq);
+	rq_repin_lock(rq, rf);
+
+	return true;
+}
+
 /*
  * select_task_rq_fair: Select a target runqueue for the task.
  * There are 2 ways to select the target runqueue:
@@ -15764,8 +15835,10 @@ static void task_tick_fair(struct rq *rq, struct task_struct *curr, struct rq_fl
 	task_tick_numa(rq, curr);
 	task_tick_cache(rq, curr);
 
-	update_misfit_status(curr, rq);
-	check_update_overutilized_status(task_rq(curr));
+	if (!tick_push_task(curr, rq, rf)) {
+		update_misfit_status(curr, rq);
+		check_update_overutilized_status(task_rq(curr));
+	}
 }
 
 /*
-- 
2.53.0

