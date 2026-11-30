Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043972;
	b=NfxV7FmvCJDE2/aWKR58nUPxvoUTyJ6YtdB66AiiPt9kaWXUKmVM6nV4LvfIs11+ZGHv
	 dVfawhM41F9oxiL2U5ZaJ1pA/a9kfeF9DZplBBDJPIyKerWpSWD8ZVtpTTF/yWNMLEyIM
	 LcmveHnPVOzDVodJh/wDrBBMCjQNbrAGLtqC0pepx5SvRUkR0utYgDc+sKNRAZjA96KrE
	 FBUrqaMcalwO5N46fKmTQyDGh4M9vnJX19n7i6P+RDm1azDKr0a26i9deFPAQg+RefTMS
	 ppu+fDxdck2eZaMWpextmSxdsSilVEE5vY9PhjbDFvbNwH2wOL6Gq7lOZ4oqbhBJpgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5fpOnf4yz0HUoal1xfKDWPyqjJwSU7K3gxIymIGyejA=;
	b=T3P1RXohTr5YRrpinuwfaHq2Kh3WTQXNPB8TqrHK8C/MbDbXIMSRxDUEejS7NO0dcqka
	 /1tBczSycBnmydD7vqWwM7VOHveAtLS8jC8vQ3isdxb8XWwW5mVVkM1grkncKZ3j/3MgS
	 l1+xZywIiayGDaEbaBKP14jU9c1jwZpY/Q2XmRhcDXJRTIFi4HYQUTSiYue/XNIwRsFFk
	 M8l3WwC1LNfgOnh/603Ye1ULgr28yC/9h4Bxf4el//qGYqlxWKiMWVxzgGlRXHfhyQ9jf
	 LkPAqBi/rvaPx8rU2oUS6eE712dteJf9M1zrQdVSA9znOF8usbjMCWqfacrcB5SeIZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AA94OidW;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFC8606A695
	for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 13:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFC8606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AA94OidW
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c49b95262a5so702876266b.3
        for <sched-ext@lists.linux.dev>; Mon, 30 Nov 2026 05:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796043970; x=1796648770; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5fpOnf4yz0HUoal1xfKDWPyqjJwSU7K3gxIymIGyejA=;
        b=AA94OidWpzwVqs74e9oKBCvH/IIOHhBAKivqwAZ5v1nBqJHYRoO2TbnQzUu13wAzbG
         WB2iOgEdEgsJAJGc5P6r6Ulf3JK8N+nPHvj5LqEIFLSiUgwsHU3fbiwaMlNMfFXmfcJB
         DVAjPcY45B9pMnMxQFNuN+fFkK9vIpoywnBHBD1YFI2TBnovaNI/yMeRmKjY3JE6ls/T
         j4OwZBcVdjn6zbiIestYFFUwMx19azl+ZKWkLFPDNAbQVbN5n7ereoh7eYuldSinIveW
         fWiJSJJg78k/ECzh/mrdhKP9PJhn4kryf2BMLmqRMj4JjVSKQISoH0/+xYN9ao3UO5cy
         wgcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043970; x=1796648770;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fpOnf4yz0HUoal1xfKDWPyqjJwSU7K3gxIymIGyejA=;
        b=RvWhFKI6Re+53ljP3uOVgPj1yhqnrMHaJqRZnsfyE5GYzQ5KxI32pRqLoQnbID3R3s
         HQFC9QLK0ZpqIUS8vJGfMxn8WZQk04E4bgVC47w0/dVPVgNUpqBVa+auwlm/NRqKpkBV
         GwjIeULWsRxg1wilZaPNZ60w2HE06PT6h8j5cPEL5MuCGj9Xb3+mUWAdBsNUvxNjixnd
         OvjkoPisklpte3+wCvJvuB0AhKxoqzjQtVPdOxK/K3AL9Ki5EdZ9RgmE8Kk0HyIu2Qvm
         mpyUjlCN/1lwXu0bCCHUWp+2koRgUINne/jJ3Gz26hemJe1WOf5kDldRoaiJGzHfQHhh
         NMoQ==
X-Forwarded-Encrypted: i=1; AL+hErHtwm94sVKUjWW4ZzE/Yk0JY+T68fo4ssgJc1uGUUzhFUj0hesmgUgampJfITkFFY+QQ0JgNoBO1Vg=@lists.linux.dev
X-Gm-Message-State: APuU4Z/4TIYuQgWCm6/Xs7EyKU/a/vsw8hhn9IV6pVDnC4VlMjQwLSgA
	aq5z7nWC5IP6/ltnTumOclL1goWoDvG8jLQDYD2mAwfHIZ8AvE83jQT9ebgD/6OmoYgbXeKiBc7
	3Cn9Xmb5EKyj7iQ==
