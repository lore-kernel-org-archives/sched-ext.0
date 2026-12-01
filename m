Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116762;
	b=y8PQ/RJ/+recFhChAePUCqG8JOwBeuprEzZey/5spw4EQ2t9tJrZe4Blk0JEQpZIW/KS
	 tmaVJB+fqsvMWiFMBSehDmVKP9YKKx8rO/yI2WGfLxwP47Xcn4MFTJNOc7KWpa3eb65ur
	 B0HzacwxUp5VJRmO21tSccIuOGkMlszKUpnUrOSGOoN/8LEkLCZdDla1Sks4U3YRX2MqR
	 NaHmOI7Uxwj/ivWR1BDsL7Nd1FvU7miZFh8WfA4Grpe0wa0LTNU0QwiwPZtNMWiK5dp+d
	 FPORYfs7U6qUHXuHejyMZwAaoDLc+84elsoIGgVn3y+tCTR35+vVkS6ScHh3gzO7zwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nJwsbYRhzmGu+KsDFyWg4rwJL+Hy9jFtOTWreqPZays=;
	b=tA/rJkPEkoKsoXeD45U1WU4qhZZcl9dpt5uGTkYe5Z+6c1gicCNxa0GS+Mfti5xK7yzg
	 yy4BHohuxnno1oMEQQcmM9PWBfkOvz5tIQjgMeVkXFTZXH7KFfhYxbD+eakgKi0eVe4Sr
	 PR1R9U4aYQQIXm8RAAX+1n/ntSCiYeWjOqz7ravpYpyVpDwR6sqAPudTXWSFn0D6NEeQ1
	 h+QJeQ4RpARIIpMo1lOEVg6BWt5CA6/wPp6iHCQaZtc9rGEe+kY8CIybZIl8SwPWHYCNv
	 BkqFQDgMqLFYeiNDUuxpubdTpij7Vo4Pju801I7wSFknIhtzhh5kXGvTqeK5RsYeCGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXk1qE8v;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133C9606A332
	for <sched-ext@lists.linux.dev>; Tue,  1 Dec 2026 09:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133C9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXk1qE8v
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd6acc50b8dso5798437a12.3
        for <sched-ext@lists.linux.dev>; Tue, 01 Dec 2026 01:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116761; x=1796721561; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nJwsbYRhzmGu+KsDFyWg4rwJL+Hy9jFtOTWreqPZays=;
        b=gXk1qE8v0RaBuwzx+NJp68H5wtFB+sY7t11cxO3LNk3NYw05kKY+16+POfxHgTS7ZJ
         f8KbFZkYw3+A3hKh6Svm3NM8f72MODOZFQXp6Z5FydGU4RO/Jexro6b1PlDCyyoPXKcd
         pRR3ST+L7omLOUcLsios9NjftbiibL0neBfofmybk1P+Dej+00LEQKMFPZa/pYB2LDkj
         /y4QEyjHY8xS3uXSfqZrKDxn9SCAZuZ+vnoIcOoYTiS4DY2z7XGscSHarhF0XpfMeSAi
         WzIishiXVhPQKT15k9hmLSiRTuumL7e9/wwwWiSvy6L/zVQ54LQ0IoJdZvbyvSj0GfFJ
         R6fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116761; x=1796721561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nJwsbYRhzmGu+KsDFyWg4rwJL+Hy9jFtOTWreqPZays=;
        b=EdFiXE/4ZIBU7QOkx1v2Cc9+pLKI+e4ELXUPmrH7Unsw5Vx0n34s7pjf/JK71wOLpc
         VhaIfSvAyhLdBBgsFIiMXlfhX0EvuACMgoRlRcQuI/wfmsKkADZFF3ahVxWpGRLLF3Jn
         cglFcfLTjBrQLtCe3F36pECa5XSzZN/zH54R6UoKjvPBCi2D7BMDYBvaQ96BLtOGTouZ
         S5EXFrIZT6xyzlqUMoHdRBB9/B1p+qRK1Ao3VjCs/wqzfzzC9ExK0RU5WLK0QDlZIVab
         M5yKCxVtnqHW4Cekvm6HVtVMR72p7ZTUEqFCCzl/0QSEHgxl+jtI+w9zH3cPeboyPU8I
         lG0A==
