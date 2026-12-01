Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126588;
	b=ZejG50/Hs7U6xRzQRs5tTR3cdFWwPdEc3X/uOHsh0+ftJT4ZCdrO07/INbA+9Wji9zeS
	 cRtwFo4Vs/pLDQnTjPLiF1H8SMXeFc4DzT4mn7Zs1/Hg8aN/GZsmB7hTNarORCUm5wSu9
	 yunNfFAtcIwY+fq2vB7AdiZmCL6YlU8WABuVuVE9Jj/554qQ13EjOWGoCC3a7JmRvIPzU
	 C6BiD8ruhXrXXdxCPdHnqlONjgglVqDMpS2wpmyb03sncPyTfS0vg3vMKEiC5j5/FqAqB
	 jQgLm8wKL29pbse6CxNUav00kpAKnrpVEAYzA50TXpQX5VbQQu7zXrGP7Mtwtl2Uymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OCrbwTSwJLnOjtYM2isspFWJXvwq0mxiwWE+R9HB6Zg=;
	b=EQ9VKD0LwwtiypRoJHC6vWJHbqFz1D7e3T6UG7IipPlKp3te3rpmjhzz+l+BxGPogpLY
	 jjMH4cjwBJYkkMITg4yVRJ2Dlv78V17tHVTW9g0ptLGCXpRm5IqyjSncZh8yWtBjzIbi7
	 mCf0gsS/95HCocrMZ9HMYDoPxOK5NUilMqRwKzmP+7bltiIIeRWepCLi6D7IgzR3tq+dk
	 ZEbeFbrVvdOUvNGiqvHyg9ZH//Zg6HEWMf2NvLb1wXThWrppzUDcMj1XfGvB+c6j1t4mt
	 37ayuBRZbGi5MIcfCMI1V2USXDdVrvRdJaZEewXTgpmSXDAVJTVfhm5yjR9g1woH/+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MosvY7fB;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6542F606A334
	for <sched-ext@lists.linux.dev>; Tue,  1 Dec 2026 12:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6542F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MosvY7fB
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so80951765e9.1
        for <sched-ext@lists.linux.dev>; Tue, 01 Dec 2026 04:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796126587; x=1796731387; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OCrbwTSwJLnOjtYM2isspFWJXvwq0mxiwWE+R9HB6Zg=;
        b=MosvY7fB7mLti/T1w2d5kjHG/6Z4X0jjQdysnW/nFTZzi67PcfXTV7715IjSoLe7vT
         8rMrpJlXOAdyQxPGaCLxVvl9JuhPHFY29kMEyAI966JRlEjZ7Zom5kx4A3vWM6DRRWl6
         ypF3d34COQ6Qjw43bwaiXRNhjHdjDZMt8YnZYiXAoThO0L3LpUcjU0ktHVHBMJpkONH7
         MjuVxSOfLzOhUE043XQUKSBRTpDSZJ+Uf0cLFXhkd+xqV9nNXZQhTmF34p2Gecclibl6
         1EbYZqThhBL032uVCnRHRdixE1BXHmgedoCYQqffo4FTSckO8PfRNOfnHoclvy79ZIwk
         68HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126587; x=1796731387;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCrbwTSwJLnOjtYM2isspFWJXvwq0mxiwWE+R9HB6Zg=;
        b=ecgHajjuREDKDY0VJt74WuPkyca1AR+0qPs0Wx9oafHLlWRTpPgqybanvjpqE0DcDy
         sazHLQaMfuyfhBdKjblq2B04jmeSJP/nVD6GgfjRF2E+d5iWmq0K3ryYCcnNWVNNOT8h
         Pn3tIq+Le1UcRhIB1DnDbuntnr6rPx1oWPIzIPRwm3dB1jpwUxfzJSjh1BRI3Mlqc9r2
         7kH6dtr04ThMaPncgTgs0I/NyhKHuI4Kt+k+TVhhbkYy0o2j4Bb46nu88ikjyjtJSV5D
         dPVHhw/hdgyb8rHLSMhyvjfLqTw23HgZCydOfkMCXE+Pr2/zRjwObz/Djo609iANhalf
         LPCg==
