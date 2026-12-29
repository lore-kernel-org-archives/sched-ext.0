Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580537;
	b=dg87OXiwEpukoizlJkBqvv/GQVLL+5GcaM2DeLvuBUx//kFzO+e5O/84BuS260C3yrcw
	 vrQ3K6GkDooBuG7vjgXkUN/WHmOueNB376bkSfU2lBUgYhl79J1w44GdSeXH6KPLqfy2F
	 2lwoAbn0Z/tqfbplgiuAT6rwg1cr+ywvp8SK75qlucvEhMs55kyOf/j7elnBsUmqDMlHn
	 PRDwzrP1ag9+zru4TR6SX7sLgt/UnY6/OOIfYXviCDAXXYj2w9WmCBfj/L4VjirQIu9Ct
	 Dy5sixmohXKlnn1EL+glI4Iwr0fiHCxNvQ0pAV/ZkEwc7oGMW6whfRkbvkjn5UvrS1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ncHN1BacGlETfV8/3ZtyQCrptzzThFPAE51hgOGu+I8=;
	b=e0V8H6SxL8JlYaL2IkUD2F6nBFYonOn4TYu/Dvn/DQtFVsdBMh3mRj9Xw/NZ3pNOs77L
	 D4jR6HFlayxYal2iEaitci9kV/deHoIR0CIfMbyOiB/cfHH/WHwrkM/JUqM5upCCy+PLG
	 Tgt5PJ7IJzSFR987QbYqzwtv6rKnHHqPKL+7HsH1gnqvvugqhITuA/YO52D5gN6SuozSK
	 1ipptPQwraQTB/qfeLZLkRviKHgrp8P3LgeNZ6lkN2L3iDgQhuyBtNLq9gtZP/SOY9Szk
	 bvHdb1ytpoNp3gTDbUXEUebGEzsxSkoibC97N7bgaxocsR0RyhnxOeoe4wSFs9fvS6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJjqHaAt;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1FB606A31F
	for <sched-ext@lists.linux.dev>; Tue, 29 Dec 2026 21:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJjqHaAt
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56ac34384bso944100466b.0
        for <sched-ext@lists.linux.dev>; Tue, 29 Dec 2026 13:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798580535; x=1799185335; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncHN1BacGlETfV8/3ZtyQCrptzzThFPAE51hgOGu+I8=;
        b=XJjqHaAtfi+tivvJNI0k9qtj1+ReSld6xNEU/hSTvFPcmajBhj+epxhdTGsSIgnneJ
         66YEXgKc6/RaYYuBxFRgaZueOhcHXTdMTXZJrXRjytfR9YG+p9IPf3QStyJDZ6KBH1Lw
         YeBhuI1eubxNLezVncB8UZ5VaMXTAd9AttqpG39lpIaRv0SY7O6JzjxqyqYS9RMkA/nc
         ac2TwSLi3q1qlYdBQN1GGqRu8MwtnqjLQmOf9KqveX8mWjhfqLu4f9Q2EhuiJ949aBpx
         iO1L+Op84uvxka6CL7b63GH/qM03qydYFI6AYZXgU531oQM3OA0G/Oapf79H6+z1m5lg
         KtaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580535; x=1799185335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncHN1BacGlETfV8/3ZtyQCrptzzThFPAE51hgOGu+I8=;
        b=GQBF2FKgyZosTu/BozJEjtQwSce7iUPojaqE/9jLvIluaRHlRrptGszdKn6c7kGJvB
         gdwik34vD4G4igXa13yK+/KrgvzitDnS698UjOK/fj22vO8fjS2JPc++lJpV4sDbMw6g
         N3l+MgHYWQpn983EWUfeiYS4Kj/NN0tdgf4m96ieBIcsB2E9WgTLDZHa5dtythMAEvwg
         BNezsblS4j9HA0mQREqc6eMPCe5Xv/M0C5lt5/pHFbVuyY7VOFQOHNl1zV7W/EAjn789
         UmEqHnbDqGknB61FPPwxs3aD2O8N5Pe+6n96pE4z9LWNGp68cXcfBhL++Os34b3sQpJ1
         AopA==
X-Forwarded-Encrypted: i=1; AL+hErFzHZWM4VMk337FTtDKN6zgmAB3hbTm6k9J9VC8lS7r+wz2d4hhKeuUoEZgXjAVZavf4DhUVZ1zZ/4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFuvRyYwEbNGcT23rGJepAPKSCk4IrsJj6CSTfXnPdQvV0Bkt2a
	PU8o1trj/QQqMRYJHn03/AeqLNm9QKE3C3ADqHJHo2TWsT/43QcYROrj
