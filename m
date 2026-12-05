Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439882;
	b=DdqCG+/3vn8clbp/nt1EqusrTrs16Qdn+XjxdjPHWM30YbULciWMym77yzV5fesmU/h3
	 PPuTn2tkqQt6o53aHN+r7IvgS8fH/T407nFgDQbG486JqrHrBUbbFwf63VniVTnZx8thL
	 nmZeHUpRftXvHOVDkbIqfHfcigdWnc5a2VAwnHa8KWbCIMNKv78jHad0+sTwRPJ/EIJJX
	 kGA1i4K+o7iV5SYSkDs6Fe0dLnp/ZoCB8rzShTVzZmaegRDA5xAM8ZZkPz4zdrYB5pife
	 cZ1dO2a6RN8zlknvjicHtkzhOxAd++ZvI9k82PMDbumutJM64n+AkZBDLMvA7USENsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oLBJrdNg5EcjCLQMtu/6QeutXQwapkg1rPQfDdLbqh4=;
	b=r6tbF9zXErLlqbORum0YjjAcHoJxIt2mw7M7EcNdlpmvup53ofmXuF3GcuaaVIGlpNoR
	 5QD2s8N5IQb/TKFCIb0Xq/WeYzRy/2pGQlgrHFuhZf7SlQB5EjtC188g4goSnPeOmUwDS
	 +0F25+TSL0qnZR0jqYM3KQRVI1lWju1yUinSgvQy2kkCK2dMemkY/VdzfOqdezh7DS7sk
	 ZvzPW/6zH2zhbXO9GvI/byYU1zn0VkF4eRCSuUPze0QnZGAwnirWKKfWjJADjEMG+4PFK
	 jN+K0AmniziiB929G9Rajwv+uKTkR9IxA3VmVnNSv5VkP2YBdeAzBLs75+UM29PhCQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQkcV10a;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D64C606A32D
	for <sched-ext@lists.linux.dev>; Sat,  5 Dec 2026 03:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D64C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQkcV10a
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d60183f9so1977981c88.1
        for <sched-ext@lists.linux.dev>; Fri, 04 Dec 2026 19:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796439881; x=1797044681; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLBJrdNg5EcjCLQMtu/6QeutXQwapkg1rPQfDdLbqh4=;
        b=ZQkcV10aDd1OyQPVsCZEGAY12j5Rf/hs2HDmzmyVrt8LYla4EeX7YjEmT4L0H+Ngjd
         oxjrKrUA3BM5LyamfqWlChJFJie+EpvwQj4rySyC/VpFt2wk5p7WABcbho1CNPuJP+Fj
         ePx7Z51neGTPJ3gtTYY1kXkwAFR2HIIhB3TkhUJdZtx6QkESt4wfdaRkkRj7hr22e3QD
         KqWfdaqzfQueKXpuvE282zcwQx7SO8W4ApSHweyrza/FbTJHzdIfVm8q1kHNahyn4tJQ
         DplKvnY9EQjgJMgtLi5m3UPxmQZTbFKGnpzyFyp1CIk0FCKi8SW9HC2tRRKHwC3Hx6iq
         K5pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796439881; x=1797044681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oLBJrdNg5EcjCLQMtu/6QeutXQwapkg1rPQfDdLbqh4=;
        b=1BSGd7HggsAGFpoUSmnp1DALt2VTaDtzFkpZoaHhO/W48KDd6q03Wa9JFvWY1/ujhO
         54WOM4GkqLuGBex9culi0FYdw1gCqB2TXG7v+qeUKv5h1Z4AY55uRRuixHtZ56kWQrQY
         XlqT7sdzsjZjZVFQDH1ssMjtwM3DAXYf8vAyAuy8emB5uyt5OWvHHa9ExuVJbTs2dBjR
         S+SFGvvxHzxfd+yvw8mhpORJIgL+AwHx9rbKtPNGKslLQ3jrUBwqBIRykY3Cd5K0CJNf
         xVfKnuzluC5FDXATB78OXHaxE1/Da9zVDJo+d/ZLVFvZv1B7GKnfCbA+kD/o2suJj8TO
         LUVg==
X-Forwarded-Encrypted: i=1; AL+hErEodAEIMHObWzlOfnj2sca8hKTmEiTOLjscfdJ/PtvYP7insByE1BzEkyi+6L3yf+c+pMyZLG43qg4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/MEFh4A+mbl6/861mCbW6e+RJJEswuycPu/5PnvzRxvsp0+0OS
	ZzlUuEbrhtmPPa+9bd58lZXhAIITR+qTKdpuQ+/CKQi2wzNitxi3KNOK
X-Gm-Gg: AZFdTZem1X9XE8GCBjPWtbM/jmdvsTEjnKkY+VHs/WgJl7pcrP2+nlEuOduVkKi7w2C
	m7wIe5mQL9xsozsAdUa3zaEGICHo07VeElo5Bk2IkYkoEqRlEogrIcxoCXPF1HBeMsqCGOpbbmt
	fUbw020/IsxvkiKFAqrn7EOETlKHaDOd846Ze6p+HooiBo8K434gEWF2pv2ilF9oDq3AL9uddC5
	ucnoclZuD5RPKou5EzV9M35RCxV4lptJet4N5sQuiCSCsocfojmn2L6WYLmg7ghr2VzKWLvgw5A
	TJcoZOTU/+PKYIlEETI29CL8uQfPGpr2LLPYQfJ9UEmYo87K5rykE+NS7JPFCyMHMv2i/iKu+IH
	aLiZ06EXfo+ig8GHiOMi/zSCqri2ibnPDcy3Xd0IOm6KOrZbttVp/tEu4EbbzwUCzOf1KsjsCd/
	i2KKtlvycTf1d8rvgfe6xy8pfp54sWiEOvnT+rspQXP/52UHDf+Jjuu71Hfh0O5kCxQO4IyHORq
	HRcamf1guqtm+3fNDeRAFFH6LGGTcrFIcUpUSAFoXSY6Ptu0teRM+LR4UbcrMN239q2CDqD41QG
	/Nx9kEhskjfN/HiSsV7CoA5F1H9LxSgk+pV5lFJwYl+JK9manh5UuG65ZTL6ZSFVnQ==
