Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525778;
	b=ot+RAYIivIAA1Tf/GxabCefKYnzj+mMLVpk0HkGOjLz8h7nbH8OfcngXhLa+GLdK/Ini
	 L9OcZRqyQzVCUyMc4axhs8nzznZQdthIi/bW/LBALrM1hTTN3xr6brLxeq+VAQpRjsxZN
	 5F69PggSluPDbQhPMj7x9UI/vN4iYnmyaYALX+EAQsn9pgTotbjYzCG8jCi147sBM6ygH
	 FTFmiSmWtO2gZ3aAIIZH5npKbQ8IwFO7oO4NvUj8qHfN3MrjxGQKtlxyh9SA84M6bllYO
	 PjwB2bNCVINUvrspNBbfAulwosPnANZgG5HdbVDvmFL2eaI8S4VAMekXgdF+eJlRiVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/ifnFZwUlAEbTfVpH5vc8XmRnMrE6//9eV9uVtvd2IE=;
	b=HsYqoPJb1Re2lHpu9cCArPHVSOu/syiBZD3LlhMBd5zFODXP8Hv7xfyh/768eT+k8I0S
	 8jhKE6DDUJ5/SC7Ce3DO+Uxa2Kk+KUEkMMZVhue19jDpjPWXdtpyDFXmTDBYi4Rd7mgLL
	 BP92bvLyb14shB2GzSqaP7sc06sBlPw/DHEwBkQD9Gm3RJj1Y3zzWeBi8GA4ugoCyLZvv
	 jXYo7Aklmj55j+wkCl/oX1Pff7ch07kRhC2oUIC/XX/qBKHHPYyMZ6NqISm8MJkwVwKxH
	 6E6qi6AEYK7RXMj6GhHyOD4ZEaUX62SvrlCVEW/Oty9JucBixSSOttWH4AisJYndj5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YESkpGeS;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB544606A31D
	for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 16:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB544606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YESkpGeS
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4e4e1376c6fso693637f8f.1
        for <sched-ext@lists.linux.dev>; Thu, 17 Dec 2026 08:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797525776; x=1798130576; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ifnFZwUlAEbTfVpH5vc8XmRnMrE6//9eV9uVtvd2IE=;
        b=YESkpGeS2gE+b/m4VxDjq/FJMOJsp6V1HSpcWQZvc95OyfSSmhKK81Jk8RjfjmQRjk
         le52mwW92t+6aIRiQO6Cgv/lf/pspO5ZKBYVbhLCL32u0s/qfwx2qKtvDTjxeXkuPguz
         +yg3/9Xekr+L1sdQ0MH2pqOZWUdxUixGacI3GcpgGGxMocRfohmkgko24tOsMBoVSIDe
         gbYvAwLpO9l0Z8HkRF09TlARquvOIr/LNk3mXamLKywvaEL01Y6asOcM91GLV12vl9ZW
         /q4x3uBSLQp4r8dqRBzvqd1P/48bHMYjtoh04t3jShVF6wfffXWxTKCuNhUvPpeK8iYJ
         zxHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525776; x=1798130576;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ifnFZwUlAEbTfVpH5vc8XmRnMrE6//9eV9uVtvd2IE=;
        b=DXaZuXrF/3Zatcs+bodAK0cWuWuivvklMKNKRTWUw+xPgseOdwFQlKK3xaud+bQzmg
         1vUD98TuDpbwkDQKvo9qMaRVH6QUVbY7DfY7IuHOnBntw3l51wqS2bsvaMECA4fFH2l/
         c00n/rwx1gBMo9HHzKPeH5bOR0sm0kwWnuVrfrgv0qJ3uHrDQwLvZPnryXrl0nhxZYWZ
         JrYBj+kBFSStBtsJv+F0ADB3oZ0JRLUR5QHIeflipaRf1kA2guG+o/NDt0ezsphdVwSn
         mTMvw8nr6xD5YX0zUpetfZ3orzjJZx9gpkxtpHzoI2mTJQlLhHLlWOw7Sr4bdCZdmbpo
         6z/g==
X-Forwarded-Encrypted: i=1; AL+hErGGPvoW/XyBuX4SD51NPhrQPMyf4SZfRq7PH9r6+e7VbisNG0mw6+X9v6Omv+hvuhzzkHsj4XO3Zhk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGexJnt8D6bYzmrzuKr7qfP2M8IHaQ5koVkWcOBHQS9Nr+bWS/r
	5f8r26HnxxDKB4umsBvSpeAOouqF77Hk7WjE/cOGbmp/yqf8bKHxmGoERt93j5I56xc1rPHigcZ
	Pm4u9Pv+gRfPP5g==
X-Received: from wrbeu2.prod.google.com ([2002:a05:6000:2382:b0:4eb:3e25:1c4e])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:310f:b0:4ec:b2f9:5378 with SMTP id ffacd0b85a97d-4ecb2f95c39mr2258808f8f.47.1797525775656;
 Thu, 17 Dec 2026 08:42:55 -0800 (PST)
Date: Thu, 17 Dec 2026 16:42:54 +0000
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
Message-ID: <20261217164208.3710940-1-jpiecuch@google.com>
Subject: [PATCH 6.18.y v2] sched_ext: Skip put_prev_task_scx() ENQ_LAST
 warning under core scheduling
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

This is a stable-only fix: mainline made this change in v7.3-rc1 as part
of d954004205c1, whose remaining hunks depend on commit 4c95380701f5
("sched/ext: Fold balance_scx() into pick_task_scx()") from v6.19 and
cannot be backported to 6.18.y.

Fixes: 2907e9d0f05b ("sched_ext: Don't warn on core-sched forced idle in put_prev_task_scx()")
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

Changes in v2:
- Rewrite the comment for the 6.18.y code instead of copying the one
  from d954004205c1, which refers to do_pick_task_scx() (Sasha Levin,
  Sashiko).
- Fix the release of d954004205c1 in the changelog: v7.3-rc1, not v7.2
  (Sasha Levin).

v1: https://lore.kernel.org/all/20261214141447.2096622-1-jpiecuch@google.com/

 kernel/sched/ext.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 793a4e0e509a..dccf84d893d8 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -2452,11 +2452,12 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 		 * ops.enqueue() that @p is the only one available for this cpu.
 		 *
 		 * Core scheduling can force this CPU idle while @p stays
-		 * runnable. @p's cookie then won't match the core's, so skip
-		 * the warning in that case.
+		 * runnable. @p's cookie then either doesn't match the core's
+		 * or both are 0, so skip the warning when core scheduling is
+		 * enabled.
 		 */
 		if (next && sched_class_above(&ext_sched_class, next->sched_class)) {
-			WARN_ON_ONCE(sched_cpu_cookie_match(rq, p) &&
+			WARN_ON_ONCE(!sched_core_enabled(rq) &&
 				     !(sch->ops.flags & SCX_OPS_ENQ_LAST));
 			do_enqueue_task(rq, p, SCX_ENQ_LAST, -1);
 

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.56.1.987.g2ec0ab4260-goog