X-Gm-Gg: AZFdTZcjdFsGz+OXU/bs9PQzl/s/P0/X8fwPkJrxoOsIkmkIo7J6kkFolfNzBg6h+qb
	2Ekb2x9aenAuGkYsVDNauJ2fYzguWJGIMq4qH+kxPM7KimBDFX40qhg9SfnyvLT/SXB6a47wM4C
	cgYC+UbG4GLM85TNn7iF5Cfo8RpZ85DO/jNThmQVyUGZ9RkNrPnrXu4zvzRl+mXzKr9pnaZKNma
	ozCB7ZBl7/ie37MChIfLYZoIJsdc7l4t4YbSbHYCW1L7a49Hje0LIdHJlVF/neInIxOwDc0g6rn
	F4UrUMbiGVjbRdhizzXAGFlSR0uMFnrLTEjWqW8VxjFPsYsrZYAq/pCMURDIHbKsHijicM9V+W8
	AAfD7hLi4O9ZV9rd9lwS2QQ43UR/CdWQM8EjBsSoAWuGvCx2oJxNhUZuuAaX4NTSukf8mnhz1lC
	Fc+S62XmVx8kRK8fC1l0/CrSqGFRg06O9CFiDfjhKK0Kn3LntUfZdCz6FIhhIScLXzM8jVqPtfq
	Q7n3Y4puCd4vNrsMyquQlSvbDMtVU2IgntfVLd+88bI4vi+fuM0dBSE3rnUSP+rZOvMA56MO9gB
	F5LHICt5bZi1k80r51qbxg9p0SJQHRD54UpIyMndEL5DQA/MgJGQWP8L9crOJc5jZNlQwwEcCgm
	u4gyy0cx7BGxcTVBspQ0IsFqDkcY8mE/56w==
X-Received: by 2002:a17:907:d643:b0:c50:52b4:eb04 with SMTP id a640c23a62f3a-c59ea7f87bfmr1565404266b.16.1798580534641;
        Tue, 29 Dec 2026 13:42:14 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca754sm921534366b.20.2026.12.29.13.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:42:13 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] cgroup: queue css release work from irq_work
Date: Tue, 29 Dec 2026 22:42:05 +0100
Message-ID: <20261229214205.389094-1-moha.bekh.pro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

kmalloc_nolock() is meant to be callable from any context, including
with a raw spinlock held. BPF uses it for local storage, so it runs from
sched_ext callbacks and from tracepoints with a runqueue lock held, and
charges the map's memory cgroup through __memcg_slab_post_alloc_hook().

That charge can drop the last css reference of an offline memcg: when
the per-CPU memcg stock has no free slot, refill_stock() evicts another
memcg with drain_stock(), which does css_put(). A memcg that went
offline while it still had live sockets (a container that exits) can be
pinned only by that stock slot. css_release() then queues
css->destroy_work, which takes the workqueue pool lock and wakes up a
worker: try_to_wake_up() takes the runqueue lock of another CPU while
this CPU holds its own.

This deadlocked a 24-CPU host running a sched_ext scheduler whose
ops.running() creates task local storage, with Docker containers being
started and stopped. CPU 16 holds its rq lock:

  raw_spin_rq_lock_nested+0x27/0xb0
  try_to_wake_up+0x261/0x860
  __queue_work+0x191/0x5c0
  queue_work_on+0x91/0xb0
  drain_stock+0xaa/0xb0
  refill_stock+0xb3/0x1d0
  obj_cgroup_uncharge_pages+0x47/0xe0
  __memcg_slab_post_alloc_hook+0x405/0x540
  __kmalloc_nolock_noprof+0x473/0x4c0
  _kmalloc_nolock_noprof+0x4b/0x70
  bpf_map_kmalloc_nolock+0x46/0x80
  bpf_selem_alloc+0x6e/0x250
  bpf_local_storage_update+0x3d0/0x6a0
  bpf_task_storage_get+0xb8/0xd0
  bpf_prog_a8bff38abf6f14c2_aegis_running+0x1e9/0x13a8
  bpf__sched_ext_ops_running+0x4c/0xac
  scx_start_task_running+0x10a/0x130
  set_next_task_scx+0x189/0x230
  __pick_next_task+0x1b1/0x230
  __schedule+0x155/0x17c0

while CPU 15, holding its own rq lock, waits for CPU 16's in
ops.dispatch() -> scx_bpf_dsq_move_to_local() -> switch_rq_lock(), and
other CPUs pile up behind both.

