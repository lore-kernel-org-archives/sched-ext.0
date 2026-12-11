Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998304;
	b=x0MKIKDUPQha1WpI3GGheCXYHYmyGkNZy3Lj0DlAqUIVaXbtkVeUo7mfbZliFqt9MByD
	 D5N0P2Hg459gE7EuHle+WAw4PNIxPYlN4ZYBptYIpi/yXndKezH+EmImIZr/vh7rWZPRB
	 4aoGYTOx4vmWwzGoC2kFfX4ciRE7i3w4+unSaEOlnDLr1oyFVmKkTOfiO/zY7bBfCiygM
	 jKtoPftCveiVkIjzMoMFYP4uNBT8vbIofcoGJNrwiluKOnmQT2votiqhkekfFhP1YzdA/
	 AWG7kElLCh7QXpLdNPpYHDskcCMRDhjuMhUVM28NbYzz+CIuYepu0VPtlvMx4F0YYtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zyZHVpnRliAOSO3nflFI8g8otG5e3Fhwkh0giHGVv5c=;
	b=0OBEbkkR1NxpAwkLlcy2JOfLD9S2HMHKyrE3r+ircHq2SUCS9f04UVAzEdhJOQwdXlKB
	 e5zFWnH3roFiukHt+OxCymufXzKyMRssGL/5dabJFhlmui7kATA+Zio1ldD+/l95NVTng
	 H5+AjOOJ6A3xDFstdW5MxBvAZQU1ek5Y//pTnsFU041m988cRstrvuWd8fdHAuPdsWvEI
	 6v0rLIsNbBbpPWVf0TnHqQeKSmey/9N3IAgYr8mR6sveLsUoiS+CUiacxEa+GMV4nUyH2
	 77+D0bvu70+p1ZfEx0y3vCpPKs1rlDeIkkspVKe9h0gRkqWOAf+C++D4osLDjx8DOrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vbjmJj3G;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B70060A260E
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 14:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B70060A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vbjmJj3G
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so682372f8f.3
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 06:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998303; x=1797603103; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyZHVpnRliAOSO3nflFI8g8otG5e3Fhwkh0giHGVv5c=;
        b=vbjmJj3G6bkiFwOqmp+rx62J1GAltorirG3zogvGdYLTxspfkgv/wQ0AsxMrkHWEU0
         8XK6NghTjwa6Rkwg7ohE8jit6zV+vGm2bUbftJNUgVO6rn6p93lOiwI1FwvrT2cDmPVD
         36tH5xhEZ5vWXdxnZQYvGkaK02r+Qdy0mObKR9k1KJbbKxusVl8BmPZA08H18HhdDHMr
         zCeP7BbDomrVjBLJBOvQ+h1dET9r9Sq7I5ET5DqoCG5rFFI3L/0VuctXKJ0k5T/i4uj5
         0TB0iFGI7myGvcZBtpwDO+afkQhgh0kdQg6t5gEWNGIprNhBOd36fzPidqg2Y+sOUC0v
         Nu1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998303; x=1797603103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zyZHVpnRliAOSO3nflFI8g8otG5e3Fhwkh0giHGVv5c=;
        b=2RZGLG7cP/OHcGjpwgJTOfeEjvp5BNWB22OAB9y1HsIMToohqSXyQdHJQfmFLuQ1Tz
         +v/V7UckBIFYMqQNdg7n/+lj140dxLdMEp9xwOWY4kqltBTRoEDKDwee7E5pus/7wnWS
         qjPV5qRIDLCSKZqYOUefleqQBeTd4E1Or6HiV0kuy+nHf9R9B7jhcURjvjsL8mge5qiP
         Yj6TBvYN9rZ0wzq6IfJIGj5OeV6u3025zSIfzK5IfdS2CpoTsDLwvFZu82baAop4kG9F
         MMrGjnI/GOXLMvBCQR4r6Cm0bsc2bNc3pqOBH9hpIKWZt6vvVlLW5px9mbB9c8eoHR2Z
         wtwg==
X-Forwarded-Encrypted: i=1; AL+hErHT8GR0SnjsJaEsIw87B3lMjzQjB6f93AleEjCvHL7EnqcUSH9k7QNO838KJf2wttAIXV2PgbVFIeI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFzHizkXoSlRBHGqN3WKiId/xbae2tr/CzZBXsT9Qjh8dA2IZan
	wZx4m0tTcAaUAFkglOO8z/ko0N5BmWnu8JWsSkD/yO9mvuTIhhMPrxwZnY7Y2RGP4GY=
