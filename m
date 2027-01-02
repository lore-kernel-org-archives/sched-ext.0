Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798891050;
	b=fh1z1Fhqd4gA3n2yGkOF3beCvLO88r2U0rYMYxkEDZXQtTZpITR1VXWS0E8gvaVzfkku
	 cac4kIGF2lGB34ekiLKY/hWaAQvJGc1sTB4UB4+4/MeBatnx3gxVclxsmbFy2lKc15nTu
	 su7pHPF+DcX43Q0Pc7gDj+pAH1QVNPvw/LVAjI9sT818xMnFCXraJ+Kia3Qdo7grJaLKW
	 3qUzkjvtVSTvJscVN9NW6pcSjypvc1dLTatfWouKGIr+8S7jDDt3gb6co/UgiPAE6LbOq
	 rLc3z9D/w1LUz+mDwzubTfv9vnjMly7kTXnIRTkA2kaNyzd7GyLtAL1fQ9pFMSMkUBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891050;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YRNTpBeA0BEa9IohtlVBnlqBrE5juhGhCEP+YsH7pJI=;
	b=mjc21gcQaV7ndaiEZdkcceVLuV4NW92BJgwfowyjEmLADn45SD0l1U+whQL5AnrW2tUD
	 0zjr+1lWj3v7rnCPW328hd3bWspDPpV37wOfMzcQhEjLUzZQWLn52ERRPCpYQ9ta/Q+8x
	 07Kg5WwJrdn3cSLgd6Z6KiCMG7ZsFYQ2DFqPqL5jo+zAEB1TdGwgafJXNmuGaKjqgNoVk
	 2pW+RZj+1cXEZjv0oZSrQYj0qQ5kl/LrJYa/DikI5NnxN1kdyxGeVB7eXh7vQxZVSS/nQ
	 JWhboO3NYDQULoI8RwrWooBhSf66EOeLe014mBDFUe7SWhmbNcfsYutdchwdUwrjOrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jJWZ/55k";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAB4606A31F;
	Sat,  2 Jan 2027 11:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJWZ/55k
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798891050;
	b=hHosixpsGRtdn2gMIlMqRZWCpd7C0Aj7u40TQyO5NnXsuIFEjfVH1tmRjkMmrukhSsoM
	 oV4G6e0gJnU7GkJSA/ASC7cbueDsZoKt7Kf0ppHT4DZKDFE/TrtvM7Y99NDIcZF0wai8S
	 CcDZqEmsL6Ops7jL0wO5gVOAKuCgsqwhIVQnUVBY55mIwynkTwaLDtHF3PUYrShCf7S7s
	 /lgprOPUYoPqaNOHUZ5TX4pKn2gL/WHpGSPJMzE10DHUtl4mjmbXMkfFMPYY0emTcqieu
	 fg35fcv5aEXUbBffuRISdnZuvmvvIMecsTjXNL9Kle3WiJxLM8xdrS2TZDQn+UzHdGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798891050;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=YRNTpBeA0BEa9IohtlVBnlqBrE5juhGhCEP+YsH7pJI=;
	b=kAJaoxEtTZbLmx5x35smQD5IRFba+A3kJi0cezEEqbJN9+snZ7TDk4cGGoOIMWiWVImm
	 91gDBjhB5tWljwwD9SY5TCAsfEj2nSVd/DvsHUE5Am9ftKAeuBdhx/itU2jxiA9XFmZoV
	 Ql9L8dxyzV7YIyDTz/oXKRiWvpC8k6gtgqkBcRpUMzl/Al1Gx9jNNXIdmFX8nU+VIrmJy
	 i6j/Fim8Sq96G55A0vXmttwTUvLv6pFIpxzRGQekTcg6MFH59fkSeP59JK51Do8UnaiV3
	 0dHqSCIQVqF5PMfVzvXM2OWhRp7NITrn7jq97/a8uS22JP5/lYQ/VziDsl2QiyGtfJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA4991F000CA;
	Sat,  2 Jan 2027 11:57:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798891050;
	bh=YRNTpBeA0BEa9IohtlVBnlqBrE5juhGhCEP+YsH7pJI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jJWZ/55k3LIYMSeeDdJu95B1xu5hYtjN5KjC6Ho11RP/v9G0KOXd/DtXoxQqqPJ+q
	 4zZ/vQVkNkvkEepSyvw92R+KaSidYeSQsVDT4JggvHISE7PQzCr+6G1anGj0SfjPbv
	 8YnaIneyekuM64sMiVXia4nVV9p80KmKNnXWCO+O/5q39v5SaAWopbl7eT16gQBCoD
	 uog8lM6wR2ff0KYnOVNFc+//JXrL4idB0AdQIGzTiI/8Y4qv37vujIqpAYYTYtkcRC
	 aAz8NnccbBcgN0JDr6hRjzCvlrllsSQ71bdhkHIaUAXdfn2IRZ/csuXS8/EbV8jDLg
	 xJG7PtAIsH+Lg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3DB2359547;
	Sat,  2 Jan 2027 11:57:29 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 05:57:29 -0600
