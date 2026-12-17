Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525809;
	b=Y+gy8QcxKqvhQ4SjHt9Wu+tMW0pmShRiQ5MxPCmyeB4sYyTeytAsU15HVSuwdak4rhuZ
	 /qaejRiCIRtnjFnJqr9HIGgTVpvrG5VaMJp6iBuSw/y6nprevggvPLFysxopVVXiORgu4
	 srY+JqJuhq+IIMJ9pF0DMDOStLCIMxQd8mrNDLRxHwUg1L00tXC5f24rg3WS+RtnmKjGl
	 66FcB+Ud4bts3PusZ1VzR/lQ590pSGVNsMVqfm36z+24/dFCWBbfYG2lZC4kXjk9BoDzK
	 jGoi0Qr86AzGFRj2LAZlcvZ9TAveymgF9NYoSPipiW3AgkpXle9SDa2px/f8rNHiqzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9MyCppZoMoBgh7pKVeGQ/BytLnpyf/Bxw7Ei46s0T5g=;
	b=p+fdYSKXSt8RMTGUzhtMiB4ZT448sQR1AHw6/cV48ab55XifcfKiQwVzpiGIHeTBxFYK
	 m6APIXj0M1vMkKAXmc/BFW98ldoBT1//jB6+XbFCUoaG712v6aibPHMVNdOOVLbeioHMX
	 MErZiJxMRf2yXItg5Bq6fKG1oux/6IYakxCxDa1QDKl5CPSD8ZbVtUo4PdsfW7DnEXFv7
	 1qNoD5woB8ZnTy+Qb7bGWv0qEY/v+G4tUDE9zbBvZ/G8nalI7SUJ33vUgW41Ox1Xapa7G
	 cS4he8HaKlw68oypKxdM/9fXMI3SHtsOhijOWOSzZAgfQqKt+uxVbZ7O4m+jAT8+D/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=od2eNVII;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985F8606A31D
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 16:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=od2eNVII
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbe929886dso11810875e9.2
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 08:43:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797525807; x=1798130607; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MyCppZoMoBgh7pKVeGQ/BytLnpyf/Bxw7Ei46s0T5g=;
        b=od2eNVIIV4dCjGe0NfUdrDOdluZ+D7KHe20sbKuXPMXHcPNQOV9X6ECGdMeWb78p49
         dzb9sA2kNeuOK02yvYU1zEEtsAaQGWx0Vc2uFTRhSElcFxym3TQ7lV/Pect95UzZfHly
         3OebjniDkLi/VzFB1PPd7wmLHdSXfKlTx0E0Ga7jF0kovEQBvlkjGgll15BbfXDF+KSJ
         rGMiesP9abLNqKhUXD1ErLSZBLBGk8esIJzG96KVgsWTWCqBJEf2oPQjxZxNu1vXwHId
         kGsfYshvDOU92t7ko3GverV9W/Pf9RP1ePlZuPARLeJBSUvW0FJaA5/vUf7d3ZrGbALc
         +XXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525807; x=1798130607;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MyCppZoMoBgh7pKVeGQ/BytLnpyf/Bxw7Ei46s0T5g=;
        b=mnZfIB1PKjWylivdMo6k5q6cWwwS89z2vxbvHF5P07EI67G0eqtboJKsWNZ+kd38Mv
         xcKPI5eFHDPJosZGgBMQrjtunNoGht1NtisHrSVu3RLAdIxEjEbexORpeTAzv7CQP4VH
         PkZN45tylkxAQw3V56l88R+VY/pXHvwWgXz1BO/aYrYErBA3oAKekM4B7hiDLx/5USAa
         Jx4Th4NdYVkcUmvobCAzy/rfcyvjy1MzrpxOYZctWolneHsyMDWNIGKR1AXry/yDwFLr
         CUn8OaUuoBrmjIz3OYptokbN7ExqPfkfqFblzRQuG171mAXV5dqfn3QW5hJ1KIYDvLsH
         UXiw==
X-Forwarded-Encrypted: i=1; AL+hErH6ZVXM7NSZ0xcFASfWhjrjRvZfmQzgitbCfHpH0668nP9L/6Cmg1JoNTPWzvEImhwAIl92cpxlS18=@lists.linux.dev
X-Gm-Message-State: AB4q+uHJBNqWNhTLWveHpU38Z+D7BMcabl5PTeHOzEcl1qYFLHPuP2P3
	OYvevF66AkAnezKXdT+6S3NXbnwQ3hCgDbctVQ49tPvvKn4bc44oG3FUQIJ5SOoiCdzZDv8JJpj
	beoHxm4IOMSF5nQ==
X-Received: from wmsy2.prod.google.com ([2002:a05:600d:6002:b0:4bb:73d5:ab38])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1f91:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bd9e0ebc00mr45759325e9.25.1797525806786;
 Thu, 17 Dec 2026 08:43:26 -0800 (PST)
Date: Thu, 17 Dec 2026 16:43:25 +0000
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
Message-ID: <20261217164304.911435-1-jpiecuch@google.com>
Subject: [PATCH 6.12.y] sched_ext: Skip put_prev_task_scx() ENQ_LAST warning
 under core scheduling
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Kuba Piecuch <jpiecuch@google.com>, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Stable commit 6267ebee9f2f ("sched_ext: Don't warn on core-sched forced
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

This is a stable-only fix: mainline made this change in v7.3-rc1 as part
of d954004205c1, whose remaining hunks depend on commit 4c95380701f5
("sched/ext: Fold balance_scx() into pick_task_scx()") from v6.19 and
cannot be backported to 6.12.y.

Fixes: 6267ebee9f2f ("sched_ext: Don't warn on core-sched forced idle in put_prev_task_scx()")
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

Sasha asked for this 6.12.y version of the 6.18.y fix:
https://lore.kernel.org/all/2026-12-14-1-daily-reply-0015@kernel.org/

 kernel/sched/ext.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index b460a15796d8..11d3dc5850a9 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -3107,11 +3107,12 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 		 * ops.enqueue() that @p is the only one available for this cpu.
 		 *
 		 * Core scheduling can force this CPU idle while @p stays
-		 * runnable. @p's cookie then won't match the core's, so skip
-		 * the warning in that case.
+		 * runnable. @p's cookie then either doesn't match the core's
+		 * or both are 0, so skip the warning when core scheduling is
+		 * enabled.
 		 */
 		if (sched_class_above(&ext_sched_class, next->sched_class)) {
-			WARN_ON_ONCE(sched_cpu_cookie_match(rq, p) &&
+			WARN_ON_ONCE(!sched_core_enabled(rq) &&
 				     !static_branch_unlikely(&scx_ops_enq_last));
 			do_enqueue_task(rq, p, SCX_ENQ_LAST, -1);
 

base-commit: d55bde4653692400e0cbb40c5400b295da34bf82
-- 
2.56.1.987.g2ec0ab4260-goog

