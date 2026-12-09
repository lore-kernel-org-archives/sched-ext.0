Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828291;
	b=pujV/VVr7DEfk0n0EVsvXnuq8Kb4BRs5/JjrD8cV9Gb0At//mT/Pm0PWTMHal7UVBACG
	 N27ZQxiTPzxghkNFeEyiwOUFoeNfR4A2dbhEP/BJtFCn2R8lDXZ6mKCZGVADVHffQeshh
	 Zq9+3xkoWsavDT8R2gEaARhWM3kC+KrtjVKXN/YoBnQsCjTX48zQ9XBX8OlFlVZbzOlB2
	 YHzy564GljSYnhDCn0t1g/EPMitVwovkzgjNSt6UsvhWBo9yfxp82fB9KUhqbstXLemnq
	 PHE+mdbIi+vIwOTcH7K2uA5w3H/+D4Zj5S++BVqMNufhIxxmhLJ7jndxkS2VghOW2eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Wyvvla6HVVi9jfhe7cqOQYqZgjt2Tz3SpM2FWSdJ17A=;
	b=uaNw3ui9CIVp9slC9nbpW9XQm0c1TLtMRD20mi1A+1IXTgWX+hH1Fjfg1E3tSkGS3WFP
	 80H3wqzsxpslt3qBGQMQoCxtjVYqOYnHGXPd5hzoLXEA84GBeaum68iXzQr11c819pEwr
	 thx3RnG3Mw2HGug7o6C+Gs7ezAA+Z4ts1RKi7vHIEMaxw7/xvPCVfFQS8ZI6zXiI7bapA
	 /W70vCRmdo0SUMML2yoREW78Kj5+sDY8bdY3O38D4MsXuyWQRc6SYJgtAwcVZaygv7cUs
	 7TuUI3QgeDvbEUzFdFwowvpr/bI0paO90YeGfQcboM7vG3sphfsjcJznp+m6/5w7R3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gp+xKSC3;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AED9606A32D
	for <sched-ext@lists.linux.dev>; Wed,  9 Dec 2026 14:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AED9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gp+xKSC3
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f402a5e13bso5236305ad.0
        for <sched-ext@lists.linux.dev>; Wed, 09 Dec 2026 06:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796828290; x=1797433090; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wyvvla6HVVi9jfhe7cqOQYqZgjt2Tz3SpM2FWSdJ17A=;
        b=Gp+xKSC332K1aZ530qDsSjWqJKjwm6fhpYbK4dnYASxeUbR0NlzWkM0wygd/V8/7Hj
         CocEt7UBA+zSQIEWSow46oB4OPnTBBVwF7HDlCYcqRnhUBwuR/VtTqitB2/TbtISDaCt
         0HZbMuzR9Z/q1lLPCtdAxa+8Q5q/FdPljv8ZUuvJtg7YEzVb0LobKXRMBQtVv+8j/E8Y
         VBmXBacBREWYecvaKC+pOKfk5kr4y3hFxWd+XF7zWYVuz0jOr33vii1qJdahbXrdmLEr
         E8AVmna8c04NQFAP8I4DXnaeIry0UXn+H7Ztd6ZEjtiqFqHoubqzE43a8n/1ewRLd+fj
         sjGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828290; x=1797433090;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wyvvla6HVVi9jfhe7cqOQYqZgjt2Tz3SpM2FWSdJ17A=;
        b=XLTCbpc/FW8ni8h4Trbcp6i3LZOoZsSLeuOj0dFHJeL2zhHhqiMXM45LbpxsU37U14
         RTPzA6IDibQ1hR8cC2dcAlaWNtxk/wAE/ld97DwmgIZ2Nbsk8T1J5BnF8u2H0VsvvJHB
         F0wpHjMFmMHIUXOzVmAynEBrlh8d2ZeV3wVSWxl+KooDjRr1izVgAokUrkDZixBJYLUP
         a0/ppJDb4if0EMGD0xeddFM+XDXPLr+6S4/nP4yK0YVscDTdXGNVUxkhIkysQyE/kV2A
         8ZF0ntjCYHk37/0vD29bE4FtA0jlNHg8+9jmctkkLogLmCqftZx2a/r5K+yuV76m3i1R
         WIMg==
X-Gm-Message-State: AB4q+uEsIw4TJbvYLle3DeqeLLM0en8rMx+IYHALj2tbyb6ogyWX6L7H
	WCD9JgzcjnF8A3i1CR97sU9gsQKuV5dn/MpXHZOY+N3zISHM2YuyRyLe