Subject: [PATCH] sched_ext: avoid non-atomic full-mask writes to idle_smts
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-scx-idle-smt-atomic-v1-1-d868bc2dcf83@gmail.com>
X-B4-Tracking: v=1; b=H4sIACjmOGsC/x2MQQqAMAzAviI9W9gKOvQr4kFn1YJTWUWE4d8dH
 hNIEihHYYW2SBD5FpVjz2DLAvw67AujTJmBDDljDaH6J6uNUcOFw3UE8WiZamcacjxWkMsz8iz
 Pf+369/0Aiaw2DmUAAAA=
To: changwoo@igalia.com, tj@kernel.org, void@manifault.com, 
 arighi@nvidia.com
Cc: mingo@redhat.com, sched-ext@lists.linux.dev, 
 linux-kernel@vger.kernel.org, peterz@infradead.org, 
 Fedor Truntsev <ftruncev@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798891048; l=4396;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=l5rCys32AuSQM1myjN4bvgccNP189Pc6Fee/Mo7WiMM=;
 b=tWkrGl6CCyG79SOx2l6FlLJyjqUt1LV5PgzJwKAPJ1L0l4lQriRsKcdw/43MWnNUb0Mv7n1nf
 2i/3gyMAtLNA1mcYC/P+TWn6ooZDiUAxeXGYtN3LHsZ2I1yu7qUoqQj
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit

From: Fedor Truntsev <ftruncev@gmail.com>

Both update_builtin_idle() and scx_idle_test_and_clear_cpu() update the
shared per-node idle_smts cpumask using non-atomic cpumask_or(),
cpumask_andnot(), and __cpumask_clear_cpu() without holding any lock.

Because cpumask_or() and cpumask_andnot() run non-atomic
read-modify-write loops across all BITS_TO_LONGS(nr_cpumask_bits) words
of idle_smts -- including words where cpu_smt_mask(cpu) has no bits
set -- this causes two issues on SMT systems:

1. Concurrent updates from unrelated physical cores race non-atomically
   on shared words (and across words where smt[k] == 0), allowing one
   CPU's non-atomic writeback of old | 0 or old & ~0 to silently lose
   an unrelated core's idle_smts update and triggering KCSAN races.
2. Every idle/busy transition dirties every cacheline of idle_smts
   regardless of nr_cpu_ids, and update_builtin_idle(cpu, false)
   rewrites the entire mask even when the first sibling already cleared
   the core's bits.

Replace the non-atomic full-mask operations with per-sibling
test-before-write atomic cpumask_set_cpu() / cpumask_clear_cpu()
helpers, preserving the offline @cpu fallback in scx_idle_clear_smt().
Unrelated cores' bits and cachelines are never written, lost updates
across independent cores are eliminated, and waking a second SMT
sibling becomes a read-only cache hit.

