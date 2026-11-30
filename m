Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043312;
	b=f9GQucEDZ185Kr2oAcOlcUypSxu5lXwhIMzBArgtNkBV+/SfFR9pbfMtMiNgteIOGg1o
	 bJJ1TgDquM7ueMh4XB+VMTmTOuX5c0wU7/9UALgnJgQblyCooZBMphAVUFxPQCrDqwlZ7
	 4ROCD8IXcL4fG69ixSTWtjJfygbvmaJXNxAstTeL200Tz7QVyp7GXMcKD9bgAibNkFAxu
	 hr/AOyq6c97hh0hwx/M5A8uyBbX9jgOIfKH3N61LvzaCbuewMQurjGoJPqB4Ukpc6QGdl
	 FcXQpbK9hL3CwYjkXTEYb5w/vdheibjYthDItLv+CeNQnI4DIBE0yDvh7mzXW489tQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BerYar88yhCkwdV3av57cQSY3At5GPoHkSSitZDJHX0=;
	b=JNs5eSyBahMxSlodDhzD48XNLC+OlxLaDhKjZzjqnG3QOFO43kWotQ7g2uLO8Ypk49ol
	 pQWpCJR+EqraTyc4YBqjBMOCgVGb8hZ+RLu9Eq58jAQfGaekoNROhNBTXqRw/w639C44S
	 NI+bRMMAqaYXQy+kaw7mGNK5VIbhZ/HVUxKtiK2q7Be66FYz/jZDAX4VwDKwzUbhhO8NG
	 7IU1JIHHIpeA/ml3R7ZivSks4O1jbul223behh3b1LiHPEn0CgS16gMSzNAkoxKLSi0qK
	 kkUB4uyiznFJqCMM264G+IrE/k5m6nqDG16SNxHcgxbsZNSuxrpN4zQ0MDTLPCe2obQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iFSuqMyx;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C30606A320
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 12:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C30606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iFSuqMyx
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb64c99bb8so90530775e9.1
        for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 04:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796043310; x=1796648110; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BerYar88yhCkwdV3av57cQSY3At5GPoHkSSitZDJHX0=;
        b=iFSuqMyx7zxz/tj7iVrkjF6QJEso38ajAmvr7LtKpXGZ+eWoxjhKgXBTOHZfdZwbTV
         PmNEk47ZbIjiK/9XbieIryLfTtHB5gxspmNJ5uhHnGpdGFtLnyFiBvpbDHBSOyA1N4TB
         98unsYjESA0use9NnRsL8amGqgJGphALOBZj8vMqGlVdmGbQuyG9Hp/wS4/TNZ867Y/y
         vJV7lzXC1nGtib/1zl41IuYT5Dgiv/fpAlmMxMPxp4OwGcXcjMMbsZpbWrb2/nV/Ozyd
         XgeLWyTdniWjtiji8OlHdJ2bE/j67Y7VXS0jCyvd6UyOmXYkc4OjkxJxmHnktqdGO30N
         vs3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043310; x=1796648110;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BerYar88yhCkwdV3av57cQSY3At5GPoHkSSitZDJHX0=;
        b=JL65toXNy+H+XDgSKVGgyQp/9W0Uf4QVaefE3kNlg/YwtRSfakW+xRaVZB4rPnfedC
         3paYQdaVIwszZM3ozK0eCRGbJuEc5UDtOn+DtOWBDQ6JVeFzIYLI94Ljeu6kKNm9hSOc
         EKc+MA1Mocul8QxmDN9ScySsHiXHtPYpdYnAg8mhXMkmzaRAsUTIX+ijWQmIvoN3dvxe
         uvumG3xtYOmhIFeXgqwf3ZtEMxFBIOA/51qRLX3JiWodeNrNtE5IAEPlRF3Tu+RJmwzL
         6eILzNwpj2n1HixlogIeGJve1GAU/zJf9Eoj142OL3gLmbaQYDmNRfvCK2wjJx+o4QFB
         6XEQ==
X-Forwarded-Encrypted: i=1; AL+hErF2OWJWSnlHStA30Rbsax1ZsamC4lDLYExpeugRD3Fh8dE7mDQU9exdDj07tURKPI9p4Wshkzma7LA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/iIZMhfDPzVRVxWQwU6nxQsgR1GOXRkm9Su9XC8WgMx/h2AUh4
	/025LwEudxQ6ajI1QnwwK9yAM5KZqIz38j9D9OAEn+2lmU9ckEWR0w8EDNw/oTt4yOkgtg5DgFn
	jSZpVtkXj86VDZw==
X-Received: from wmbjd22.prod.google.com ([2002:a05:600c:68d6:b0:4bb:5200:da9e])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e16:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bb88813024mr676302265e9.25.1796043309613;
 Mon, 30 Nov 2026 04:55:09 -0800 (PST)
