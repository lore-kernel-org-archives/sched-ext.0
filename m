Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535388;
	b=msX1v4XPLWeSqdVbGh+iwuHXX+PPhKyXj1B3yNUX8JobnBOg635ZS80VINV3BR2Vo1wQ
	 MlhshSeepP930IHNCOWL/CxUUIDx1jydZmgVr4lxBGXUE1C6C+SuEH2zm0LXuIReG613v
	 Fenjtos4VKA4JNkBsifFbPGeBDinfOiMBuGE+jUOTd7khYQgm5mS4yeMqXd9XvIV1XWC/
	 bVM2t4dlE0zDNlsLTFvCQeqgryFyklSwSlpM8HzospSH+D72h9hpWKN4MXTmrHKg03EFu
	 w8pK/t7CMJUm7MfuWLk+L8vTz/S9M7SiPIdowvllif2FO3sdrKVIKKhM3QiZyMZoEvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8ZNLhyQZK9yJ0XBLFFEj1BndBba1A/4PA+BN9F1h6cA=;
	b=1sU1ttCeo41nyl6udxcQaeDqE6UExBFLSWPSYu0wzFoUErpIaToGbOpwlfOGMhaaqrlP
	 P2MnFmiod4MW5zeXCzvzJAiA1dOfKDUZA2yj4BZ6WEdvQxxmgEvbwAAdp6lEVTCGtltv1
	 I9pdFEuRDkgbJPBAfTpmfTX1snRF+AKOoc2GUO4HK+mxmMKTiv6PFlmHyq0kOjs3swyaL
	 uS04ts+gskqDEWUwtmlxLpYoAVpkF8lgjKF96mkYxU+iBybMEf4GS2Io9psAjmJuIZpSV
	 bVco58+CDxsBs6lzfBxSkqeOVAbtB+lqbTQcxy3Yb+myCY1DXCsOWp8FMwODQppcBRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIAUBsEw;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA64606A31F
	for <sched-ext@lists.linux.dev>; Sun,  6 Dec 2026 05:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA64606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIAUBsEw
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so1491228b3a.3
        for <sched-ext@lists.linux.dev>; Sat, 05 Dec 2026 21:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535387; x=1797140187; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ZNLhyQZK9yJ0XBLFFEj1BndBba1A/4PA+BN9F1h6cA=;
        b=lIAUBsEwCqM3MJmp+/CFCcAuAnVhQ+5iGMFNFr4mT2UKQXj3sp+TQDOqOde5r08F4H
         0Nnus7xgDek/ckhwFeJ5gQLJT4ny+vBdyYmHB7DyNdXCq1GyWLWSem6zBgY58Pzok8tG
         GbxmyOdiPShrXcE0N8U6cWIcL+vtUDgjXAzGju3wlcGp9A1EKtleKEfLYHo3vl0qqJRV
         EjIBZUKqlcbFcAp0Cz4LejHJvM2JexQORpnlHUOGm6N3PgXU/hIYmqoVX+PbZr6FUmBh
         C92zvo8srBt+f2mq66/T58ltOK4By8xt+pzFSpCZRnapC0Nb7TIyRBsqBrsk9D57e7u2
         1CYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535387; x=1797140187;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ZNLhyQZK9yJ0XBLFFEj1BndBba1A/4PA+BN9F1h6cA=;
        b=eQCXe/slDvgjxW7RVueRkGA/cUO6yJaMK+IPZYSxLReB87YZkdTg8aHxnPMM+hsuB1
         TK64zZqoC2iiYEqBX4YfXkC825Y2xDhsFeOFEK0AT9JiLgHA/U3kpW88oNdsbIeKJyBt
         O8oOGstuc+ZI23opRQ4+U3r0uSZdkqXQgmSRC13fc/Nu23bX4qlkAz1hEs7cBR9EfNvF
         rrKUJEo1dsjXipFACsYkOSTp11ZNXghn1PNaomfYY0ERcas/Fj0/gbGBVwuVhVfR8p8a
         uPxQOkehDZBstZnBw4xdfRay8Qc2rmjvxFQQqp05HiEZuIWkWN6OHbrQ3V0P0MJs9UoY
         Lctg==
X-Gm-Message-State: AB4q+uH9qu1IBOfLWpj4G9NDSQeXviS7C/Dn/PKQ3rZYym8DCJO6aZf0
	Mf/S1UHRnB+Xsap6ZYPYDMLcnSQYLg4IAP8PCXxhywvvjIWgkcqQUF2InMNSAUk9