Compiled with W=1 (0 new warnings) on Linux 7.4.0 x86_64 with both
CONFIG_SCHED_SMT=y and CONFIG_SCHED_SMT=n.

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
 kernel/sched/ext/idle.c | 55 ++++++++++++++++++++++++++++++-------------------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/kernel/sched/ext/idle.c b/kernel/sched/ext/idle.c
index 1e7b26869..eaa3fe509 100644
--- a/kernel/sched/ext/idle.c
+++ b/kernel/sched/ext/idle.c
@@ -77,6 +77,35 @@ static int scx_cpu_node_if_enabled(int cpu)
 	return cpu_to_node(cpu);
 }
 
+static void scx_idle_set_smt(struct cpumask *idle_smts,
+			     const struct cpumask *smt)
+{
+	int i;
+
+	for_each_cpu(i, smt) {
+		if (!cpumask_test_cpu(i, idle_smts))
+			cpumask_set_cpu(i, idle_smts);
+	}
+}
+
+static void scx_idle_clear_smt(struct cpumask *idle_smts,
+			       const struct cpumask *smt, int cpu)
+{
+	int i;
+
+	for_each_cpu(i, smt) {
+		if (cpumask_test_cpu(i, idle_smts))
+			cpumask_clear_cpu(i, idle_smts);
+	}
+	/*
+	 * If offline, @cpu is not its own sibling and scx_pick_idle_cpu() can
+	 * get caught in an infinite loop as @cpu is never cleared from the
+	 * idle SMT mask. Ensure that @cpu is eventually cleared.
+	 */
+	if (cpumask_test_cpu(cpu, idle_smts))
+		cpumask_clear_cpu(cpu, idle_smts);
+}
+
 static bool scx_idle_test_and_clear_cpu(int cpu)
 {
 	int node = scx_cpu_node_if_enabled(cpu);
@@ -87,25 +116,9 @@ static bool scx_idle_test_and_clear_cpu(int cpu)
 	 * cluster is not wholly idle either way. This also prevents
 	 * scx_pick_idle_cpu() from getting caught in an infinite loop.
 	 */
-	if (sched_smt_active()) {
-		const struct cpumask *smt = cpu_smt_mask(cpu);
-		struct cpumask *idle_smts = idle_cpumask(node)->smt;
-
-		/*
-		 * If offline, @cpu is not its own sibling and
-		 * scx_pick_idle_cpu() can get caught in an infinite loop as
-		 * @cpu is never cleared from the idle SMT mask. Ensure that
-		 * @cpu is eventually cleared.
-		 *
-		 * NOTE: Use cpumask_intersects() and cpumask_test_cpu() to
-		 * reduce memory writes, which may help alleviate cache
-		 * coherence pressure.
-		 */
-		if (cpumask_intersects(smt, idle_smts))
-			cpumask_andnot(idle_smts, idle_smts, smt);
-		else if (cpumask_test_cpu(cpu, idle_smts))
-			__cpumask_clear_cpu(cpu, idle_smts);
-	}
+	if (sched_smt_active())
+		scx_idle_clear_smt(idle_cpumask(node)->smt,
+				   cpu_smt_mask(cpu), cpu);
 
 	return cpumask_test_and_clear_cpu(cpu, idle_cpus);
 }
@@ -736,9 +749,9 @@ static void update_builtin_idle(int cpu, bool idle)
 			 */
 			if (!cpumask_subset(smt, idle_cpus))
 				return;
-			cpumask_or(idle_smts, idle_smts, smt);
+			scx_idle_set_smt(idle_smts, smt);
 		} else {
-			cpumask_andnot(idle_smts, idle_smts, smt);
+			scx_idle_clear_smt(idle_smts, smt, cpu);
 		}
 	}
 }

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-scx-idle-smt-atomic-1e2670927eb5

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>