X-Forwarded-Encrypted: i=1; AL+hErEao9wadw7spk/YDj1JAfTn0NG0iD3l+gWnt4CoP+J8pl7xO28gbUdYZ5oQZ4jbRGto+if967pXD0k=@lists.linux.dev
X-Gm-Message-State: APuU4Z+5GdHH4vwHdAKAkiw+BpUk9wsNi6c5DsryCpkeJb0i/p8nBaF0
	iJF2hDW4HISYfyaIpnvTGXSpuZOSIyOI2ZA/vn0Rj5sLeU/kSXwOJGvzAaJqcGldpiPx1RzsXRe
	gCuHkpu64qleyFw==
X-Received: from wmbz10.prod.google.com ([2002:a05:600c:c08a:b0:4b6:fd58:3209])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr747604005e9.34.1796126586600;
 Tue, 01 Dec 2026 04:03:06 -0800 (PST)
Date: Tue,  1 Dec 2026 12:03:03 +0000
In-Reply-To: <20261201120123.3678974-1-jpiecuch@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261201120123.3678974-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201120123.3678974-2-jpiecuch@google.com>
Subject: [PATCH 1/2] sched/core: Don't count voluntary idle picks as forced idle
From: Kuba Piecuch <jpiecuch@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Josh Don <joshdon@google.com>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In pick_next_task(), the per-sibling loop increments
rq->core->core_forceidle_count whenever p == rq_i->idle and
rq_i->nr_running > 0. That conflates a sibling forced idle by a cookie
mismatch with a sibling whose pick_task() voluntarily returned idle while
rq_i->nr_running > 0.

Voluntary idle with nr_running > 0 is legitimate whenever a scheduling
class keeps queued tasks off the CPU and returns NULL from pick_task(),
such as sched_ext tasks parked on a non-local DSQ. Counting those
voluntary idle picks as forced idle has two effects:

- If all siblings pick idle (occ == 0), core_forceidle_count becomes
  non-zero while core_forceidle_occupation is 0, triggering
  WARN_ON_ONCE(!rq->core->core_forceidle_occupation) in
  __sched_core_account_forceidle() when schedstats is enabled.
- If another sibling is running (occ > 0), the voluntary idle time is
  spuriously billed as forced idle to the running sibling's cgroup and
  triggers forced-idle-only paths (queue_core_balance(), forced_idle_rq(),
  sched_core_idle_needs_pick()).

Increment core_forceidle_count and core_forceidle_seq only inside the
!cookie_equals(p, cookie) branch when sched_core_find() returns NULL and
replaces a non-idle pick with idle. Since cookie_equals() always returns
true for rq_i->idle, voluntary idle picks are never counted as forced
idle, and entering the mismatch branch guarantees a non-idle @max so
core_forceidle_occupation is always non-zero whenever forced idle is
recorded.

Fixes: 4feee7d12603 ("sched/core: Forced idle accounting")
Cc: stable@vger.kernel.org
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/core.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index c9890ed35df7..8cd30021721f 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6470,8 +6470,12 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 			p = NULL;
 			if (cookie)
 				p = sched_core_find(rq_i, cookie);
-			if (!p)
+			if (!p) {
 				p = idle_sched_class.pick_task(rq_i, rf);
+				rq->core->core_forceidle_count++;
+				if (!fi_before)
+					rq->core->core_forceidle_seq++;
+			}
 
 			/*
 			 * Neither a core tree pick nor idle comes through a
@@ -6482,15 +6486,8 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 
 		rq_i->core_pick = p;
 
-		if (p == rq_i->idle) {
-			if (rq_i->nr_running) {
-				rq->core->core_forceidle_count++;
-				if (!fi_before)
-					rq->core->core_forceidle_seq++;
-			}
-		} else {
+		if (p != rq_i->idle)
 			occ++;
-		}
 	}
 
 	if (schedstat_enabled() && rq->core->core_forceidle_count) {
-- 
2.56.1.839.g22a8290db9-goog