X-Gm-Gg: AZFdTZeV1hfsUIFAl+B9cPFOCH0dlTLjFF25fcYRvEoq81z2w+LiUxf2AI+9pFt8DUw
	Y15DIsIMje/R62VkZ4/0uYSngv+8Hh1qyflqslkgK6T3U37C8kdKXAlddJ08/clVAwzavQko0cr
	we9I/s/zhQ2XOI1d1AL+NqeQTbHhpA+u+cAgOF8zUepgy1XZZlNY8i1rqZmRxGtm1N6FfvQ8EkQ
	zY71VcsvZR8OMTJsJYU46LWlXBDxZDg6tYasyt5gHWFvIQdDaBNhNNkTLUsbugYUJL0ctGDDDWr
	+xPDFMw68wwSSUvsUH7jgpQAMd+mT5b+xQUrsOdZjqqeR/nW9UIzl0id+Uo2VjOf91OXmzGkvZf
	T6fOzgzPn6KVwhdWL3ZRhDXRi4xN3nMbkmH+mV82wXUtqCAJV/YEms0Vf6IzR7zUje7cNr+vbIb
	DiF6GTh27ybmF/sZH1jhIkHpNWhNFVW+dEMZnXtIb0GwOdR2E6vQs0TumuWDexOx3Z5XK/VMs4y
	Q+OK45UzMhxNkgJGgC4G8SjGO5vpQGUgv/q9jpp8wJwPqP6jpew+bc42ABMIrx5dFUx2rX4ImM9
	v0aHtOKzO3OGJNYaJhHPJkxzqIQipXH3PMgr32NxrHvYbaIyJq0gOa/nVqSp3lHTpfE56MBdW0A
	4+DXOJZWT0TexGnxP5Iv4Ojb2gFNitHIV488=
X-Received: by 2002:a17:902:d54a:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f42c42cb8fmr27715775ad.46.1796828289514;
        Wed, 09 Dec 2026 06:58:09 -0800 (PST)
