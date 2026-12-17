Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525035;
	b=SivGg17GoNUC/Bvr1o63T8SITo24+GZHkP7fEkMuykuIERpGvSqIZVEfzCRElD+1EJf8
	 8scBn0Hv7FmfKWYF+n2ASAutpxXTjeIe87/mcJ6zWXZJrfeJdv4VCXras27y6saG3tiWw
	 to3vejPjmwFMvF7V41fWSEWI42SICUzwYcNMqWPS5ltz2MGxGWYJU+oyP6jLMJltt9ckY
	 bgqNMX225Lm6V4nn69EYuzigKGCuK5L12y7Ep4bdV5MprhhBihUs/vMdtKZWF+a3P+Tvb
	 A6vLj1JMxuTxThyWRIeqbx/yKA1y2EgAu3ZQJazeeAzeOyvxOEaqrWA/et2g1i9WIOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=sDI2/O94GoKR/bKHfZ9jrWiAOZToTju5Bi7vmVeGvXw=;
	b=gfH5H6fIjiv2wEUX/z6MwEyUGo6owQkWf07DzNzLTkr04uUQYo7huGQHvsdSzk2Z6scc
	 Gi/ZDJ4Ul73uJcdX/PgoE8CVdz0TAe1VwVjmtIn8wz87hVcoODk9L2t3xPqTZrDyTrsex
	 ML/awfoZJAPw0fFcumHyiW0N9LutfiU8/kv5k38UfPkSUS+lga7UyfAd8K9gs0VzBCQFZ
	 6E4njtTz4NDrfO2tSK5yvYBmUn/OKTydFR/z2jRIE5GSzdmF5J1v3BQcmx6DGhdChxpNT
	 zFm4WMIHLnqkqg9NE62KevjeiSwYJ5IbeQvnu0bo9IqLtIu+tDA/m9E8b0Uyi6nIdCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lkbPi0B9;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EB9606A31D
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 16:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lkbPi0B9
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso7846455e9.3
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 08:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797525033; x=1798129833; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sDI2/O94GoKR/bKHfZ9jrWiAOZToTju5Bi7vmVeGvXw=;
        b=lkbPi0B997Rp3yO5pvAhuJG7zxILSX2L09E/7uFYXs9OnklqJ0W+LO6VPWM3BjV6Et
         7cThvkKozomnL7ppZCmrJRQ00bob73AqEmenK09ZbOntp3vnkJFRmF9p8MGfhoj2dk5Q
         l1dNfxGuf1HzjHDTgYXP8PWUyT+EjSxEccKv3HOUEn42DbA3WBvPkzh3NCUnM1Y2XlY0
         vaKIuaDSPsMTO/YUHGf+aHjQBb0w5GZPD3E8XMyQU6/kkTDZ21dzQOQLIt23PgnDyejK
         Yj5MzjreckD8CLcMtrfG3/wBA3ZE88nAHsWWXbmGSCmVrgWnfsX9WZoFGRAdfmQURst5
         jjeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525033; x=1798129833;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDI2/O94GoKR/bKHfZ9jrWiAOZToTju5Bi7vmVeGvXw=;
        b=Pynr6Xpyt6gl9if2h5V3Mx1Qv4Mv+ex+lac1Cm48GMYQ8RZyfbT6rnGpa6aZ2TWhcg
         JY2yDCN65Bx50aMbGFV9ZzY+nYd0AjkSrhgGMoUV0pS49UNdozkIw3UGh1zE8F0QFqCH
         8J0rvDKpIm1uARWNrdnAakqWPKIFQoKfqz6CUBfT+FDRoFvnx+ZuIIb7dH+5IEUCWu0P
         sUgLIP0r6ceUAIJinf/ktHhLpvjkLrRQRzCOCrQTzwF+X8g8mHvzkbcufn2TKqJDfT1y
         CxJlIAdBqGI2AehhqzyqaGdKnv+oZBVDu6utfWh7FaqjlJKp8beMzz/L3Nji8u4sKQRK
         YFJQ==
X-Forwarded-Encrypted: i=1; AL+hErEAzrWKbYP7+8fxxk0tRVPPnUJiOR5Bfu8jppb3WN6/K3NIzKSw2T2YQqEt9d+Z6bD3cYkj2f6+0pg=@lists.linux.dev
X-Gm-Message-State: AB4q+uG6uvOXS4xNlrTeZ6v9PvnsOXgpu8Wf88d6px21WZJY+Z8uCY4V
	i2osgxF8tNq/maw+kS9icUb4AtOrAT7cylQGzZKQQ0EpUtwEWq04MboFLw+7Plz5R5Up9DA5GAc
	EM7yxa0qpEt6ZPQ==
X-Received: from wmbz18.prod.google.com ([2002:a05:600c:c092:b0:4bc:1d3f:4e3a])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:e553:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bd9e069903mr41935905e9.1.1797525032911;
 Thu, 17 Dec 2026 08:30:32 -0800 (PST)
Date: Thu, 17 Dec 2026 16:30:32 +0000
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217162921.665049-1-jpiecuch@google.com>
Subject: [PATCH sched_ext/for-7.5] sched/core: Renumber WF_MIGRATED and
 WF_RQ_SELECTED consecutively
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, Ingo Molnar <mingo@redhat.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

__ttwu_queue_wakelist() and sched_ttwu_pending() propagate WF_MIGRATED
and WF_RQ_SELECTED via the adjacent task_struct::sched_remote_wakeup:1
and sched_rq_selected:1 bitfields.

Renumber WF_CURRENT_CPU (0x40 -> 0x20) and WF_MIGRATED (0x20 -> 0x40) so
that WF_MIGRATED and WF_RQ_SELECTED (0x80) occupy consecutive bits in the
same order as the task_struct bitfields. This allows Clang to fold the
flag extraction and packing at both sites into single shift+mask or
bitfield instructions, while keeping WF_RQ_SELECTED at bit 7 avoids a GCC
code-generation regression in ttwu_queue_wakelist().

No functional change.

Link: https://lore.kernel.org/all/20261217144841.GK2160990@noisy.programming.kicks-ass.net/
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch targets sched_ext/for-7.5 since it depends on "sched/core:
Preserve WF_RQ_SELECTED across queued wakeups" (77a227669756).

This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

 kernel/sched/sched.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index d14e5d776b3c..3ccf890935b5 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2567,8 +2567,12 @@ static inline int task_on_rq_migrating(struct task_struct *p)
  * preserve CPU locality or make the wakee run next.
  */
 #define WF_SYNC			0x10
-#define WF_MIGRATED		0x20 /* Internal use, task got migrated */
-#define WF_CURRENT_CPU		0x40 /* Prefer to move the wakee to the current CPU. */
+#define WF_CURRENT_CPU		0x20 /* Prefer to move the wakee to the current CPU. */
+/*
+ * Keep WF_MIGRATED and WF_RQ_SELECTED consecutive in the same order as
+ * task_struct::{sched_remote_wakeup,sched_rq_selected} for better codegen.
+ */
+#define WF_MIGRATED		0x40 /* Internal use, task got migrated */
 #define WF_RQ_SELECTED		0x80 /* ->select_task_rq() was called */
 #define WF_TTWU_RQ		0x100 /* Wakeup completed through ttwu_runnable() */
 

base-commit: 822f7ebbcd14c02358029ac72d5a2f1cedcdaab4
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