The same path can be hit without sched_ext: a tp_btf/sched_switch
program that creates task storage, with offline memcgs pinned by
sockets in the memcg stock of its CPU. In a 4-CPU lockdep VM, this gives
on the first trigger:

  WARNING: possible circular locking dependency detected
  memcg_nolock/114 is trying to acquire lock:
   (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x110/0x780
  but task is already holding lock:
   (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0
  [...]
   __queue_work+0x110/0x780
   queue_work_on+0x61/0xc0
   drain_stock+0x179/0x180
   refill_stock+0x1f0/0x360
   __refill_obj_stock+0xcf/0x340
   __memcg_slab_post_alloc_hook+0x4bc/0x720
   __kmalloc_nolock_noprof+0x5bc/0x650
   [...]
   bpf_task_storage_get+0xaf/0xc0
   bpf_prog_2d1adad092bd89be_mnl_switch+0x8f/0xb7
   bpf_trace_run4+0x1ce/0x480
   __schedule+0x952/0x1d10

and the CPU then hangs in try_to_wake_up() (RCU stall).

Any css_put() from such a context can hit this, not only the memcg
stocks. Do what obj_cgroup_release() already does for objcgs: have
css_release() add the css to a lockless list and queue an irq_work,
which queues css->destroy_work on cgroup_release_wq as before.
llist_add() and irq_work_queue() are safe in any context, including NMI.
The release work runs one interrupt later; nothing else changes.

The deadlock was found while developing a sched_ext scheduler, and the
analysis, the reproducer and this patch were prepared with the help of
Claude (Anthropic's AI coding assistant). I reviewed the change and the
test results myself.

Suggested-by: Roman Gushchin <roman.gushchin@linux.dev>
Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
---
v2: a different fix, as suggested by Roman Gushchin: instead of keeping
the memcg stocks from dropping css references under kmalloc_nolock(),
make the last css_put() safe from any context by queueing the release
work from irq_work, like obj_cgroup_release(). Nothing in mm/ changes.
v1: https://lore.kernel.org/all/20261229154955.141199-1-moha.bekh.pro@gmail.com/

Tested on a79543c10b20 with lockdep (PROVE_LOCKING, 4-CPU QEMU guest),
the reproducer from v1 (a tp_btf/sched_switch program creating task
storage while offline memcgs are pinned by sockets in the memcg stock):
- unpatched: "possible circular locking dependency" on the first
  trigger, then an RCU stall, 3 of 3 boots;
- patched: 5 boots x 200 rounds, 83-125 offline memcgs released right
  after the trigger per boot, no lockdep report, no WARN, no hang,
  debug_locks=1;
- tools/testing/selftests/cgroup: test_memcontrol 13 ok / 6 not ok, the
  same as unpatched; test_kmem 6/6 ok.
Not tested: PREEMPT_RT, the sched_ext host workload of the original
report on this kernel.

 include/linux/cgroup-defs.h |  1 +
 kernel/cgroup/cgroup.c      | 20 ++++++++++++++++++--
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 01b7b6ae1a..a26aa89d88 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -239,6 +239,7 @@ struct cgroup_subsys_state {
 	/* percpu_ref killing and RCU release */
 	struct work_struct destroy_work;
 	struct rcu_work destroy_rwork;
+	struct llist_node release_node;
 
 	/*
 	 * PI: the parent css.	Placed here for cache proximity to following
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index d10e455d35..c448714d77 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -6052,13 +6052,29 @@ static void css_release_work_fn(struct work_struct *work)
 	queue_rcu_work(cgroup_free_wq, &css->destroy_rwork);
 }
 
+static LLIST_HEAD(css_release_llist);
+
+static void css_release_irq_workfn(struct irq_work *work)
+{
+	struct llist_node *head = llist_del_all(&css_release_llist);
+	struct cgroup_subsys_state *css, *tmp;
+
+	llist_for_each_entry_safe(css, tmp, head, release_node) {
+		INIT_WORK(&css->destroy_work, css_release_work_fn);
+		queue_work(cgroup_release_wq, &css->destroy_work);
+	}
+}
+
+static DEFINE_IRQ_WORK(css_release_irq_work, css_release_irq_workfn);
+
 static void css_release(struct percpu_ref *ref)
 {
 	struct cgroup_subsys_state *css =
 		container_of(ref, struct cgroup_subsys_state, refcnt);
 
-	INIT_WORK(&css->destroy_work, css_release_work_fn);
-	queue_work(cgroup_release_wq, &css->destroy_work);
+	/* The last put may come from a context that cannot wake up a worker */
+	if (llist_add(&css->release_node, &css_release_llist))
+		irq_work_queue(&css_release_irq_work);
 }
 
 /*

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