Date: Mon, 30 Nov 2026 12:55:09 +0000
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
Message-ID: <20261130125422.3895514-1-jpiecuch@google.com>
Subject: [PATCH sched_ext/for-7.4-fixes] sched_ext: Clarify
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
whatever locking context the parent holds (such as an rq lock), while
grants during ops.sub_attach() are seeded unlocked via
scx_sub_seed_caps(). As discussed on the list, synchronous delivery is
intentional to keep competing updates ordered; ops.sub_caps_updated() is
only for tracking held caps and propagating grants/revokes to children,
whereas acting on caps (such as calling scx_bpf_cidperf_set()) belongs in
ops.sub_ecaps_updated(), which runs with the cid's rq lock held once the
change is in effect.

Clarify the execution context and intended scope in the doc comments on
@sub_caps_updated, struct scx_caps_updated, scx_bpf_sub_grant(), and
scx_bpf_sub_revoke().

Link: https://lore.kernel.org/all/8e4043f995e96c0d4642287bc5009000@kernel.org/
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

 kernel/sched/ext/internal.h | 25 ++++++++++++++++---------
 kernel/sched/ext/sub.c      |  7 +++++++
 2 files changed, 23 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index c77f62cd7bc9..ce8cf284b484 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -902,13 +902,19 @@ struct sched_ext_ops {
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
+	 * Delivered synchronously from the parent's scx_bpf_sub_grant() /
+	 * scx_bpf_sub_revoke() after the shard lock is released, or unlocked
+	 * from scx_sub_seed_caps() when seeding caps granted during
+	 * ops.sub_attach(). It therefore inherits whatever locking context
+	 * the parent holds (e.g. an rq lock, or unlocked from an unlocked
+	 * caller) and may run before the change takes effect on any given cpu.
+	 *
+	 * Use this only to track held caps and propagate grants and revokes to
+	 * children via scx_bpf_sub_grant() / scx_bpf_sub_revoke(). Do not act
+	 * on caps here (e.g. deciding if a task can run on a cpu or calling
+	 * rq-lock-sensitive kfuncs such as scx_bpf_cidperf_set()); anything
+	 * that acts on caps belongs in ops.sub_ecaps_updated(), which runs
+	 * with the cid's rq lock held once the change is in effect on the cpu.
 	 */
 	void (*sub_caps_updated)(const struct scx_cmask *cmask, u64 caps);
 
@@ -1664,8 +1670,9 @@ enum scx_cap_flags {
  * delivery is in flight per shard. Further changes fold into the same buffer
  * and ship as the next callback, so a shard's callbacks fire in order.
  *
- * (3) leads to deferred delivery. Events accumulate during grant/revoke and are
- * delivered after the shard lock is released.
+ * (3) leads to delivering outside the shard lock. Events accumulate under the
+ * shard lock and are delivered synchronously after the shard lock is released,
+ * before grant/revoke returns.
  */
 struct scx_caps_updated {
 	raw_spinlock_t		lock;
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 7c069a289766..cc5f6dfc7e37 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -2862,6 +2862,11 @@ static s32 sub_cap_preamble(u64 cgroup_id, u64 caps, const struct bpf_prog_aux *
  * All-or-nothing keeps the caller-visible result binary per cid, so the denied
  * mask is one mask to interpret rather than a per-cap matrix.
  *
+ * Any resulting ops.sub_caps_updated() callbacks are delivered synchronously
+ * after the shard locks are released (inheriting the caller's locking context),
+ * except when called from ops.sub_attach(), where scx_sub_seed_caps() delivers
+ * them unlocked once the child's ops are ready.
+ *
  * Return 0 on full success, -EPERM if any cid was refused, -ENODEV if the child
  * is gone or being disabled, or a negative errno on other failures.
  */
@@ -2995,6 +3000,8 @@ __bpf_kfunc s32 scx_bpf_sub_grant(u64 cgroup_id, u64 caps,
  * Clear @caps bits on @cmask__arena from the child named by @cgroup_id and all
  * its descendants. The origin parent's pshard lock is held across the subtree
  * walk so a concurrent grant from the origin parent observes the revoked state.
+ * Any resulting ops.sub_caps_updated() callbacks are delivered synchronously
+ * after the shard locks are released, inheriting the caller's locking context.
  */
 __bpf_kfunc void scx_bpf_sub_revoke(u64 cgroup_id, u64 caps,
 				    const struct scx_cmask *cmask__arena,

base-commit: d43078a237230fd8fb6bf082ff285c93d0ccd763
-- 
2.56.1.839.g22a8290db9-goog