X-Received: from ejfv12.prod.google.com ([2002:a17:906:3bcc:b0:c2e:1582:b113])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:2c10:b0:c4c:b545:f29d with SMTP id a640c23a62f3a-c513a9ab757mr2019929766b.36.1796043961185;
 Mon, 30 Nov 2026 05:06:01 -0800 (PST)
Date: Mon, 30 Nov 2026 13:05:57 +0000
In-Reply-To: <20261130130447.2225810-1-jpiecuch@google.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130130447.2225810-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130130447.2225810-2-jpiecuch@google.com>
Subject: [PATCH v3 1/2] sched/core: Preserve WF_RQ_SELECTED across queued wakeups
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, Ingo Molnar <mingo@redhat.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ENQUEUE_RQ_SELECTED tells a sched_class that ->select_task_rq() was
called for a task wakeup. sched_ext exposes this flag to BPF schedulers
as SCX_ENQ_CPU_SELECTED.

When a BPF scheduler sets SCX_OPS_ALLOW_QUEUED_WAKEUP, a wakeup can be
delivered through the ttwu wakelist in two ways:

 1) from the p->on_cpu path, before ->select_task_rq() is called. In this
    case WF_RQ_SELECTED is not set and SCX_ENQ_CPU_SELECTED is correctly
    clear;

 2) from ttwu_queue(), after ->select_task_rq() has been called. In this
    case WF_RQ_SELECTED is set in wake_flags, but sched_ttwu_pending()
    only carries WF_MIGRATED across the wakelist, so the flag is dropped
    and ops.enqueue() is wrongly told that ops.select_cpu() was skipped.
    This also results in undercounting SCX_EV_SELECT_CPU_FALLBACK events.

Fix case 2 by preserving WF_RQ_SELECTED across the wakelist in the same
way WF_MIGRATED is, so that ttwu_do_activate() passes
ENQUEUE_RQ_SELECTED to activate_task(). Case 1 is unaffected.

Fixes: 3539c6411a7c ("sched_ext: Implement SCX_OPS_ALLOW_QUEUED_WAKEUP")
Cc: stable@vger.kernel.org # v6.15+
Acked-by: Tejun Heo <tj@kernel.org>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 include/linux/sched.h |  6 ++++--
 kernel/sched/core.c   | 10 +++++++++-
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 1c93da75226e..2770cd507034 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1006,7 +1006,7 @@ struct task_struct {
 	/* Unserialized, strictly 'current' */
 
 	/*
-	 * This field must not be in the scheduler word above due to wakelist
+	 * These fields must not be in the scheduler word above due to wakelist
 	 * queueing no longer being serialized by p->on_cpu. However:
 	 *
 	 * p->XXX = X;			ttwu()
@@ -1016,9 +1016,11 @@ struct task_struct {
 	 *     p->on_rq = 0;			p->sched_remote_wakeup = Y;
 	 *
 	 * guarantees all stores of 'current' are visible before
-	 * ->sched_remote_wakeup gets used, so it can be in this word.
+	 * ->sched_remote_wakeup and ->sched_rq_selected get used, so they can
+	 * be in this word.
 	 */
 	unsigned			sched_remote_wakeup:1;
+	unsigned			sched_rq_selected:1;
 #ifdef CONFIG_RT_MUTEXES
 	unsigned			sched_rt_mutex:1;
 #endif
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index f7a452123ef5..c0c8c8580d09 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3975,13 +3975,20 @@ void sched_ttwu_pending(void *arg)
 	update_rq_clock(rq);
 
 	llist_for_each_entry_safe(p, t, llist, wake_entry.llist) {
+		int wake_flags = 0;
+
 		if (WARN_ON_ONCE(p->on_cpu))
 			smp_cond_load_acquire(&p->on_cpu, !VAL);
 
 		if (WARN_ON_ONCE(task_cpu(p) != cpu_of(rq)))
 			set_task_cpu(p, cpu_of(rq));
 
-		ttwu_do_activate(rq, p, p->sched_remote_wakeup ? WF_MIGRATED : 0, &rf);
+		if (p->sched_remote_wakeup)
+			wake_flags |= WF_MIGRATED;
+		if (p->sched_rq_selected)
+			wake_flags |= WF_RQ_SELECTED;
+
+		ttwu_do_activate(rq, p, wake_flags, &rf);
 	}
 
 	/*
@@ -4025,6 +4032,7 @@ static void __ttwu_queue_wakelist(struct task_struct *p, int cpu, int wake_flags
 	struct rq *rq = cpu_rq(cpu);
 
 	p->sched_remote_wakeup = !!(wake_flags & WF_MIGRATED);
+	p->sched_rq_selected = !!(wake_flags & WF_RQ_SELECTED);
 
 	WRITE_ONCE(rq->ttwu_pending, 1);
 #ifdef CONFIG_SMP
-- 
2.56.1.839.g22a8290db9-goog

