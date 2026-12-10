Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908962;
	b=ObV37xJn6sjgHgWS3Jb9hCJ+Tq0Hhl2PhPWIxa2BC7FXU3NFzSbKW9235NeJ96Lpzx4f
	 CxWTgJQYYvdoefpvqx0yC+7UYCjoQg36PSPZsaO+A4muwEGbVZ4HS2sWhsjp+imh3j4BQ
	 zG35m/WguW+elga2aH4Neh+cV6nTIu+33drddz96jLYIv8So4FPv/EJqySxrPJwhr1sqh
	 JvUJ9L0tVFF59mk08wBCselI7gzSAiK3b9pgAVggb6fEPWnkn3STiERoifkBKdIBwFdMh
	 FN3dd7iUuz5irFsVoWYXuig+L0SLDx9CLmRwyHR/BedpPd082Im0xlEiVEwpZE7ZsGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Mu2iotP5Y1IAVxz/IAMwiv5xOqAt/EuMbHpFUCiLoRE=;
	b=NfV3Nonf13TF64D/cAI/IAQdk/OHP7cMdCIT8/ohsbY4d5SSuwypIT55kfKeNdnmfSky
	 IFiECAZxQ9vIsAL+KdIJ4t7S+ILwgwg7N2Z+qZOOFeW3rnuKN+jRhOW/PYN/hdFXyC8Uo
	 5kHQYRXCjIAKth24IZPx9cgHObXtXodkLAv7Ou1KmbBqg2w6UETyfXuK24kfuK/pIS9YY
	 fllBUI1Jrc/Sjslfwsn+nZtTNObM4HqnLywuuGMgERkrChJOZx+om3imPEuL26DZiCSRn
	 7Pk2YEFHVg/e3KxYB/5BP1kDTf65wMaa2Tt2sqqkxsQHsSi3J9BFNUjmiCzSKrT36gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rO0QCT+L;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693F3606A31D
	for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 13:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rO0QCT+L
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so315151a12.2
        for <sched-ext@lists.linux.dev>; Thu, 10 Dec 2026 05:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908962; x=1797513762; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mu2iotP5Y1IAVxz/IAMwiv5xOqAt/EuMbHpFUCiLoRE=;
        b=rO0QCT+L5ED6KtJdr+DDIgx8L6FocWzgp7aB9UJ/2+uj0gL26qyse8ffsW86O19Bc8
         qGhR8rKqsCQ41d1N/QjXCP1c/eO/JvKPtBiKA0VrfqYkFqplFcr3O0ukPjutrG8thP+5
         5W3YczCIRKVP8Y8QldZHWbR9dhQd8I3ZURVA9L7r3k69CHvZwlIUw/HeCL/Zn4LGjDw3
         DDVln7g1CkjQkFgFi6UkdVis3DuMwVRvAcNLLQ3NCHxgd/FqMVoqErpEbF+mfCWHS6vV
         z6Id/UL8Fb6hKn1Qf1XbIlBCJK1aiop6VIcv08P2RKJKAS7E6xaLCkSOWoYg88PyMcx4
         e67Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908962; x=1797513762;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mu2iotP5Y1IAVxz/IAMwiv5xOqAt/EuMbHpFUCiLoRE=;
        b=IIg/U0ALbpFdsjIN0kcSNkfCfCZx6deNhsqoN/YaVZmLuc3VHYTruHj1yCGATlIrk3
         PY6PiJ/lE6ol9olTGcRjIurWv+5CdIGgvEL4393hPeQmrHr/SkDGLLTsUdXHqOlO7SSi
         A4RagDAZOhP100H8XG8gy/sapDyj24dTJ5+Q1A0m1VLX9OQW7hQY0x9xpu8GzD/B44Fw
         64uN47xffrN5+QcC4OHTV7pq2xbVS+z0N2DsKqI30SjHEvqoO0fDXzH9/93l1VCTcwJe
         P6d6SafvDoU49R0m6idicSa6+Ky8b5x2ndb/Lt28FJ5B5Iv7rSHyTgPA/cgeTb6SiouZ
         FCzQ==