X-Gm-Gg: AZFdTZdwCzBJcryoKd3wXUrWmQgGVdaXO5t8zbbvHyolEjXiouUfdhOd6bw3rq/Ovyl
	gdUvmQN5j8AZjz7lTWgeO/j6NH5+cQvKnL+cF//fV4+Ubx5To97WVNiOogfDA29SeUYaYuLD43m
	Ki8wAGv1bCZX+vjXbeHq7Hjy2LLL/ycJPTWjj3ArrHHUOZFAxb4BzOW68YaZjhVcR7kGMwLR/AX
	6UpjqGNjGdBso11I2i1FMbIiNJPIG+Vn4rQJIyXf3wFOwCiVjp9ZXfMqw7O55ONENCAu2jNLNJz
	9vEFKw0la94NwztjHBLVr+xWiNL1KOyBpLfHRm9EkCKAeU3uU2tmrHoFbIjYspoRNukmy0DGSkR
	WpPXTKGYCcpzIUhvlXa6qqDStzQ5IfuT70uRMX7XR9uSj7eA5bEBekKkStYt5Q41Y0vwySytWJe
	3gthluoWvqGWIsedKSnX6H/CpzpHgrRYrOgBXb1S5zC4Ku38CGj+FKKZ/W24TsxGWiMvWT6dkST
	+vqFaPq5b7a8DEiekoeHySkisvLToNzoJV4paZUJ0uYzf8W/TqzlGpjOijd2Xh8RK6n2omfEPO4
	KntDlQwT6r5xEu9H5YJ3jlX6Nq25VonknoqCDRPQGgaov7ONqcxL3Vbh3LCbNy1g9wFRTPHfVVe
	PtvmjQfISGpL9cIHU
X-Received: by 2002:a17:90b:3d92:b0:3b3:fd13:6846 with SMTP id 98e67ed59e1d1-3b5e0648c4cmr6369971a91.11.1796535387160;
        Sat, 05 Dec 2026 21:36:27 -0800 (PST)
Received: from eric-hp (36-225-91-181.dynamic-ip.hinet.net. [36.225.91.181])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5e2569e3esm9956195a91.7.2026.12.05.21.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:36:26 -0800 (PST)
Date: Sun, 6 Dec 2026 13:36:15 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>
Cc: Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, 
	Chia-Ping Tsai <chia7712@gmail.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
X-Mailing-List: sched-ext@lists.linux.dev
List-Id: <sched-ext.lists.linux.dev>
List-Post: <mailto:sched-ext@lists.linux.dev>
List-Help: <mailto:sched-ext+help@lists.linux.dev>
List-Subscribe: <mailto:sched-ext+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sched-ext+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sched-ext+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201091829.16311-2-yphbchou0911@gmail.com>

On Tue, Dec 01, 2026 at 05:18:02PM +0800, Cheng-Yang Chou wrote:
> With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
> emulated node on its physical node, while cpu_to_node() returns only
> one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
> eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
> for every CPU.
> 
> No real topology puts a CPU in more than one node, and code that walks
> N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
> For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
> other nodes can never have an idle CPU even though N_CPU says they
> have CPUs.
> 
> Set a CPU only in the cpumask of its own node, the same as without
> emulation. The other emulated nodes on the same physical node become
> memory-only nodes. Also drop the code this leaves unused.
> 
> On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> is 0, while the interleave policy the rpi5 kernel sets still spreads
> memory over all eight nodes.
> 
> Suggested-by: Tejun Heo <tj@kernel.org>
> Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>

Hi Andrea and Mike, any thoughs on this patch?
I do think it's a real problem and can easily reproduce it on an RPi 5.

Thanks,
Cheng-Yang


