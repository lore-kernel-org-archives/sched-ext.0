Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016170;
	b=Zmob4czd7E2lIVCJM1Mo+U4KROBZ3Htm5hoO9pbG1Ll22TcTatPMSinca+GdgYfOB0DT
	 OpK8huuDcwq4jwhRg1i2TPwaplAp2JN0H5SCvvn9jlRVQhDWpp/0X9l1mfbuKstWonNOR
	 J+QRs6h0iOBO5WeivWNUEaQH2z8m1A8rpiQs9XYt5Jv5NMxTF7eFNSphv2tJycw8r8nJx
	 t6S0D0pjYzuosPy5hrZ7ngq27FhpYnuv8nVM0z1cZyQv5e872nsXGjOcBVBIZMYl9t0GK
	 3vqtci+PVmbTqml/GPvEOMgK8Gdwpdg3BBqSa02cSZwmCVmGazZQbmNtFw5LwiCh7tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VmzdM/2iTgqz/7zJ/YuFQHVS98R2SIn8uFo/FStNkNY=;
	b=y403xbI7ArnXC/VY0a3jm+XyxbdvMwFEit1MyrzIdmQBoutyO6ccfKLUq/o3dv8fz7SV
	 X9QEv9EWQVKVUkp6iZQ55XhLxqP71jMIsmPdL1kKtcQDupZDGFeQ48DSrH6C2VANhn4Ie
	 c80ac16laiOneBcOVptTKJC6eOCsrO17uh76EpvoOpwOnnxytiEiU6ruB3klYkbWu6InY
	 S8+8mC0O+06nXw7MVrQR2GlH6fwPZkvo1xPhRey9Zl/gGpxLiLD52FJMAHxpNF1DN/7Yo
	 qqy4Ss04OIH2csNXP1r7IBuUBRM7kX4R1ShbR5mF65oV8490rog7ihuAPsKIaava3pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OLnucOh9;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896C7606A325
	for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 19:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896C7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OLnucOh9
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso758722f8f.1
        for <sched-ext@lists.linux.dev>; Fri, 11 Dec 2026 11:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016169; x=1797620969; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmzdM/2iTgqz/7zJ/YuFQHVS98R2SIn8uFo/FStNkNY=;
        b=OLnucOh91VokGYDmQq6QKLW1GOkSE3XIwBQoNAnCu0k+9SKGdrsou9781voMMCjsiZ
         1awtApYAjVXbOIBU1gkB2THotKSCN2DZyU7Un4mkq4PsWoszof7PL7TAD3aOJKYW01si
         BP2V73vILtp+YIAF2HlHajK4YdryQbxylFqHOigavGURfmS7Vw5nBKmVV68BjYWuBN2W
         PFdA7I0FjsUBJ4MkYGpySUn7AJ3iXJq7fcxF1Vt0aDMcAxjD9nItk2QIsNbplEJ/eVk+
         472i2QtlAgXsph/wU9HQjGHLnCUBSidvEi0Ekmri9x18Bufgps8PmApupqMU4Iefratn
         huIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016169; x=1797620969;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmzdM/2iTgqz/7zJ/YuFQHVS98R2SIn8uFo/FStNkNY=;
        b=HFYzXEfzaAZPI1R7eF4ucKxuDnFDbBf8wrvjJBhNSHVZQ7sfKII7COCwy0KM5/dt8N
         2vkV7QyUrGob8An4DfhQTPnoOqdfhYRr/MwpwEkxphLk1PCeN3bhO5IUeb+yzyQ6EjuY
         SP2oLgt8KGWMo7qu2JqfgdgLB4ZnDJ6+gFRg/3f0xPlHySRjC14f9qwqgC8xzeWDkqxD
         HbykBZasZHjm9uFZ9LmqZ1iOVkVy5NxNd5CgA/IDN2DICXwh0QNDGwd0M4WAhrFfXAQV
         aEPzLUWLMlNPrUvRmpHHMaJYUl5xQbvLZl8Z4I7ZA0EBkJhHG3fZ24TOMjJyAjuP8ldu
         J3rA==