X-Gm-Message-State: APuU4Z+V8UZSp9c92RL9LpSyHy/Y6CSSB0XEvWTCkGOzAZ4PNRIMFmYW
	xNDJneZ7z3S8E5MF5HjTzZIu5SeBqsTNDXznarEhRFm/Mp3I0Jj3SifE
X-Gm-Gg: AZFdTZecjK65XDLOIR4OQHgRanxE2Sv8QWrL3Qld4D4eNEgmyLJCpIz980oJDel8pC7
	6u3F4zRQiKWKvkvBqpoQFO0dFo0XpGgQg9bmE7jyiVFp9d168IqmpVsNWAOZb1wymEhXoZsSkR8
	z66jpYny6K+U1iJUKH5/TKkRvtjXcanWlkiX4qSDD0cq5IkfDVampYNV0ox9nC6XFawHav9EIp0
	clkbCYbUT7LKrTvldsL2rhC6OMR3295jjwGdLkMePy/DlkdnzooQNyU1ngauoKCwbhRAkRZu54M
	JiHCDN3kKchhVRaJdhfDTjtRqfuUqpAE1wFsneNirDAWjmzLQYszzQXMWvNC7nXExXefqyYAEcm
	SVn74Ock5W2+gsrMG93K8iWA928pNgw2LG0h6Ain7xQJmZSkagVF350KnJ2IbIdsWayZqjmugCI
	UCa+U7qJyt05j9JF5UssO8DYTIG8RMyjwfthDejFUZnVmUHgZC8NOD3eBQ8YgaehUMtD8KG5dL5
	opT0tqIAQ7XX7S/D6oOSmJEAmPeV5CXzKXgL3+ivEjWpYxhP/Mfykc+6r9lYQdCOyFsM9Pt8+yw
	6xzE30ol+0dxPU7EvhxQsPqAxysgwtNarsh+i9st6apbUKGCCOGjkTZX+fReZ9Y9VdmiSGoW2e6
	bLAvyG7RJghCEiFXx7JWb4Lb0MpwsxuKXYjnekYIENg==
X-Received: by 2002:a05:6a20:d705:b0:3fb:2d3e:e61a with SMTP id adf61e73a8af0-41c5b9d3e84mr6196506637.30.1796908961346;
        Thu, 10 Dec 2026 05:22:41 -0800 (PST)
Received: from cchengyang.duckdns.org (36-226-209-114.dynamic-ip.hinet.net. [36.226.209.114])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746e81c0sm3562609a12.6.2026.12.10.05.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:22:40 -0800 (PST)
Date: Thu, 10 Dec 2026 21:22:22 +0800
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
Message-ID: <20261210211534.Gef6a@cchengyang.duckdns.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
 <20261209223202.G67ae@cchengyang.duckdns.org>
 <axmD238pr7JcIMb9@kernel.org>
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
In-Reply-To: <axmD238pr7JcIMb9@kernel.org>

Hi Mike,

