Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060156;
	b=JQzXu6hRR2OYgnupz+t8iBVtWjpR2LUf14wzrANoCGGtzbwjN/RXVLAfsl9cpx7vjyZs
	 Fm2wWBGbqwc7iLDUye/uC2LTGgKnBdMyXM1uABGozPD9MAWCnuZ5MHbsPcUYpzmv/9PzH
	 YAwqywxwxfCsuKSFDtAFdxiTuLDmOaG6BzNZmqpY2f3SS8cckOCfuM/0NlLPSWa0IFoV6
	 HHt9JJjtxmOFHEHWcL8/jhjBmRkKnJWxHhsBOBFNYbvMQNRurnXJ28SU1aEf6GXiGxeB/
	 ya2772vixaa61e6QQ5ISXImdLZgHCkQMYNh2/7711Amim16qB+joZPD+26idQlotJ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gy69I8XruNBF75S4IX37QfuSW38hPAHM24F6E/5o+a4=;
	b=eBgSMrGl5ftUDbq+uQHZ6f43H/SLylkuAr3pb3yr4wD2PmABrQ1yT2aaetjxOENEyYA+
	 5D5HPkKsRZQjQrCVEkPEvP5keveQbvOXi4aAvUNhQAnxHrvTolY91NMS7NF6894iEdZFg
	 cyBUZQbYhYEKqnxO4Kp+2jrp9ONweaoXD53bOUxrq32YlyD4zU7g6U3xKigXjdteDSEMn
	 i1Oz3+B7xNIMCjAkyVAW2W3Qpm74m5yyVEPDmpouIsrinTipjx1GqglL5hWPXmGPtN/7a
	 rOGnvGh0+wJEmslySDsbnv5CJwthI3/KrE/2wIUt610kHMGXgNxL8SMZqMItiYDQVFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PwY99yu3;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023AA606A32C
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 17:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 023AA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PwY99yu3
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ba01393800so30076155e9.1
        for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 09:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796060154; x=1796664954; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gy69I8XruNBF75S4IX37QfuSW38hPAHM24F6E/5o+a4=;
        b=PwY99yu3T++rRwmjNbVEBrubxrafRy3w7hxAuEUw6EVr2gyLMpzOSWT1RkA7bThbMb
         eAJ77DrhZRjTt0T3Fk8JdokmCniGpxvkIpuLyvm9H7EYABFk/k29JiQCC232js/fL80v
         EEX4PrGhGWyiWGj5BCPGaMQEUjJUrwv3PXgZX+HI8fLs4/9ojVbKcW3svK+quDCWVC92
         wiN6F+KSOhIvgWeg/2Kdx3I+U5htjYGLWgsNyTtVa3mk5VRgjreFSYrs9BUDO+7HRRyr
         N0J0mQT9X4Jski4uILjlYZt9l3TvHM0F/m6ZxnF09F2D1WBD3aVUKsIJddXxYpBCgWNM
         cXMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060154; x=1796664954;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gy69I8XruNBF75S4IX37QfuSW38hPAHM24F6E/5o+a4=;
        b=TdMWptAIWzK/5YsUQmPqQMnShUxljtYuVQRlg8CipCar5XsMX7ZOHbuhB5OnXa1o2p
         ec4vKHXmOlC0gCwOCdNGy2g5ccrm8ErJxHhdEPJmeF1xinqu0MtCI4IWfpTScMNaz3kv
         6azq/bWU8X0GurDKJF9JZASXaxURz6upagKGZJvtlq2RqZ0YWSjNZolJi0nMSquSmV+S
         L15CAKSAvXoPZepKKKimgIkdMRBsHn73PSJvgZuVCjHtSwHIZ0XL667OWATOJ1tHEnUx
         pa6RYZcx7G8LotZCv+QfI6nV/eZEYq9769TrJoCMkFXfC6MtEB0xvOAFYSv4CnQza6/O
         WKiQ==
X-Forwarded-Encrypted: i=1; AL+hErGQ73ayd7ndNa6k03JR8apy1Rv8S8bgGRoBymGei3a5MIUGGg4h89y25LENR689wmDdH1P2yXoDAGE=@lists.linux.dev
X-Gm-Message-State: APuU4Z8IzDjNxohB2DHHK3BhTvfi4IK4JqNlzBH47CFudwl0mQJLWFQR
	OdiDMT4HIL2tk4plJlCl0UWenmhJLvOSPWGcnX2+pJwJsBuNfYb+h2V5DGT3Vy2JVavtxY0hmj2
	ViVXXR4XHmE0WyA==
X-Received: from wmg12.prod.google.com ([2002:a05:600c:22cc:b0:4a1:8e4a:36d3])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1d03:b0:4bb:6118:4f57 with SMTP id 5b1f17b1804b1-4bb888130cfmr778957955e9.18.1796060153719;
 Mon, 30 Nov 2026 09:35:53 -0800 (PST)
Date: Mon, 30 Nov 2026 17:35:53 +0000
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130173531.340393-1-jpiecuch@google.com>
Subject: [PATCH v2 sched_ext/for-7.4-fixes] sched_ext: Clarify
 ops.sub_caps_updated() context and intended use
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The doc comment on ops.sub_caps_updated() states that the callback is
"delivered asynchronously after the change is recorded", which can be
misread as running in a separate unlocked context.

In reality, scx_bpf_sub_grant() and scx_bpf_sub_revoke() deliver
ops.sub_caps_updated() synchronously before returning, after releasing the
shard locks. When called from an SCX op, ops.sub_caps_updated() inherits
whatever locking context the parent or ancestor holds (such as an rq
lock). If a delivery for the shard is already in flight, a racing update
folds into its buffer and is delivered by the in-flight caller from its own
context; updates made before the child's ops are ready are delivered
unlocked by scx_sub_seed_caps(). As discussed on the list, synchronous
delivery is intentional to keep competing updates ordered;
ops.sub_caps_updated() is only for tracking held caps and propagating
grants/revokes to children, whereas acting on caps (such as calling
scx_bpf_cidperf_set()) belongs in ops.sub_ecaps_updated(), which runs with
the cid's rq lock held once the change is in effect.

