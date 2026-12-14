Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257735;
	b=pFft4QwCHarHVVHb7JPOkZR50wvr6LMuxAEewm03A2TMpOH+mP/7f6nQ8GlCtQxg7XfX
	 wiiRdSnZ6cEs0kZouUfGw40iyzfkyMPTxMSbztzpvpwzyw12GMUXahSGkBgWVO+JFs2K7
	 xNUUoueCrUY1nFfE3NVinxO5brWpUBLQAIVLFpUJqAdZMEMOvHrGUuxRZYPLpRLj5sn9e
	 1rWTiMj2vFdl7ocHN4TFm7YrTO0PxlpNWx5UtwEyFjJp2fR1CgmSyHrxmK59EagUuuOcZ
	 /QxbCL+HjiVkEQtlh0cixhY41wMzht2rL1L4fT8z6g2PrVzfia30XUDqWyOPtsgVRBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yFCLGs7Otth87ZPembDCX8cLBXUdZ2mcL3yfbs32dEU=;
	b=3bOFJVieoK8yECpNsS3uYSCOQoDEzgXTt15pK5XbwkrgnG09B1ciO3bIMXSuP5kIcO1Z
	 byws8NrZbYIQ/Mr6RePT29Dyx7EUPEHpo82cGHaY0SYqNqy0EYZV1NHOfFLERAHAU7jGI
	 JkPvqmk3w9uH2MmpoayFESfOY3I24d7YzYKvMYSCw7v/Kf2eXlUgPuLh6YyjcykkXBomS
	 bUclMkIZejpE9H0tPZyObA4yEnL9Nu9N/AWEGGxSStFHS/MQ6PEndXY8PJPIaW1mVRjkK
	 uw3b1Ae5r8LS7uEIdt4TvirwjHvWYCnbTYAXUAPJuyXVeo4d/AdsWj/3wJtpvEjhBZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EWgXE4GU;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704C9606A329
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 14:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704C9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EWgXE4GU
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ba01393800so5152495e9.1
        for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 06:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797257734; x=1797862534; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFCLGs7Otth87ZPembDCX8cLBXUdZ2mcL3yfbs32dEU=;
        b=EWgXE4GUUdDSBDtHw7k4UOS+mZjlGQEFs1WEqFH0jra5rUZsMgHjXWUWcmm0iXhQ8p
         SktDSCNzicc/3eRn3XauiaheO2jIJLKjuTdRcf/3Fu5bCkY77JljUg6/78oQ+RrDexAU
         Kvsx6d4LY/JrOfAWO199lFopOOq6caFgVCF1AkrgPhwOAPdlckaKBrkykwXEX8iTWEjS
         yDyJrY5wy88b7UKjcW5s6lyw/Ax98v9v4exfwDI2IA8dkYr4NP8OQUJM5FLjr4jetyK7
         loX109GhK5i4/DilBycfLgEg5iOVkxg5LOeEkwa9P++WWM4kkuRJ1Xk6sNHyTFDGVZRy
         yqoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257734; x=1797862534;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFCLGs7Otth87ZPembDCX8cLBXUdZ2mcL3yfbs32dEU=;
        b=f0nEwNp/CCy3N9Sf00JozqrJhv5Yq/5z5rGiHNyzmOPiFvHHUzzVydP6P9bIWHsCop
         kRqnVHNzwCgiQ9RJJLexUvXjSmVT3W+4nIAbw+D5WNvxam2QCLs8cvqwjyuo644Q/a7j
         lFeG2x+hK/lG7QuUs+NK9UV8y54TZd1fOb8IU9u/EL2Jwhn7/uo0NjZCHOu7khh25BSL
         XQiQQNYEZswVy/SA0mjHs8abYwFVnMOxLP8v9dsZcK5Dhb+3Iphd1tqFYpZ+5gWoVY4S
         baB9FNdsTws3mES3BvHrSe+EdY6x822WDItaQtCiCJrLcS0LTI/Xk4PVFTdQni9NXNhS
         b0Yg==
