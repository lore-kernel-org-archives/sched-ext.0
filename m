Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258490;
	b=5SrJmbA9Ky3ZCBMsgsbaMgwLIjXQeNbOvY7eHjxxR3te1CFd8AjgFLSV/iudrY7o22y7
	 WIv/Nx9Z1NZ4ooJbCUYP06RyjJAnWqfXwsvUDgMdTmZQo2kdScGFvRyDSxDLPmy6dWfq/
	 EQjEMA/V0A6vsiT5HW0VLHDXmSwoL92RylNCzOEkQSAfLU2hafYgft5j3/cUwMqvxK1vB
	 OePRbxsZWOWqXPSbZUWKN21TyjZhNbK3vNrq+OHinOPN7553jHlYvloE/0RvEsZbz57bB
	 dTb30bahFXdOxwM+2RjaHf1iAXb9ykMcPBo4E3f2oWHH2skf5NnOB1F5wgyxjKPv0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=g11oaW+S+z80pGUpKTT1xfvmT8HI4a8+S7a6e9/By20=;
	b=UdwI1PT8Ho5C9ZC8xahz2+KWA/nqv+ZH77myJ1lf7w+LJ4pviYw5s8HChVmBSvmlVd9a
	 ZNbkjcNC5K6s2OyOLCLyBwzQeZqnndatJnYcIBZYYS7ousp+Zz1ZpYdwMzDkahs6omASy
	 wOlj0Fg25m+VrgsFPwX+yaB6Gw72WHlBapWI6ihNKA5hUwnZASBxDcVWzBBHdEnDoGXlt
	 c4NtkzdXRXVsiDcOG5xL/jnJtkF9BKibf7rkGKXgmlc1PvphVVc0Z1lYwsPV4YpYLfzis
	 NKS4zt4OMRGDCMElBwrXXbm7rPfbpTCOW4BCgJq2HZgIb7BlQ9Z2XQ0iKVbr0Z1M1HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lm9Mzes1;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CBF606A31D
	for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 14:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6CBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lm9Mzes1
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbe929886dso27308335e9.2
        for <sched-ext@lists.linux.dev>; Mon, 14 Dec 2026 06:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797258488; x=1797863288; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g11oaW+S+z80pGUpKTT1xfvmT8HI4a8+S7a6e9/By20=;
        b=lm9Mzes1pnfhdx3/uOYT7vty6gHXAxagMKuXh7E01xHasbd5VnlVMjozS/WZ2fiZqS
         5m3LVCw3Gq620w2pik/e+vRAO/WJZsfm26tmd1/Gn6Tdk8eC5tDyor7BgC2dYNRvJ+i8
         VZsZBDav65fG8D2mCX2On8Hshpjr4dDdotbq+JtRg1FpsVUDVS6bQhFQ2SQOqh2Trrfl
         x9li83YQuZXcrhokGDUG6fsvkfOXMqZQU2nMYrCDF8viQrFKNX1fsxf7J+mkIljYf+sL
         DbJDgsBuKMBRiZxv9ZRVImDEiWC1XvuAGS/oeP0e1vqGJljbDuERloIDYL/7Qd+cEDF5
         7YLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258488; x=1797863288;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g11oaW+S+z80pGUpKTT1xfvmT8HI4a8+S7a6e9/By20=;
        b=PmrhGNCDqjUQyh6jY9v516rTdU1eP7f4fih/euGWNiZTbLxQ7YpQGWQ3HQD4Q26VDJ
         k/nOnzuGU8hGENna1CPMV4bEA7ybkv2TIJQylI08Wc0E0ysSbApQpg/miYYCiQklW1Yp
         FHoZ+Ts7WQJ5ha60eRrMIVTA9P4ETi1Xnd2TxasrqPwk0UTn4hgxZw1v88cIZQ8CUjOu
         9cIsl3JHmqT5gPwnXmWAoBJAn3aJXLUsreMahtaPXyByFu4fQOuWMuaXkN2HwZd3QwSe
         A9yTEvNT/1Qt3Q6uz/1qWE/v5ImhIlFEWZZtYGbxX/cuA9yAZXm543NuneghJze/MTvc
         P5sQ==