X-Forwarded-Encrypted: i=1; AL+hErE3UhR4yY/0NBgMko2j+E5svoqFzlei5uSfa3Rh8TyjDcH38rc+JDluQl4W8w4JS5Ab9y4YYY/USTQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEC+3K8Wxp/ohMzQxUv/cbVH2qdpI89s5h0syt1SfiLBLaN1Nss
	t7QQXi3uo58Pgg2zCHpxPNvneM0ZE3smL/3u67Vd/B+OIQ1pMmc50D0Qkl4IrkBR9fQkYuqKkKa
	z3v+zEouKW9qjfA==
X-Received: from wrmk6.prod.google.com ([2002:adf:e3c6:0:b0:4e4:b328:97c6])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2b8a:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4e33e3b41famr4430174f8f.27.1797016168861;
 Fri, 11 Dec 2026 11:09:28 -0800 (PST)
Date: Fri, 11 Dec 2026 19:09:24 +0000
In-Reply-To: <20261211190756.2674089-1-jpiecuch@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211190756.2674089-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211190756.2674089-2-jpiecuch@google.com>
Subject: [PATCH 1/4] sched_ext: Allow kick_one_cpu() during dispatch_one()
 regardless of donor class
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In __schedule(), rq->donor still points to the outgoing task throughout
pick_next_task() and dispatch_one(). __schedule() calls rq_set_donor()
only after pick_next_task() returns.

If dispatch_one() drops rq->lock while switching out a higher-class task
or during ext_server_pick_task(), kick_one_cpu() sees
sched_class_above(rq->donor->sched_class, &ext_sched_class). It then
drops plain, SCX_KICK_PREEMPT[_LAZY], and SCX_KICK_WAIT kicks. By
contrast, kick_one_cpu_if_idle() allows kicks while SCX_RQ_IN_DISPATCH is
set because can_skip_idle_kick() checks that flag.

When SCX_RQ_IN_DISPATCH is set, allow kick_one_cpu() to kick the runqueue
even if rq->donor belongs to a higher class. Slice zeroing and kick_sync
waiting remain gated on cur_class == &ext_sched_class, so kick_one_cpu()
leaves the outgoing higher-class donor untouched.

Fixes: a9c1fbbd6dad ("sched_ext: Don't kick CPUs running higher classes")
Cc: stable@vger.kernel.org # v6.19+
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext/ext.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 3a69100e47f7..6872d9e30d93 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -9726,13 +9726,17 @@ static bool kick_one_cpu(s32 cpu, struct scx_sched_pcpu *pcpu, struct rq *this_r
 	/*
 	 * During CPU hotplug, a CPU may depend on kicking itself to make
 	 * forward progress. Allow kicking self regardless of online state. If
-	 * @cpu is running a higher class task, we have no control over @cpu.
-	 * Skip kicking. A sub-sched lacking baseline access on @cid has no
-	 * business forcing a reschedule there - skip. This is the authoritative
-	 * cap check: ecaps is read here under @rq's lock.
+	 * @cpu is running a higher class task, we have no control over @cpu and
+	 * skip kicking, unless %SCX_RQ_IN_DISPATCH is set - in that case
+	 * rq->donor still points to the outgoing higher class task while SCX is
+	 * actively dispatching for the next pick. A sub-sched lacking baseline
+	 * access on @cid has no business forcing a reschedule there - skip.
+	 * This is the authoritative cap check: ecaps is read here under @rq's
+	 * lock.
 	 */
 	kickable = (cpu_online(cpu) || cpu == cpu_of(this_rq)) &&
-		   !sched_class_above(cur_class, &ext_sched_class);
+		   (!sched_class_above(cur_class, &ext_sched_class) ||
+		    (rq->scx.flags & SCX_RQ_IN_DISPATCH));
 
 	if (kickable && !scx_missing_caps(pcpu->sch, cpu, SCX_CAP_BASE)) {
 		if (preempt || preempt_lazy) {
-- 
2.56.1.987.g2ec0ab4260-goog