X-Gm-Gg: AZFdTZdunG44qvIs4P49Ap9hVBqLSJtJeEVouC2lr+ChaWV6CstEiAOy3GPj9dMC/oj
	NbwEywNue44UR6GpYerODtXDsysjZQsZqdO4Hzw73Ii30aEN7Y8em71/2+AqzOk2zHfdorkTZBu
	fVlt8D1qy5U0S1ZyW2souCN8p42bb5h5AEewaUvtmKT1Mcj0sRGLxCqm+ChOd/ZMos8eqQRph2s
	800jjoljDVY2C1hmW0zdIRpChTqinuGECbUmgiaimd7sxqouw+sMfVe4IY1/PmAz+fEUbuDDnni
	ZVMsOm8gyA60Bj/9ljVdD6HnTBkL/qSur66ySjVqwGw0IGYYWngT1gRdKRnksPTlZBRJV/HtgmK
	k9cHzkKsJHJddspyrQA0sDcIqC9MnESuo88RtkDkRhd1yFtbdh8B0VabSKVXAjkk8UYLi/rZ2Be
	6V6fHfX1g0U3PEyOknLAPE0owjcB8etuntlrd77c/DsO1fJw67YpCvvjzRNa64fgchXcaRGt7qz
	fQp5DA4GEWyMxDLAiVDPdZbrAL0uPH6Hmfsj/v+sLkMlfnSplsvmC9rI2ug24N2p0SbGIh+SJEU
	yIiZLcH5Hq3y0nI4vns2g2WanFH10vLQztGoT8axGlzvwg==
X-Received: by 2002:a05:6000:3102:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4e336c307b2mr4920372f8f.0.1796998302713;
        Fri, 11 Dec 2026 06:11:42 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:41 -0800 (PST)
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
Subject: [PATCH 12/20 v4] sched/fair: Optimize push task mechanism for fair
Date: Fri, 11 Dec 2026 15:11:10 +0100
Message-ID: <20261211141119.1442608-13-vincent.guittot@linaro.org>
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

Instead of always unlocking local rq in order to lock both task and rq
in a safe order, just try to lock the task. If the task is already locked
by something else its state is probably changing and the conditions used
to add it in the pushable list are probably not true anymore so skipping
the push sequence seems like a good choice.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/core.c  |  4 ++--
 kernel/sched/fair.c  | 43 +++++++++++++++++++++++--------------------
 kernel/sched/sched.h |  3 ---
 3 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 17f53d4a377d..4277091f62e0 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -2617,8 +2617,8 @@ static inline bool is_cpu_allowed(struct task_struct *p, int cpu)
  *
  * Returns (locked) new rq. Old rq's lock is released.
  */
-struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
-			    struct task_struct *p, int new_cpu)
+static struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
+				   struct task_struct *p, int new_cpu)
 	__must_hold(__rq_lockp(rq))
 {
 	lockdep_assert_rq_held(rq);
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3705712312dc..cd29f0dc9be1 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10187,40 +10187,43 @@ static void fair_push_task(struct rq *rq, struct task_struct *next_task)
 {
 	int prev_cpu, new_cpu;
 	struct rq_flags rf;
-	struct rq *cur_rq;
-
-	/* We might release rq lock */
-	get_task_struct(next_task);
+	struct rq *new_rq;
 
 	prev_cpu = rq->cpu;
 
 	/*
-	 * We need to release rq lock and take both task and rq w/o
-	 * triggering a deadlock.
+	 * The safe lock ordering for task and rq is task 1st then rq but we
+	 * already get the rq so just try to get task too. If task is already
+	 * locked, it is waiting for the rq's lock and it is about to change
+	 * task state so skipping the push sequence in order to speed up the
+	 * release of the lock is the best choice.
 	 */
-	raw_spin_rq_unlock(rq);
-
-	cur_rq = task_rq_lock(next_task, &rf);
-
-	/* Task already migrated */
-	if (cur_rq->cpu != prev_cpu)
-		goto skip_push;
+	if (!raw_spin_trylock(&next_task->pi_lock))
+		return;
 
 	new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
 
 	/* Task doesn't need to migrate */
 	if (new_cpu == prev_cpu)
-		goto skip_push;
+		goto no_push;
+
+	new_rq = cpu_rq(new_cpu);
 
-	update_rq_clock(cur_rq);
-	cur_rq = move_queued_task(cur_rq, &rf, next_task, new_cpu);
+	deactivate_task(rq, next_task, 0);
+	set_task_cpu(next_task, new_cpu);
+	raw_spin_rq_unlock(rq);
 
-skip_push:
-	task_rq_unlock(cur_rq, next_task, &rf);
+	rq_lock(new_rq, &rf);
+	WARN_ON_ONCE(task_cpu(next_task) != new_cpu);
+	activate_task(new_rq, next_task, 0);
+	wakeup_preempt(new_rq, next_task, 0);
+	rq_unlock(new_rq, &rf);
 
-	/* Restore rq state */
+	/* Restore rq lock state */
 	raw_spin_rq_lock(rq);
-	put_task_struct(next_task);
+
+no_push:
+	raw_spin_unlock(&next_task->pi_lock);
 }
 
 #define SCHED_NR_PUSH_BREAK 8
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index a4b03fb2a57c..9258443864de 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -4331,9 +4331,6 @@ void move_queued_task_locked(struct rq *src_rq, struct rq *dst_rq, struct task_s
 	wakeup_preempt(dst_rq, task, 0);
 }
 
-struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
-			    struct task_struct *p, int new_cpu);
-
 static inline
 bool task_is_pushable(struct rq *rq, struct task_struct *p, int cpu)
 {
-- 
2.53.0