On Wed, Dec 09, 2026 at 06:37:47PM +0200, Mike Rapoport wrote:
[...]
> > > > > On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> > > > > is 0, while the interleave policy the rpi5 kernel sets still spreads
> > > > > memory over all eight nodes.
> > > > > 
> > > > > Suggested-by: Tejun Heo <tj@kernel.org>
> > > > > Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> > > > 
> > > > Hi Andrea and Mike, any thoughs on this patch?
> > > > I do think it's a real problem and can easily reproduce it on an RPi 5.
> > > 
> > > fake-numa is a debug feature. Could be that the real problem is actually
> > > Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
> > >
> > 
> > I found this patch [0], which explains it right at the beginning:
> > 
> >   "Obvious question is why? Short answer - it can bring a significant
> >   performance uplift on Raspberry Pi 5."
> > 
> > So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
> > which the firmware passes as well.
> > 
> > [0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/
> 
> Greg's question for that remained unanswered:
> 
>   Why not just properly describe the numa topology in your bootloader or
>   device tree and not need any such "fake" stuff at all?
> 
> [1] https://lore.kernel.org/all/2024062627-curler-unlucky-51e0@gregkh/
>  

Well, idk either :(. From that thread, it looks like Tvrtko's series [0]
was replaced by your numa_memblks series, which added fake NUMA to arm64,
and nobody really answered Greg's question. Is that right?

Thanks.

> > > > > ---
> > > > >  arch/x86/mm/numa.c         |  4 ---
> > > > >  include/asm-generic/numa.h |  4 ---
> > > > >  mm/arch_numa.c             | 26 ---------------
> > > > >  mm/numa_emulation.c        | 67 ++------------------------------------
> > > > >  4 files changed, 3 insertions(+), 98 deletions(-)
> > > > > 
> > > > > diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
> > > > > index ced66e68a68e..55d0fe9cd0b2 100644
> > > > > --- a/arch/x86/mm/numa.c
> > > > > +++ b/arch/x86/mm/numa.c
> > > > > @@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
> > > > >  
> > > > >  #ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > > > >  
> > > > > -# ifndef CONFIG_NUMA_EMU
> > > > >  void numa_add_cpu(unsigned int cpu)
> > > > >  {
> > > > >  	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > > > > @@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
> > > > >  {
> > > > >  	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > > > >  }
> > > > > -# endif	/* !CONFIG_NUMA_EMU */
> > > > >  
> > > > >  #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > > >  
> > > > > @@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > > > >  	return;
> > > > >  }
> > > > >  
> > > > > -# ifndef CONFIG_NUMA_EMU
> > > > >  static void numa_set_cpumask(int cpu, bool enable)
> > > > >  {
> > > > >  	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
> > > > > @@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
> > > > >  {
> > > > >  	numa_set_cpumask(cpu, false);
> > > > >  }
> > > > > -# endif	/* !CONFIG_NUMA_EMU */
> > > > >  
> > > > >  /*
> > > > >   * Returns a pointer to the bitmask of CPUs on Node 'node'.
> > > > > diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
> > > > > index e063d6487f66..f7397c158860 100644
> > > > > --- a/include/asm-generic/numa.h
> > > > > +++ b/include/asm-generic/numa.h
> > > > > @@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
> > > > >  
> > > > >  #endif	/* CONFIG_NUMA */
> > > > >  
> > > > > -#ifdef CONFIG_NUMA_EMU
> > > > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
> > > > > -#endif
> > > > > -
> > > > >  #endif	/* __ASM_GENERIC_NUMA_H */
> > > > > diff --git a/mm/arch_numa.c b/mm/arch_numa.c
> > > > > index a4b1732274fa..c69d301129d7 100644
> > > > > --- a/mm/arch_numa.c
> > > > > +++ b/mm/arch_numa.c
> > > > > @@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
> > > > >  
> > > > >  #endif
> > > > >  
> > > > > -#ifndef CONFIG_NUMA_EMU
> > > > >  static void numa_update_cpu(unsigned int cpu, bool remove)
> > > > >  {
> > > > >  	int nid = cpu_to_node(cpu);
> > > > > @@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
> > > > >  {
> > > > >  	numa_update_cpu(cpu, true);
> > > > >  }
> > > > > -#endif
> > > > >  
> > > > >  void numa_clear_node(unsigned int cpu)
> > > > >  {
> > > > > @@ -356,28 +354,4 @@ u64 __init numa_emu_dma_end(void)
> > > > >  {
> > > > >  	return memblock_start_of_DRAM() + SZ_4G;
> > > > >  }
> > > > > -
> > > > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > > > > -{
> > > > > -	struct cpumask *mask;
> > > > > -
> > > > > -	if (node == NUMA_NO_NODE)
> > > > > -		return;
> > > > > -
> > > > > -	mask = node_to_cpumask_map[node];
> > > > > -	if (!cpumask_available(mask)) {
> > > > > -		pr_err("node_to_cpumask_map[%i] NULL\n", node);
> > > > > -		dump_stack();
> > > > > -		return;
> > > > > -	}
> > > > > -
> > > > > -	if (enable)
> > > > > -		cpumask_set_cpu(cpu, mask);
> > > > > -	else
> > > > > -		cpumask_clear_cpu(cpu, mask);
> > > > > -
> > > > > -	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
> > > > > -		 enable ? "numa_add_cpu" : "numa_remove_cpu",
> > > > > -		 cpu, node, cpumask_pr_args(mask));
> > > > > -}
> > > > >  #endif /* CONFIG_NUMA_EMU */
> > > > > diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
> > > > > index 55f26b22bb0b..63f3ce5ef839 100644
> > > > > --- a/mm/numa_emulation.c
> > > > > +++ b/mm/numa_emulation.c
> > > > > @@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
> > > > >   *   are mapped to physical nodes and match the actual distances.
> > > > >   *
> > > > >   * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
> > > > > - *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
> > > > > + *   nodes.
> > > > >   *
> > > > > - * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
> > > > > - * identity mapping and no other modification is made.
> > > > > + * If emulation is not enabled or fails, the NUMA configuration is left
> > > > > + * unchanged.
> > > > >   */
> > > > >  void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > > > >  {
> > > > > @@ -547,65 +547,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > > > >  
> > > > >  no_emu:
> > > > >  	numa_nodes_parsed = physnode_mask;
> > > > > -	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
> > > > > -	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
> > > > > -		emu_nid_to_phys[i] = i;
> > > > >  }
> > > > > -
> > > > > -#ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > > > > -void numa_add_cpu(unsigned int cpu)
> > > > > -{
> > > > > -	int physnid, nid;
> > > > > -
> > > > > -	nid = early_cpu_to_node(cpu);
> > > > > -	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
> > > > > -
> > > > > -	physnid = emu_nid_to_phys[nid];
> > > > > -
> > > > > -	/*
> > > > > -	 * Map the cpu to each emulated node that is allocated on the physical
> > > > > -	 * node of the cpu's apic id.
> > > > > -	 */
> > > > > -	for_each_online_node(nid)
> > > > > -		if (emu_nid_to_phys[nid] == physnid)
> > > > > -			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
> > > > > -}
> > > > > -
> > > > > -void numa_remove_cpu(unsigned int cpu)
> > > > > -{
> > > > > -	int i;
> > > > > -
> > > > > -	for_each_online_node(i)
> > > > > -		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
> > > > > -}
> > > > > -#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > > > -static void numa_set_cpumask(unsigned int cpu, bool enable)
> > > > > -{
> > > > > -	int nid, physnid;
> > > > > -
> > > > > -	nid = early_cpu_to_node(cpu);
> > > > > -	if (nid == NUMA_NO_NODE) {
> > > > > -		/* early_cpu_to_node() already emits a warning and trace */
> > > > > -		return;
> > > > > -	}
> > > > > -
> > > > > -	physnid = emu_nid_to_phys[nid];
> > > > > -
> > > > > -	for_each_online_node(nid) {
> > > > > -		if (emu_nid_to_phys[nid] != physnid)
> > > > > -			continue;
> > > > > -
> > > > > -		debug_cpumask_set_cpu(cpu, nid, enable);
> > > > > -	}
> > > > > -}
> > > > > -
> > > > > -void numa_add_cpu(unsigned int cpu)
> > > > > -{
> > > > > -	numa_set_cpumask(cpu, true);
> > > > > -}
> > > > > -
> > > > > -void numa_remove_cpu(unsigned int cpu)
> > > > > -{
> > > > > -	numa_set_cpumask(cpu, false);
> > > > > -}
> > > > > -#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > > > 
> > > > > base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
> > > > > -- 
> > > > > 2.56.0
> > > > > 
> > > > 
> > > > -- 
> > > > Thanks,
> > > > Cheng-Yang
> > > 
> > > -- 
> > > Sincerely yours,
> > > Mike.
> > 
> > -- 
> > Cheers,
> > Cheng-Yang
> 
> -- 
> Sincerely yours,
> Mike.

-- 
Cheers,
Cheng-Yang