X-Received: by 2002:a05:701b:418a:10b0:1b2:4da6:bccd with SMTP id a92af1059eb24-1b5d7269733mr3646233c88.34.1796439881135;
        Fri, 04 Dec 2026 19:04:41 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm11495765c88.7.2026.12.04.19.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:04:40 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH sched_ext/for-7.4-fixes v2 1/2] sched_ext: Don't enable or disable a task being forked on class changes
Date: Sat,  5 Dec 2026 03:04:26 +0000
Message-ID: <20261205030427.933980-2-hang.zhengyang1010@gmail.com>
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

A new task is visible by PID before scx_post_fork() runs and stays in
SCX_TASK_INIT until then. If another task moves it to or off the ext
class with sched_setscheduler() in that window, switching_to_scx()
enables it or switched_from_scx() disables it, and scx_post_fork() then
makes its own transition. ops.enable() runs twice, or ops.disable() runs
for a task that was never enabled, and the state check warns:

  [    8.241338] sched_ext: Invalid task state transition 0x4000000 -> 0x8000000 for scxfk[266]

Leave such a task to scx_post_fork() in both callbacks, and make
scx_post_fork() set READY and check the class under the rq lock that
the callbacks hold.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 kernel/sched/ext/ext.c | 48 +++++++++++++++++++++++++++++-------------
 1 file changed, 33 insertions(+), 15 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 3bfeb35b002b..4750b73c2e59 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4963,21 +4963,23 @@ int scx_fork(struct task_struct *p, struct kernel_clone_args *kargs)
 void scx_post_fork(struct task_struct *p)
 {
 	if (scx_init_task_enabled) {
-		scx_set_task_state(p, SCX_TASK_READY);
+		struct rq_flags rf;
+		struct rq *rq;
 
 		/*
-		 * Enable the task immediately if it's running on sched_ext.
-		 * Otherwise, it'll be enabled in switching_to_scx() if and
-		 * when it's ever configured to run with a SCHED_EXT policy.
+		 * Enable @p now if it is on the ext class. Otherwise,
+		 * switching_to_scx() enables it if it ever switches over.
+		 *
+		 * A class switch before this point leaves enabling @p to us.
+		 * Set %READY and test the class under the rq lock it holds, so
+		 * that it can't run between the two and enable @p twice or not
+		 * at all.
 		 */
-		if (p->sched_class == &ext_sched_class) {
-			struct rq_flags rf;
-			struct rq *rq;
-
-			rq = task_rq_lock(p, &rf);
+		rq = task_rq_lock(p, &rf);
+		scx_set_task_state(p, SCX_TASK_READY);
+		if (p->sched_class == &ext_sched_class)
 			scx_enable_task(scx_task_sched(p), p);
-			task_rq_unlock(rq, p, &rf);
-		}
+		task_rq_unlock(rq, p, &rf);
 	}
 
 	scoped_guard(raw_spinlock_irq, &scx_tasks_lock) {
@@ -5114,7 +5116,15 @@ static void switching_to_scx(struct rq *rq, struct task_struct *p)
 	if (task_dead_and_done(p))
 		return;
 
-	scx_enable_task(sch, p);
+	/*
+	 * A task being forked is %INIT until scx_post_fork(), which enables it
+	 * if it is on the ext class by then. Enabling it here as well would
+	 * call ops.enable() twice. Root enable and re-homing take other tasks
+	 * through %INIT without dropping the rq lock, so no other task can be
+	 * %INIT here.
+	 */
+	if (scx_get_task_state(p) != SCX_TASK_INIT)
+		scx_enable_task(sch, p);
 
 	/*
 	 * set_cpus_allowed_scx() is not called while @p is associated with a
@@ -5127,6 +5137,8 @@ static void switching_to_scx(struct rq *rq, struct task_struct *p)
 
 static void switched_from_scx(struct rq *rq, struct task_struct *p)
 {
+	u32 state;
+
 	/*
 	 * A class change of the running task: sched_change_begin() put @p with
 	 * no successor, which leaves rq->scx.sched set.
@@ -5144,10 +5156,16 @@ static void switched_from_scx(struct rq *rq, struct task_struct *p)
 	 * scx_disable_task() would WARN on the non-%ENABLED state and trigger a
 	 * NONE -> READY validation failure.
 	 *
-	 * Either way, reset @p after ops.disable() has seen the final values. A
-	 * %NONE @p can still be a rescuee under the parent.
+	 * %INIT means @p is being forked and hasn't been enabled.
+	 * scx_disable_task() would WARN and call ops.disable() without a
+	 * matching ops.enable(). scx_post_fork() will find @p off the ext class
+	 * and leave it %READY.
+	 *
+	 * In all cases, reset @p after ops.disable() has seen the final values.
+	 * A %NONE @p can still be a rescuee under the parent.
 	 */
-	if (scx_get_task_state(p) != SCX_TASK_NONE)
+	state = scx_get_task_state(p);
+	if (state != SCX_TASK_NONE && state != SCX_TASK_INIT)
 		scx_disable_task(scx_task_sched(p), p);
 	scx_reset_task_fields(rq, p);
 }
-- 
2.53.0