X-Gm-Message-State: APuU4Z/hym5EK84RSGL/M2036ACP3hyFq0WmPzp59pnHyAeygs0uTlWC
	iTkchcfRBGu2ouIveo1on8UyoYHXU0MmVEiikgL5vxBIXpdw2/rcuoEAdKpO+uGV
X-Gm-Gg: AZFdTZcE5XIwlqPUIzevuUwWUI8IRXBHeKyvPse/papaNKi5VjP44z+eZsSVIDHs4BN
	JKPqdDAySozBF6EZKANmAF1I235QsoA0+x852VqOVlIEg2sTsB4lvKE6Z2ol89UEl0CxG8PZ2+I
	QAXH6uyOAc0ccUFgp17c1ODhuOLmAZBV2NrjX8OkThShVYbH+xYf5PqXUztew++szbBrpE7YrhR
	YFJjkqPSdhDWAeiw6qYGI0R/N4mCsYWcd0hQI6NZ93JAM8B4NHSaUarRSwEDBwpl6nIrX8dqH9C
	4xhXOTBuLJmzsGU8ImQ3V3bqhB3D7iPjtq7Z6itmQrFXjZ/abAD7IUC7FbuBtHKIbPFPlthh470
	87DL+HaQUeeSMARkSLH9C4nf9E+fJFng6ftZRKucWD+3hWorypWKG6JYN+kIP2BFduFoqTuOhiO
	wSvdjUvIgSz+vCtip4flr5P3ELl3kNC0t+CcUU+CS3m/kVMbemkJI2GPohkcgS8nQ9SJAyvxwhL
	GxRoxOxOQy3BNn7U67X4w1Qfj8uXhy64xsiizLypPiQdDXIq4IrKJFly1W+rnmP5F4k5aioxV79
	/oOySPH7JFj7x/WCib+Ge1tmI9iqGU2TOEyAMIoZd3SJb4qJ5Aala5oZ/8hqkTCTE3MY2SqfiRo
	/Sq03ACJ8uKNlSL+rmjhd
X-Received: by 2002:a17:90a:d885:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b4609433d7mr30492406a91.46.1796116761030;
        Tue, 01 Dec 2026 01:19:21 -0800 (PST)