Received: from cchengyang.duckdns.org (1-164-85-162.dynamic-ip.hinet.net. [1.164.85.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de304sm18167455ad.49.2026.12.09.06.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:58:08 -0800 (PST)
Date: Wed, 9 Dec 2026 22:58:02 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <20261209223202.G67ae@cchengyang.duckdns.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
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
In-Reply-To: <axkk5aaTW5ciFR15@kernel.org>

Hi Mike,

On Wed, Dec 09, 2026 at 11:52:37AM +0200, Mike Rapoport wrote:
> Hi Cheng-Yang,
> 
> On Sun, Dec 06, 2026 at 01:36:15PM +0800, Cheng-Yang Chou wrote:
> > On Tue, Dec 01, 2026 at 05:18:02PM +0800, Cheng-Yang Chou wrote:
> > > With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
> > > emulated node on its physical node, while cpu_to_node() returns only
> > > one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
> > > eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
> > > for every CPU.
> > > 
> > > No real topology puts a CPU in more than one node, and code that walks
> > > N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
> > > For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
> > > other nodes can never have an idle CPU even though N_CPU says they
> > > have CPUs.
> > > 
> > > Set a CPU only in the cpumask of its own node, the same as without
> > > emulation. The other emulated nodes on the same physical node become
> > > memory-only nodes. Also drop the code this leaves unused.
> 
> This is a significant change to the behaviour of numa emulation.
> I don't see an actual problem with it and I like the diffstat, but it
> should be called out more explicitly in the changelog.

Will do in v3.

>  
> > > On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> > > is 0, while the interleave policy the rpi5 kernel sets still spreads
> > > memory over all eight nodes.
> > > 
> > > Suggested-by: Tejun Heo <tj@kernel.org>
> > > Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> > 
> > Hi Andrea and Mike, any thoughs on this patch?
> > I do think it's a real problem and can easily reproduce it on an RPi 5.
> 
> fake-numa is a debug feature. Could be that the real problem is actually
> Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
>

I found this patch [0], which explains it right at the beginning:

  "Obvious question is why? Short answer - it can bring a significant
  performance uplift on Raspberry Pi 5."

So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
which the firmware passes as well.

[0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/

> > > ---
> > >  arch/x86/mm/numa.c         |  4 ---
> > >  include/asm-generic/numa.h |  4 ---
> > >  mm/arch_numa.c             | 26 ---------------
> > >  mm/numa_emulation.c        | 67 ++------------------------------------
> > >  4 files changed, 3 insertions(+), 98 deletions(-)
> > > 
> > > diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
> > > index ced66e68a68e..55d0fe9cd0b2 100644
> > > --- a/arch/x86/mm/numa.c
> > > +++ b/arch/x86/mm/numa.c
> > > @@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
> > >  
> > >  #ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > >  
> > > -# ifndef CONFIG_NUMA_EMU
> > >  void numa_add_cpu(unsigned int cpu)
> > >  {
> > >  	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > > @@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
> > >  {
> > >  	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > >  }
> > > -# endif	/* !CONFIG_NUMA_EMU */
> > >  
> > >  #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > >  
> > > @@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > >  	return;
> > >  }
> > >  
> > > -# ifndef CONFIG_NUMA_EMU
> > >  static void numa_set_cpumask(int cpu, bool enable)
> > >  {
> > >  	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
> > > @@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
> > >  {
> > >  	numa_set_cpumask(cpu, false);
> > >  }
> > > -# endif	/* !CONFIG_NUMA_EMU */
> > >  
> > >  /*
> > >   * Returns a pointer to the bitmask of CPUs on Node 'node'.
> > > diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
> > > index e063d6487f66..f7397c158860 100644
> > > --- a/include/asm-generic/numa.h
> > > +++ b/include/asm-generic/numa.h
> > > @@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
> > >  
> > >  #endif	/* CONFIG_NUMA */
> > >  
> > > -#ifdef CONFIG_NUMA_EMU
> > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
> > > -#endif
> > > -
> > >  #endif	/* __ASM_GENERIC_NUMA_H */
> > > diff --git a/mm/arch_numa.c b/mm/arch_numa.c
> > > index a4b1732274fa..c69d301129d7 100644
> > > --- a/mm/arch_numa.c
> > > +++ b/mm/arch_numa.c
> > > @@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
> > >  
> > >  #endif
> > >  
> > > -#ifndef CONFIG_NUMA_EMU
> > >  static void numa_update_cpu(unsigned int cpu, bool remove)
> > >  {
> > >  	int nid = cpu_to_node(cpu);
> > > @@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
> > >  {
> > >  	numa_update_cpu(cpu, true);
> > >  }
> > > -#endif
> > >  
> > >  void numa_clear_node(unsigned int cpu)
> > >  {
> > > @@ -356,28 +354,4 @@ u64 __init numa_emu_dma_end(void)
> > >  {
> > >  	return memblock_start_of_DRAM() + SZ_4G;
> > >  }
> > > -
> > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > > -{
> > > -	struct cpumask *mask;
> > > -
> > > -	if (node == NUMA_NO_NODE)
> > > -		return;
> > > -
> > > -	mask = node_to_cpumask_map[node];
> > > -	if (!cpumask_available(mask)) {
> > > -		pr_err("node_to_cpumask_map[%i] NULL\n", node);
> > > -		dump_stack();
> > > -		return;
> > > -	}
> > > -
> > > -	if (enable)
> > > -		cpumask_set_cpu(cpu, mask);
> > > -	else
> > > -		cpumask_clear_cpu(cpu, mask);
> > > -
> > > -	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
> > > -		 enable ? "numa_add_cpu" : "numa_remove_cpu",
> > > -		 cpu, node, cpumask_pr_args(mask));
> > > -}
> > >  #endif /* CONFIG_NUMA_EMU */
> > > diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
> > > index 55f26b22bb0b..63f3ce5ef839 100644
> > > --- a/mm/numa_emulation.c
> > > +++ b/mm/numa_emulation.c
> > > @@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
> > >   *   are mapped to physical nodes and match the actual distances.
> > >   *
> > >   * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
> > > - *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
> > > + *   nodes.
> > >   *
> > > - * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
> > > - * identity mapping and no other modification is made.
> > > + * If emulation is not enabled or fails, the NUMA configuration is left
> > > + * unchanged.
> > >   */
> > >  void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > >  {
> > > @@ -547,65 +547,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > >  
> > >  no_emu:
> > >  	numa_nodes_parsed = physnode_mask;
> > > -	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
> > > -	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
> > > -		emu_nid_to_phys[i] = i;
> > >  }
> > > -
> > > -#ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > > -void numa_add_cpu(unsigned int cpu)
> > > -{
> > > -	int physnid, nid;
> > > -
> > > -	nid = early_cpu_to_node(cpu);
> > > -	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
> > > -
> > > -	physnid = emu_nid_to_phys[nid];
> > > -
> > > -	/*
> > > -	 * Map the cpu to each emulated node that is allocated on the physical
> > > -	 * node of the cpu's apic id.
> > > -	 */
> > > -	for_each_online_node(nid)
> > > -		if (emu_nid_to_phys[nid] == physnid)
> > > -			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
> > > -}
> > > -
> > > -void numa_remove_cpu(unsigned int cpu)
> > > -{
> > > -	int i;
> > > -
> > > -	for_each_online_node(i)
> > > -		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
> > > -}
> > > -#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > -static void numa_set_cpumask(unsigned int cpu, bool enable)
> > > -{
> > > -	int nid, physnid;
> > > -
> > > -	nid = early_cpu_to_node(cpu);
> > > -	if (nid == NUMA_NO_NODE) {
> > > -		/* early_cpu_to_node() already emits a warning and trace */
> > > -		return;
> > > -	}
> > > -
> > > -	physnid = emu_nid_to_phys[nid];
> > > -
> > > -	for_each_online_node(nid) {
> > > -		if (emu_nid_to_phys[nid] != physnid)
> > > -			continue;
> > > -
> > > -		debug_cpumask_set_cpu(cpu, nid, enable);
> > > -	}
> > > -}
> > > -
> > > -void numa_add_cpu(unsigned int cpu)
> > > -{
> > > -	numa_set_cpumask(cpu, true);
> > > -}
> > > -
> > > -void numa_remove_cpu(unsigned int cpu)
> > > -{
> > > -	numa_set_cpumask(cpu, false);
> > > -}
> > > -#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > 
> > > base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
> > > -- 
> > > 2.56.0
> > > 
> > 
> > -- 
> > Thanks,
> > Cheng-Yang
> 
> -- 
> Sincerely yours,
> Mike.

-- 
Cheers,
Cheng-Yang
