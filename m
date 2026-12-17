Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478922;
	b=LcNWFd3GeneaXupl0qzzBhc58FlFBOmyfpx3rbKD3BeGHYm8wMbmzfQI4GTs24F+bFRF
	 4DQbfdDoAGP+Hov+fe2XPe5sDkaoehzHIEC/QHP9RuveO8b5y1eXxly9ZrDkVmMli+N0U
	 zwnBvCVG/sbi9d9br83mkM2AcZhf3j6DFFNdOidG83+61NDuwqWHs+4tDFDjtvIs1fmn5
	 d+JQDPukIk2IyL3TY/N0eTsykAFabXw4TJBf+uM6V0q2dfAFyPaTQMPpnU4TshAoyKzv/
	 F1M5Z+3pFSJuCrs8zuO7u4cBqNqOh15x9vI0qJv7mnKx5+YMWHtBDgwVOpkS703tB+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BtdAZLAmJdNiizM7Sd28TI1A+9QjjkR5N2fuWcP2Xv4=;
	b=c7Pwfbo95KkMwimtFsv3X+gG/0K3vIzy4LD6Tk7zZxSBEuyX9YdHonf5xHZ6LcBfv3I9
	 z4Ob/PKVFH+DYZfv74XW1pnldqdvQS115zW9Aaa4o0kY4q/CcqGGjKc/ijmvh8QDymjFh
	 dgKzt/gOLF809xL19Pv6Vb28g2ILYdZI+3hjcc8hpuwrpm+cffoC0mauwrvOJj5KmVn3Q
	 1dpGpJVgF4/cMdNyk94kxWnGSUGyuGurSA0HaAfl3pB+ffEB58lDhHTwYwJgGWypgfdNs
	 wupF/aYv+CUa/Z1yigUUTYjVRLh+RY24NXtPH2imdNM0H/3T9zyT3NmoOnYK9I3Hk9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eySENfAx;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76657606A322
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 03:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76657606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eySENfAx
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1383723dfddso370484c88.0
        for <sched-ext@lists.linux.dev>; Wed, 16 Dec 2026 19:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478922; x=1798083722; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BtdAZLAmJdNiizM7Sd28TI1A+9QjjkR5N2fuWcP2Xv4=;
        b=eySENfAxoriXg/msf3U6nQo/QMmtShyBL0yr35lR+qBaP+nuVyv08+e1tML/Lld0Fz
         Inn5iHjcPa62Ctm5i8YwffViFueTck/ZnJ0g8BvQ86O0g+lMjmSxrdl1vP/pkogU3PVx
         xQJT9CC9ME7gbuafRTOCBD8dhTTctsgboKRzN0767N+MLx6OnW4m4+GQuFkaPzI6fz4C
         zhqp41TPTAbWB+bGCOjdSbI5psSB0db0MSdK1mcz2eNwFMc9Rkbq7xsbtwBQ/+t281xP
         hUMOYpnWis46ssdKyRsoSthGgkNkbwnaWi5YjWlCIVl74pABUehuoo59jUywOXTSN6wI
         +w/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478922; x=1798083722;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BtdAZLAmJdNiizM7Sd28TI1A+9QjjkR5N2fuWcP2Xv4=;
        b=YFeZX9CX8YOOn05dPBUyneDDaERyzdtDQBdAmZUquYFYo2yV8m7I4fdlwGNsrDJKU1
         ZhVw5dkVR6bgQE7yK++L4hCTLvIidwuKWsiDZlSyBXHv9ghUez1GyECmq7r3AgMczLsM
         ru4WTLPnDAGJhY7c9RMHI27T+3Sh7Wd+z54Iim3Ry5/B/jU8wEwcsZKne8RD8PuNuST+
         IP81H7TsAQrAxwPPyZ4/bgQFwNsWFTjRsqn6G91ZuOLezxpAi7C5OcQulFZKG3s5Q152
         +FAEG06u4fuqEG1I1QEQRz/D4nyztBxiNfm6PpzWqXP5wMnmCHst8nC0M2FlXrBSKc4D
         sD7Q==
X-Forwarded-Encrypted: i=1; AL+hErHWwLkSeg5lZIMBHYNWQ1gL540gCvu1MmJC+sCDCKu3Y04PpY3F6aIzGb9bgcnk04w7YIqehB4TjV8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH6GmDETjjpp18wx8UObeUZHxda2QthnpVcVvXAdREWpeeIZOBj
	YDz8cQVAj2se5cmAP9Uc7xunvCj5h2qB9hZ5xEe1sXOAnfWIV8gun00A2NV/m1g02lGy5cW22/B
	NseeY5d+zhH7sKV8skA==
X-Received: from dlbvg13.prod.google.com ([2002:a05:7022:7f0d:b0:1b2:4da6:71c1])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7023:c9d0:20b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1bc0a6fbd31mr409639c88.16.1797478921141;
 Wed, 16 Dec 2026 19:42:01 -0800 (PST)
Date: Wed, 16 Dec 2026 19:41:57 -0800
In-Reply-To: <cover.1797477291.git.penghuang@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <cover.1797477291.git.penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <f3118be4892e7aafe2865fb30af7a5b408add480.1797477291.git.penghuang@google.com>
Subject: [PATCH v2 1/3] sched/proxy: Don't reset donor when blocking current task
From: Peng Huang <penghuang@google.com>
To: Tejun Heo <tj@kernel.org>, Andrea Righi <arighi@nvidia.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, sched-ext@lists.linux.dev
Cc: David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, linux-kernel@vger.kernel.org, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

When a running task blocks on a mutex in __schedule(),
try_to_block_task() sets p->is_blocked = 1 while keeping
rq->curr == rq->donor == p queued. If pick_next_task() then drops
rq->lock (for example in balance_dl(), balance_rt(), or
dispatch_core_pick() under CONFIG_SCHED_CORE), a concurrent class
change can invoke sched_proxy_block_task(rq, p).

Because task_current_donor(rq, p) is true while rq->donor == rq->curr,
sched_proxy_block_task() calls proxy_reset_donor(rq), which hits
WARN_ON_ONCE(rq->donor == rq->curr).

Guard proxy_reset_donor(rq) with !task_current(rq, p) so donor reset
only runs when p is proxying for a different rq->curr. When p is
rq->curr itself, block_task() transitions it off the runqueue like an
ordinary sleep before pick_next_task() resumes.

Fixes: 57c75e3ae38c ("sched: Add helper to block retained proxy donors")
Signed-off-by: Peng Huang <penghuang@google.com>
---
 kernel/sched/core.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index f7a452123ef5..ef3cb61b080c 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6893,7 +6893,13 @@ void sched_proxy_block_task(struct rq *rq, struct task_struct *p)
 	if (WARN_ON_ONCE(state == TASK_RUNNING))
 		return;
 
-	if (task_current_donor(rq, p))
+	/*
+	 * Reset rq->donor only when @p is proxying for a different
+	 * rq->curr. If @p is rq->curr itself (for example during a
+	 * mid-__schedule() rq lock drop after try_to_block_task()),
+	 * block_task() below transitions it like a regular sleep.
+	 */
+	if (task_current_donor(rq, p) && !task_current(rq, p))
 		proxy_reset_donor(rq);
 
 	if (!p->se.sched_delayed)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