X-Forwarded-Encrypted: i=1; AL+hErGdXlEjYj9OraxFjqW4u9Ex4vYUNbq0uDThdM5pKmb1DULbwHLb3/uAIBNfdZvGgQA/FVNSx0Yp/XI=@lists.linux.dev
X-Gm-Message-State: APuU4Z+Ew9vDYFu4GhXxnwfo2pX3UKw/qq3ZvPHdoVTBvspdlGe5p0ov
	56TtFd0kuxe97PCBZgGNW1wRyEbmKkfv5DeoS8f41FtsNwCtxcS8nt5sY/Z/A7ehLlY/PDkUVU1
	5iElsC/cmVHfZWA==
X-Received: from wmqt13.prod.google.com ([2002:a05:600c:198d:b0:4bd:8131:2517])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3e0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bc34d3da67mr125879335e9.7.1797258486678;
 Mon, 14 Dec 2026 06:28:06 -0800 (PST)
Date: Mon, 14 Dec 2026 14:28:05 +0000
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
Message-ID: <20261214142726.3217537-1-jpiecuch@google.com>
Subject: [PATCH 6.18.y] sched_ext: Drop unlocked scx_rq_clock_invalidate()
 from scx_root_disable()
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kuba Piecuch <jpiecuch@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Tejun Heo <tj@kernel.org>

[ Upstream commit d44093323131a42a85184315bb9b6da4813cc39b ]

scx_root_disable() invalidates each rq's clock before taking the rq lock.
scx_rq_clock_invalidate() is a plain read-modify-write of rq->scx.flags and
every other writer of the word runs under the rq lock, so the unlocked
update can race a concurrent flags update and lose one side's bits.

The invalidation doesn't matter in the first place. The cached clock is read
only by scx_bpf_now() from a loaded scheduler's BPF programs, nothing can
re-validate the clock while sched_ext is disabled as scx_rq_clock_update()
is gated on scx_enabled() too, and the usual rq lock cycles under the next
scheduler refresh or invalidate it before it's practically observable. Drop
the invalidation instead of fixing the locking.

v2: Description and comment updated - the invalidation is unnecessary rather
    than subsumed by the rq lock cycle below.

Fixes: 3a9910b5904d ("sched_ext: Implement scx_bpf_now()")
Signed-off-by: Tejun Heo <tj@kernel.org>
Cc: Changwoo Min <changwoo@igalia.com>
[ jpiecuch: Adapted path from kernel/sched/ext/ext.c to kernel/sched/ext.c.
  On 6.18.y the for_each_possible_cpu() loop in scx_root_disable() has no
  dl_server_swap_bw() work and does nothing else, so drop the entire loop
  and the now-unused local cpu variable. ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

 kernel/sched/ext.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 793a4e0e509a..ed1a4465b32f 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -4094,7 +4094,6 @@ static void scx_root_disable(struct scx_sched *sch)
 	struct scx_exit_info *ei = sch->exit_info;
 	struct scx_task_iter sti;
 	struct task_struct *p;
-	int cpu;
 
 	/* guarantee forward progress by bypassing scx_ops */
 	scx_bypass(true);
@@ -4165,15 +4164,6 @@ static void scx_root_disable(struct scx_sched *sch)
 	scx_task_iter_stop(&sti);
 	percpu_up_write(&scx_fork_rwsem);
 
-	/*
-	 * Invalidate all the rq clocks to prevent getting outdated
-	 * rq clocks from a previous scx scheduler.
-	 */
-	for_each_possible_cpu(cpu) {
-		struct rq *rq = cpu_rq(cpu);
-		scx_rq_clock_invalidate(rq);
-	}
-
 	/* no task is on scx, turn off all the switches and flush in-progress calls */
 	static_branch_disable(&__scx_enabled);
 	bitmap_zero(sch->has_op, SCX_OPI_END);

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.56.1.987.g2ec0ab4260-goog