> ---
>  arch/x86/mm/numa.c         |  4 ---
>  include/asm-generic/numa.h |  4 ---
>  mm/arch_numa.c             | 26 ---------------
>  mm/numa_emulation.c        | 67 ++------------------------------------
>  4 files changed, 3 insertions(+), 98 deletions(-)
> 
> diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
> index ced66e68a68e..55d0fe9cd0b2 100644
> --- a/arch/x86/mm/numa.c
> +++ b/arch/x86/mm/numa.c
> @@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
>  
>  #ifndef CONFIG_DEBUG_PER_CPU_MAPS
>  
> -# ifndef CONFIG_NUMA_EMU
>  void numa_add_cpu(unsigned int cpu)
>  {
>  	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> @@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
>  {
>  	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
>  }
> -# endif	/* !CONFIG_NUMA_EMU */
>  
>  #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
>  
> @@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
>  	return;
>  }
>  
> -# ifndef CONFIG_NUMA_EMU
>  static void numa_set_cpumask(int cpu, bool enable)
>  {
>  	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
> @@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
>  {
>  	numa_set_cpumask(cpu, false);
>  }
> -# endif	/* !CONFIG_NUMA_EMU */
>  
>  /*
>   * Returns a pointer to the bitmask of CPUs on Node 'node'.
> diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
> index e063d6487f66..f7397c158860 100644
> --- a/include/asm-generic/numa.h
> +++ b/include/asm-generic/numa.h
> @@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
>  
>  #endif	/* CONFIG_NUMA */
>  
> -#ifdef CONFIG_NUMA_EMU
> -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
> -#endif
> -
>  #endif	/* __ASM_GENERIC_NUMA_H */
> diff --git a/mm/arch_numa.c b/mm/arch_numa.c
> index a4b1732274fa..c69d301129d7 100644
> --- a/mm/arch_numa.c
> +++ b/mm/arch_numa.c
> @@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
>  
>  #endif
>  
> -#ifndef CONFIG_NUMA_EMU
>  static void numa_update_cpu(unsigned int cpu, bool remove)
>  {
>  	int nid = cpu_to_node(cpu);
> @@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
>  {
>  	numa_update_cpu(cpu, true);
>  }
> -#endif
>  
>  void numa_clear_node(unsigned int cpu)
>  {
> @@ -356,28 +354,4 @@ u64 __init numa_emu_dma_end(void)
>  {
>  	return memblock_start_of_DRAM() + SZ_4G;
>  }
> -
> -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> -{
> -	struct cpumask *mask;
> -
> -	if (node == NUMA_NO_NODE)
> -		return;
> -
> -	mask = node_to_cpumask_map[node];
> -	if (!cpumask_available(mask)) {
> -		pr_err("node_to_cpumask_map[%i] NULL\n", node);
> -		dump_stack();
> -		return;
> -	}
> -
> -	if (enable)
> -		cpumask_set_cpu(cpu, mask);
> -	else
> -		cpumask_clear_cpu(cpu, mask);
> -
> -	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
> -		 enable ? "numa_add_cpu" : "numa_remove_cpu",
> -		 cpu, node, cpumask_pr_args(mask));
> -}
>  #endif /* CONFIG_NUMA_EMU */
> diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
> index 55f26b22bb0b..63f3ce5ef839 100644
> --- a/mm/numa_emulation.c
> +++ b/mm/numa_emulation.c
> @@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
>   *   are mapped to physical nodes and match the actual distances.
>   *
>   * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
> - *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
> + *   nodes.
>   *
> - * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
> - * identity mapping and no other modification is made.
> + * If emulation is not enabled or fails, the NUMA configuration is left
> + * unchanged.
>   */
>  void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
>  {
> @@ -547,65 +547,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
>  
>  no_emu:
>  	numa_nodes_parsed = physnode_mask;
> -	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
> -	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
> -		emu_nid_to_phys[i] = i;
>  }
> -
> -#ifndef CONFIG_DEBUG_PER_CPU_MAPS
> -void numa_add_cpu(unsigned int cpu)
> -{
> -	int physnid, nid;
> -
> -	nid = early_cpu_to_node(cpu);
> -	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
> -
> -	physnid = emu_nid_to_phys[nid];
> -
> -	/*
> -	 * Map the cpu to each emulated node that is allocated on the physical
> -	 * node of the cpu's apic id.
> -	 */
> -	for_each_online_node(nid)
> -		if (emu_nid_to_phys[nid] == physnid)
> -			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
> -}
> -
> -void numa_remove_cpu(unsigned int cpu)
> -{
> -	int i;
> -
> -	for_each_online_node(i)
> -		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
> -}
> -#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> -static void numa_set_cpumask(unsigned int cpu, bool enable)
> -{
> -	int nid, physnid;
> -
> -	nid = early_cpu_to_node(cpu);
> -	if (nid == NUMA_NO_NODE) {
> -		/* early_cpu_to_node() already emits a warning and trace */
> -		return;
> -	}
> -
> -	physnid = emu_nid_to_phys[nid];
> -
> -	for_each_online_node(nid) {
> -		if (emu_nid_to_phys[nid] != physnid)
> -			continue;
> -
> -		debug_cpumask_set_cpu(cpu, nid, enable);
> -	}
> -}
> -
> -void numa_add_cpu(unsigned int cpu)
> -{
> -	numa_set_cpumask(cpu, true);
> -}
> -
> -void numa_remove_cpu(unsigned int cpu)
> -{
> -	numa_set_cpumask(cpu, false);
> -}
> -#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> 
> base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
> -- 
> 2.56.0
> 

-- 
Thanks,
Cheng-Yang