Received: from eric-hp.. (36-225-94-109.dynamic-ip.hinet.net. [36.225.94.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm63580544a91.8.2026.12.01.01.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:19:20 -0800 (PST)
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>
Cc: Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	chengyang.chou@mediatek.com,
	Cheng-Yang Chou <yphbchou0911@gmail.com>
Subject: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each CPU only to its own node
Date: Tue,  1 Dec 2026 17:18:02 +0800
Message-ID: <20261201091829.16311-2-yphbchou0911@gmail.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261201091829.16311-1-yphbchou0911@gmail.com>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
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

With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
emulated node on its physical node, while cpu_to_node() returns only
one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
for every CPU.

No real topology puts a CPU in more than one node, and code that walks
N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
other nodes can never have an idle CPU even though N_CPU says they
have CPUs.

Set a CPU only in the cpumask of its own node, the same as without
emulation. The other emulated nodes on the same physical node become
memory-only nodes. Also drop the code this leaves unused.

On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
is 0, while the interleave policy the rpi5 kernel sets still spreads
memory over all eight nodes.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
---
 arch/x86/mm/numa.c         |  4 ---
 include/asm-generic/numa.h |  4 ---
 mm/arch_numa.c             | 26 ---------------
 mm/numa_emulation.c        | 67 ++------------------------------------
 4 files changed, 3 insertions(+), 98 deletions(-)

diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
index ced66e68a68e..55d0fe9cd0b2 100644
--- a/arch/x86/mm/numa.c
+++ b/arch/x86/mm/numa.c
@@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
 
 #ifndef CONFIG_DEBUG_PER_CPU_MAPS
 
-# ifndef CONFIG_NUMA_EMU
 void numa_add_cpu(unsigned int cpu)
 {
 	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
@@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
 {
 	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
 }
-# endif	/* !CONFIG_NUMA_EMU */
 
 #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
 
@@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
 	return;
 }
 
-# ifndef CONFIG_NUMA_EMU
 static void numa_set_cpumask(int cpu, bool enable)
 {
 	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
@@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
 {
 	numa_set_cpumask(cpu, false);
 }
-# endif	/* !CONFIG_NUMA_EMU */
 
 /*
  * Returns a pointer to the bitmask of CPUs on Node 'node'.
diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
index e063d6487f66..f7397c158860 100644
--- a/include/asm-generic/numa.h
+++ b/include/asm-generic/numa.h
@@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
 
 #endif	/* CONFIG_NUMA */
 
-#ifdef CONFIG_NUMA_EMU
-void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
-#endif
-
 #endif	/* __ASM_GENERIC_NUMA_H */
diff --git a/mm/arch_numa.c b/mm/arch_numa.c
index a4b1732274fa..c69d301129d7 100644
--- a/mm/arch_numa.c
+++ b/mm/arch_numa.c
@@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
 
 #endif
 
-#ifndef CONFIG_NUMA_EMU
 static void numa_update_cpu(unsigned int cpu, bool remove)
 {
 	int nid = cpu_to_node(cpu);
@@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
 {
 	numa_update_cpu(cpu, true);
 }
-#endif
 
 void numa_clear_node(unsigned int cpu)
 {
@@ -356,28 +354,4 @@ u64 __init numa_emu_dma_end(void)
 {
 	return memblock_start_of_DRAM() + SZ_4G;
 }
-
-void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
-{
-	struct cpumask *mask;
-
-	if (node == NUMA_NO_NODE)
-		return;
-
-	mask = node_to_cpumask_map[node];
-	if (!cpumask_available(mask)) {
-		pr_err("node_to_cpumask_map[%i] NULL\n", node);
-		dump_stack();
-		return;
-	}
-
-	if (enable)
-		cpumask_set_cpu(cpu, mask);
-	else
-		cpumask_clear_cpu(cpu, mask);
-
-	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
-		 enable ? "numa_add_cpu" : "numa_remove_cpu",
-		 cpu, node, cpumask_pr_args(mask));
-}
 #endif /* CONFIG_NUMA_EMU */
diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
index 55f26b22bb0b..63f3ce5ef839 100644
--- a/mm/numa_emulation.c
+++ b/mm/numa_emulation.c
@@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
  *   are mapped to physical nodes and match the actual distances.
  *
  * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
- *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
+ *   nodes.
  *
- * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
- * identity mapping and no other modification is made.
+ * If emulation is not enabled or fails, the NUMA configuration is left
+ * unchanged.
  */
 void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
 {
@@ -547,65 +547,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
 
 no_emu:
 	numa_nodes_parsed = physnode_mask;
-	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
-	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
-		emu_nid_to_phys[i] = i;
 }
-
-#ifndef CONFIG_DEBUG_PER_CPU_MAPS
-void numa_add_cpu(unsigned int cpu)
-{
-	int physnid, nid;
-
-	nid = early_cpu_to_node(cpu);
-	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
-
-	physnid = emu_nid_to_phys[nid];
-
-	/*
-	 * Map the cpu to each emulated node that is allocated on the physical
-	 * node of the cpu's apic id.
-	 */
-	for_each_online_node(nid)
-		if (emu_nid_to_phys[nid] == physnid)
-			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
-}
-
-void numa_remove_cpu(unsigned int cpu)
-{
-	int i;
-
-	for_each_online_node(i)
-		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
-}
-#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
-static void numa_set_cpumask(unsigned int cpu, bool enable)
-{
-	int nid, physnid;
-
-	nid = early_cpu_to_node(cpu);
-	if (nid == NUMA_NO_NODE) {
-		/* early_cpu_to_node() already emits a warning and trace */
-		return;
-	}
-
-	physnid = emu_nid_to_phys[nid];
-
-	for_each_online_node(nid) {
-		if (emu_nid_to_phys[nid] != physnid)
-			continue;
-
-		debug_cpumask_set_cpu(cpu, nid, enable);
-	}
-}
-
-void numa_add_cpu(unsigned int cpu)
-{
-	numa_set_cpumask(cpu, true);
-}
-
-void numa_remove_cpu(unsigned int cpu)
-{
-	numa_set_cpumask(cpu, false);
-}
-#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */

base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
-- 
2.56.0