X-Forwarded-Encrypted: i=1; AL+hErH2+L5G+nllqcszbOipKJz0Lb1ZPMusCw7f8QfaJQE7XMmOfZeAEr1BQvMDnT24lZD4cS4XcIYLLVs=@lists.linux.dev
X-Gm-Message-State: APuU4Z/6RTslzdHivbZSSegrz2C/2IDVshJGqcI83qh7hUcRDLSBTWrr
	2RdqrjwlOkbe0m2zme8d0rwZDXfV1aLNA5pabwS9wwjjOV3IFzHkJ7Jm0Q0Plmm9ISqBc3dcua+
	AoNES1wnUu7YHow==
X-Received: from wmph23.prod.google.com ([2002:a05:600c:4997:b0:4a2:8b4:78e1])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:83c7:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bc368f4d1cmr101025905e9.34.1797257733230;
 Mon, 14 Dec 2026 06:15:33 -0800 (PST)
Date: Mon, 14 Dec 2026 14:15:32 +0000
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214141447.2096622-1-jpiecuch@google.com>
Subject: [PATCH 6.18.y] sched_ext: Skip put_prev_task_scx() ENQ_LAST warning
 under core scheduling
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Kuba Piecuch <jpiecuch@google.com>, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Stable commit 2907e9d0f05b ("sched_ext: Don't warn on core-sched forced
idle in put_prev_task_scx()") (upstream b7d9c359e5cf) gated the missing
SCX_OPS_ENQ_LAST warning in put_prev_task_scx() on
sched_cpu_cookie_match(rq, p), assuming a forced-idle CPU always has a
cookie mismatch with @p.

Core scheduling can also force a CPU idle when both @p and the core have
cookie 0. If @p is an untagged sched_ext task with an expired slice, a
cookied task is picked for this CPU (from a higher class or the local DSQ),
and an untagged task on an SMT sibling wins the core, pick_next_task() sets
rq->core->core_cookie to 0 and skips sched_core_find() (core_tree only
holds cookied tasks), forcing this CPU idle. put_prev_task_scx() then sees
sched_cpu_cookie_match(rq, p) == true (0 == 0) and trips WARN_ON_ONCE when
SCX_OPS_ENQ_LAST is unset.

Replace sched_cpu_cookie_match(rq, p) with !sched_core_enabled(rq),
matching the relaxation in mainline commit d954004205c1 ("sched_ext: Fix
rq->core_pick corruption under core scheduling").

This is a 6.18.y-only fix: mainline v7.2+ already applied this change in
d954004205c1, whose remaining hunks depend on commit 4c95380701f5
("sched/ext: Fold balance_scx() into pick_task_scx()") from v6.19 and
cannot be backported to 6.18.y.

Fixes: 2907e9d0f05b ("sched_ext: Don't warn on core-sched forced idle in put_prev_task_scx()")
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

 kernel/sched/ext.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 793a4e0e509a..bf9063f0d224 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -2451,12 +2451,12 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 		 * sched_class, %SCX_OPS_ENQ_LAST must be set. Tell
 		 * ops.enqueue() that @p is the only one available for this cpu.
 		 *
-		 * Core scheduling can force this CPU idle while @p stays
-		 * runnable. @p's cookie then won't match the core's, so skip
-		 * the warning in that case.
+		 * Under core scheduling, a pick dispatches only when nothing is
+		 * locally runnable and can legitimately go idle with @p still
+		 * runnable (see do_pick_task_scx()).
 		 */
 		if (next && sched_class_above(&ext_sched_class, next->sched_class)) {
-			WARN_ON_ONCE(sched_cpu_cookie_match(rq, p) &&
+			WARN_ON_ONCE(!sched_core_enabled(rq) &&
 				     !(sch->ops.flags & SCX_OPS_ENQ_LAST));
 			do_enqueue_task(rq, p, SCX_ENQ_LAST, -1);
 

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.56.1.987.g2ec0ab4260-goog