Clarify the execution context and intended scope in the doc comments on
@sub_caps_updated, struct scx_caps_updated, scx_bpf_sub_grant(), and
scx_bpf_sub_revoke().

Link: https://lore.kernel.org/all/8e4043f995e96c0d4642287bc5009000@kernel.org/
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

Changes in v2:
- Document concurrent in-flight coalescing delivering from the in-flight
  caller's context, ancestor callers on scx_bpf_sub_revoke(), and
  scx_sub_seed_caps() handling any pre-ready grant or revoke (Tejun Heo).

v1: https://lore.kernel.org/all/20261130125422.3895514-1-jpiecuch@google.com/

 kernel/sched/ext/internal.h | 31 ++++++++++++++++++++++---------
 kernel/sched/ext/sub.c      | 12 ++++++++++++
 2 files changed, 34 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index c77f62cd7bc9..0024b6712484 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -902,13 +902,22 @@ struct sched_ext_ops {
 	 * all changes since the last delivery. Direction (set vs cleared) isn't
 	 * encoded. Query current state with scx_bpf_sub_caps().
 	 *
-	 * Delivered asynchronously after the change is recorded, and may run
-	 * before it takes effect on any given cpu. Use it to track which caps
-	 * the sub-sched holds and propagate to its own children, not to decide
-	 * if a task can run on a cpu now. sub_ecaps_updated() reports that per
-	 * cpu, once it is in effect.
-	 *
-	 * May call scx_bpf_sub_grant() / scx_bpf_sub_revoke() on children.
+	 * Delivered synchronously from the parent's scx_bpf_sub_grant() or an
+	 * ancestor's scx_bpf_sub_revoke() after the shard lock is released. It
+	 * inherits whatever locking context that caller holds (e.g. an rq
+	 * lock, or unlocked from an unlocked caller), and may run before the
+	 * change takes effect on any given cpu. If a delivery for the shard is
+	 * already in flight, concurrent updates fold into its buffer and the
+	 * in-flight caller delivers them from its own context, possibly after
+	 * the racing kfunc returns. Any update before the child's ops are ready
+	 * is delivered unlocked by scx_sub_seed_caps().
+	 *
+	 * Use this only to track held caps and propagate grants and revokes to
+	 * children via scx_bpf_sub_grant() / scx_bpf_sub_revoke(). Do not act
+	 * on caps here (e.g. deciding if a task can run on a cpu or calling
+	 * rq-lock-sensitive kfuncs such as scx_bpf_cidperf_set()). Acting on
+	 * caps belongs in ops.sub_ecaps_updated(), which runs with the cid's
+	 * rq lock held once the change is in effect on the cpu.
 	 */
 	void (*sub_caps_updated)(const struct scx_cmask *cmask, u64 caps);
 
@@ -1664,8 +1673,12 @@ enum scx_cap_flags {
  * delivery is in flight per shard. Further changes fold into the same buffer
  * and ship as the next callback, so a shard's callbacks fire in order.
  *
- * (3) leads to deferred delivery. Events accumulate during grant/revoke and are
- * delivered after the shard lock is released.
+ * (3) leads to delivering outside the shard lock. Events accumulate under the
+ * shard lock and are delivered synchronously after it is released, before
+ * grant/revoke returns. If a delivery for the shard is already in flight, a
+ * racing grant/revoke only folds into the buffer and returns. The in-flight
+ * caller then delivers it from its own context, possibly after the racing call
+ * returns.
  */
 struct scx_caps_updated {
 	raw_spinlock_t		lock;
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 7c069a289766..a581ce7aa9cc 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -2862,6 +2862,12 @@ static s32 sub_cap_preamble(u64 cgroup_id, u64 caps, const struct bpf_prog_aux *
  * All-or-nothing keeps the caller-visible result binary per cid, so the denied
  * mask is one mask to interpret rather than a per-cap matrix.
  *
+ * Resulting ops.sub_caps_updated() callbacks run synchronously after the shard
+ * locks are released, inheriting the caller's locking context. If a delivery
+ * for the shard is already in flight, the update folds into it and is
+ * delivered by that caller instead. Updates made before the child's ops are
+ * ready are delivered unlocked by scx_sub_seed_caps().
+ *
  * Return 0 on full success, -EPERM if any cid was refused, -ENODEV if the child
  * is gone or being disabled, or a negative errno on other failures.
  */
@@ -2995,6 +3001,12 @@ __bpf_kfunc s32 scx_bpf_sub_grant(u64 cgroup_id, u64 caps,
  * Clear @caps bits on @cmask__arena from the child named by @cgroup_id and all
  * its descendants. The origin parent's pshard lock is held across the subtree
  * walk so a concurrent grant from the origin parent observes the revoked state.
+ *
+ * Resulting ops.sub_caps_updated() callbacks run synchronously after the shard
+ * locks are released, inheriting the caller's locking context. If a delivery
+ * for a descendant's shard is already in flight, the update folds into it and
+ * is delivered by that caller instead. Updates made before a descendant's ops
+ * are ready are delivered unlocked by scx_sub_seed_caps().
  */
 __bpf_kfunc void scx_bpf_sub_revoke(u64 cgroup_id, u64 caps,
 				    const struct scx_cmask *cmask__arena,

base-commit: 2f6b5acb51e3a49a32f5b8cc066a871031837d4b
-- 
2.56.1.839.g22a8290db9-goog

